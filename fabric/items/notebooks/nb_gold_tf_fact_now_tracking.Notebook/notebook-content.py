# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "896cd6b0-6cd0-47e5-8438-f50dde9564b8",
# META       "default_lakehouse_name": "mcm_mdp_lh1_dev",
# META       "default_lakehouse_workspace_id": "475a3e70-610e-49ae-be54-dd2c31167535",
# META       "known_lakehouses": [
# META         {
# META           "id": "896cd6b0-6cd0-47e5-8438-f50dde9564b8"
# META         }
# META       ]
# META     }
# META   }
# META }

# CELL ********************

# ════════════════════════════════════════════════════════════════════════════
# GOLD TRANSFORM — fact_now_tracking   (NoW Received report tabs 3-6, Metabase question 2391)
#   Cell 1  imports + Spark properties              (this cell)
#   Cell 2  derive TARGET_TABLE from notebook name + register sources
#   Cell 3  drop the existing stg table
#   Cell 4  SparkSQL business logic -> DataFrame
#   Cell 5  write the DataFrame to TARGET_TABLE + tie-out
#
# Grain: one row per CORE NoW application (now_application_id). Added 2026-12-03.
# Fact type: reload_fact — full rebuild every run (~4k rows).
# Level 1 in Gold DAG — depends on: dim_mine (Mine_SK).
#
# Logic mirrors Raj's rewritten 2391 query (permittees / delays / documents CTEs):
#   permittee       = all PMT appointments on the NoW, names joined with ', '
#   inspector       = now_application.lead_inspector_party_guid -> party
#   bond_requested  = 1 if any attached document is type 'AKL'
#   total_delay_days= sum of COMPLETED delays (start and end both set), decimal days
#   net_days        = days since submitted (as of this build) minus total_delay_days
# Scope: CORE NoWs only. The pre-CORE NoWs (now_submissions / mms_now_submissions,
#   ~38k, Feb 2013 - Sep 2025) are NOT in silver - dropped for now with a caveat
#   (Raj, 3 Dec 2026). has_legacy_submission flags rows that 2391's legacy filter keeps.
# Day counts that use "today" are as of the build date; report measures can use TODAY().
# ════════════════════════════════════════════════════════════════════════════
from pyspark.sql import functions as F  # noqa: F401
from notebookutils import mssparkutils

spark.conf.set("spark.sql.parquet.datetimeRebaseModeInWrite", "LEGACY")
spark.conf.set("spark.sql.parquet.datetimeRebaseModeInRead", "LEGACY")
spark.conf.set("spark.sql.parquet.int96RebaseModeInWrite", "LEGACY")
spark.conf.set("spark.sql.parquet.int96RebaseModeInRead", "LEGACY")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

NB_PREFIX     = "nb_gold_tf_"
STG_SCHEMA    = "stg"
NOTEBOOK_NAME = mssparkutils.runtime.context.get("currentNotebookName")
assert NOTEBOOK_NAME, "could not resolve current notebook name from runtime context"
assert NOTEBOOK_NAME.startswith(NB_PREFIX), f"notebook must be named '{NB_PREFIX}<object>'"
OBJECT_NAME   = NOTEBOOK_NAME[len(NB_PREFIX):]
TARGET_TABLE  = f"{STG_SCHEMA}.{OBJECT_NAME}"
spark.sql(f"CREATE SCHEMA IF NOT EXISTS {STG_SCHEMA}")

spark.table("silver.now_application").createOrReplaceTempView("trk_na")
spark.table("silver.now_application_identity").createOrReplaceTempView("trk_nid")
spark.table("silver.now_party_appointment").createOrReplaceTempView("trk_npa")
spark.table("silver.party").createOrReplaceTempView("trk_party")
spark.table("silver.mine").createOrReplaceTempView("trk_mine")
spark.table("silver.now_application_delay").createOrReplaceTempView("trk_nad")
spark.table("silver.now_application_delay_type").createOrReplaceTempView("trk_nadt")
spark.table("silver.now_application_document_xref").createOrReplaceTempView("trk_docx")

# one current row per mine_guid, so the mine join cannot fan out (same as fact_major_project)
spark.sql("""
    SELECT mine_guid, MAX(Mine_SK) AS Mine_SK
    FROM gold.dim_mine
    WHERE dl_iscurrent = 1
    GROUP BY mine_guid
""").createOrReplaceTempView("trk_dim_mine")

print("notebook:", NOTEBOOK_NAME, "-> target:", TARGET_TABLE)
print("now_application source rows:", spark.table("trk_na").count())

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

spark.sql(f"DROP TABLE IF EXISTS {TARGET_TABLE}")
print("dropped (if existed):", TARGET_TABLE)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

df = spark.sql("""
WITH ident AS (            -- one identity row per CORE application
    SELECT now_application_id,
           MAX(now_application_guid) AS now_application_guid,
           MAX(now_number)           AS now_number,
           MAX(mine_guid)            AS mine_guid,
           MAX(messageid)            AS messageid,
           MAX(mms_cid)              AS mms_cid
    FROM trk_nid
    WHERE now_application_id IS NOT NULL
    GROUP BY now_application_id
),
mine1 AS (
    SELECT mine_guid, MAX(mine_name) AS mine_name, MAX(mine_region) AS mine_region
    FROM trk_mine GROUP BY mine_guid
),
party1 AS (
    SELECT party_guid,
           MAX(NULLIF(TRIM(CONCAT_WS(' ', first_name, party_name)), '')) AS party_full_name
    FROM trk_party GROUP BY party_guid
),
permittees AS (
    SELECT pa.now_application_id,
           CONCAT_WS(', ', SORT_ARRAY(COLLECT_SET(p.party_full_name))) AS permittee
    FROM trk_npa pa
    JOIN party1 p ON p.party_guid = pa.party_guid
    WHERE pa.mine_party_appt_type_code = 'PMT'
    GROUP BY pa.now_application_id
),
delays AS (
    SELECT nad.now_application_guid,
           COUNT(*) AS delay_count,
           SUM(CASE WHEN nad.start_date IS NOT NULL AND nad.end_date IS NULL THEN 1 ELSE 0 END) AS open_delay_count,
           SUM(CASE WHEN nad.start_date IS NOT NULL AND nad.end_date IS NOT NULL
                    THEN (UNIX_TIMESTAMP(nad.end_date) - UNIX_TIMESTAMP(nad.start_date)) / 86400.0 END) AS total_delay_days,
           CONCAT_WS(', ', SORT_ARRAY(COLLECT_SET(dt.description))) AS delay_description
    FROM trk_nad nad
    LEFT JOIN trk_nadt dt ON dt.delay_type_code = nad.delay_type_code
    GROUP BY nad.now_application_guid
),
docs AS (
    SELECT now_application_id,
           MAX(CASE WHEN now_application_document_type_code = 'AKL' THEN 1 ELSE 0 END) AS bond_requested
    FROM trk_docx GROUP BY now_application_id
)
SELECT
    app.now_application_id,
    i.now_application_guid,
    i.now_number,
    i.mine_guid,
    dm.Mine_SK,
    m.mine_name,
    m.mine_region,
    pmt.permittee,
    CASE WHEN pmt.permittee IS NULL THEN 0 ELSE 1 END                  AS has_permittee,
    insp.party_full_name                                               AS inspector,
    app.lead_inspector_party_guid,
    app.type_of_application,
    app.now_application_status_code,
    app.submitted_date,
    CAST(app.submitted_date AS DATE)                                   AS submitted_date_key,
    app.received_date,
    CAST(app.received_date AS DATE)                                    AS received_date_key,
    app.liability_adjustment,
    app.security_received_date,
    COALESCE(doc.bond_requested, 0)                                    AS bond_requested,
    d.delay_description,
    COALESCE(d.delay_count, 0)                                         AS delay_count,
    COALESCE(d.open_delay_count, 0)                                    AS open_delay_count,
    COALESCE(d.total_delay_days, 0)                                    AS total_delay_days,
    (UNIX_TIMESTAMP(CAST(CURRENT_DATE() AS TIMESTAMP)) - UNIX_TIMESTAMP(app.submitted_date)) / 86400.0
                                                                       AS in_progress_days,
    (UNIX_TIMESTAMP(CAST(CURRENT_DATE() AS TIMESTAMP)) - UNIX_TIMESTAMP(app.submitted_date)) / 86400.0
        - COALESCE(d.total_delay_days, 0)                              AS net_days,
    CASE WHEN i.messageid IS NOT NULL OR i.mms_cid IS NOT NULL THEN 1 ELSE 0 END
                                                                       AS has_legacy_submission,
    CURRENT_DATE()                                                     AS built_date
FROM trk_na app
LEFT JOIN ident i        ON i.now_application_id = app.now_application_id
LEFT JOIN mine1 m        ON m.mine_guid = i.mine_guid
LEFT JOIN trk_dim_mine dm ON dm.mine_guid = i.mine_guid
LEFT JOIN permittees pmt ON pmt.now_application_id = app.now_application_id
LEFT JOIN party1 insp    ON insp.party_guid = app.lead_inspector_party_guid
LEFT JOIN delays d       ON d.now_application_guid = i.now_application_guid
LEFT JOIN docs doc       ON doc.now_application_id = app.now_application_id
WHERE app.now_application_id IS NOT NULL
""")
print("built dataframe:", df.count(), "rows,", len(df.columns), "cols")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Power BI cannot store dates before 1899-12-30 - null junk pre-1900 dates (they fall outside every report window)
for c, t in df.dtypes:
    if t in ("date", "timestamp"):
        df = df.withColumn(c, F.when(F.col(c) < F.lit("1900-01-01").cast(t), F.lit(None).cast(t)).otherwise(F.col(c)))

(df.write.format("delta").mode("overwrite")
   .option("overwriteSchema", "true").saveAsTable(TARGET_TABLE))
print("wrote", spark.table(TARGET_TABLE).count(), "rows to", TARGET_TABLE)

# Grain + coverage check (expect rows == distinct ids)
spark.sql(f"""
    SELECT COUNT(*) AS rows, COUNT(DISTINCT now_application_id) AS distinct_apps,
           SUM(has_permittee) AS with_permittee, SUM(CASE WHEN inspector IS NOT NULL THEN 1 ELSE 0 END) AS with_inspector,
           SUM(CASE WHEN mine_name IS NOT NULL THEN 1 ELSE 0 END) AS with_mine, SUM(bond_requested) AS bond_requested,
           SUM(has_legacy_submission) AS legacy_filter_keeps, MAX(submitted_date) AS max_submitted
    FROM {TARGET_TABLE}
""").show(truncate=False)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
