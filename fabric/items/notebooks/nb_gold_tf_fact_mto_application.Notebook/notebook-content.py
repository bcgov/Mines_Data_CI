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
# GOLD TRANSFORM — fact_mto_application   (MTO Executive Summary, Metabase dashboard 32)
#   Cell 1  imports + Spark properties              (this cell)
#   Cell 2  derive TARGET_TABLE from notebook name + register sources
#   Cell 3  drop the existing stg table
#   Cell 4  SparkSQL business logic -> DataFrame
#   Cell 5  write the DataFrame to TARGET_TABLE + tie-out
#
# Grain: one row per MCCF application (application_id). Added 2026-12-17.
# Fact type: reload_fact — full rebuild every run. Level 0 (silver only).
# Logic follows Mike McRae's Metabase questions 419-423 and 430-434:
#   - application joined to its tenure and tenure type (Mineral / Placer)
#   - is_excluded = 1 when the tenure is linked to client 200140 (left out of every tile)
#   - decision = latest committed event of type MBAPR / MCD / PBAPR / PCD, only for
#     applications in status 1, 2 or 3 (same joins as the Metabase SQL, including the
#     application_id = xref.tenure_number_id link)
#   - open = status not in (1, 2, 3); age is counted from the submission date
# IDs arrive as text from the ingest (TO_CHAR), so they are cast to BIGINT here.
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

spark.table("silver.mta_application").createOrReplaceTempView("mto_app")
spark.table("silver.mta_application_status_code").createOrReplaceTempView("mto_app_status")
spark.table("silver.mta_tenure").createOrReplaceTempView("mto_tenure")
spark.table("silver.mta_tenure_type_code").createOrReplaceTempView("mto_tenure_type")
spark.table("silver.mta_tenure_event_xref").createOrReplaceTempView("mto_ten_evt")
spark.table("silver.mta_event").createOrReplaceTempView("mto_event")
spark.table("silver.mta_client_tenure_xref").createOrReplaceTempView("mto_client_ten")

print("notebook:", NOTEBOOK_NAME, "-> target:", TARGET_TABLE)
print("mta_application source rows:", spark.table("mto_app").count())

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
WITH app AS (
    SELECT CAST(application_id AS BIGINT)           AS application_id,
           CAST(tenure_number_id AS BIGINT)         AS tenure_number_id,
           CAST(application_status_code AS INT)     AS application_status_code,
           submission_date
    FROM mto_app
    WHERE application_id IS NOT NULL
),
status AS (
    SELECT CAST(application_status_code AS INT) AS application_status_code,
           MAX(TRIM(description))               AS application_status
    FROM mto_app_status GROUP BY CAST(application_status_code AS INT)
),
ttype AS (
    SELECT mta_tenure_type_code, MAX(TRIM(description)) AS tenure_type
    FROM mto_tenure_type GROUP BY mta_tenure_type_code
),
tenure AS (
    SELECT CAST(tenure_number_id AS BIGINT) AS tenure_number_id, MAX(mta_tenure_type_code) AS mta_tenure_type_code
    FROM mto_tenure GROUP BY CAST(tenure_number_id AS BIGINT)
),
excluded AS (
    SELECT DISTINCT CAST(tenure_number_id AS BIGINT) AS tenure_number_id
    FROM mto_client_ten WHERE CAST(client_number_id AS BIGINT) = 200140
),
-- latest decision event per id, exactly as the Metabase SQL links it
decision AS (
    SELECT CAST(x.tenure_number_id AS BIGINT) AS tenure_number_id,
           MAX(CAST(e.event_number_id AS BIGINT)) AS event_number_id
    FROM app a
    JOIN mto_ten_evt x ON a.application_id = CAST(x.tenure_number_id AS BIGINT)
    JOIN mto_event e   ON CAST(x.event_number_id AS BIGINT) = CAST(e.event_number_id AS BIGINT)
    WHERE e.committed_ind = 'Y'
      AND TRIM(e.mta_event_type_code) IN ('MBAPR', 'MCD', 'PBAPR', 'PCD')
      AND a.application_status_code IN (1, 2, 3)
    GROUP BY CAST(x.tenure_number_id AS BIGINT)
),
evt AS (
    SELECT CAST(event_number_id AS BIGINT) AS event_number_id,
           MAX(effective_date) AS effective_date, MAX(TRIM(mta_event_type_code)) AS event_type_code
    FROM mto_event GROUP BY CAST(event_number_id AS BIGINT)
)
SELECT
    a.application_id,
    a.tenure_number_id,
    tt.tenure_type,
    a.application_status_code,
    s.application_status,
    a.submission_date,
    CAST(a.submission_date AS DATE)                                   AS submission_date_key,
    d.event_number_id                                                 AS decision_event_number_id,
    ev.event_type_code                                                AS decision_event_type_code,
    ev.effective_date                                                 AS decision_date,
    CAST(ev.effective_date AS DATE)                                   AS decision_date_key,
    CASE WHEN d.event_number_id IS NOT NULL THEN 1 ELSE 0 END         AS is_processed,
    CASE WHEN ev.effective_date IS NOT NULL
         THEN (UNIX_TIMESTAMP(ev.effective_date) - UNIX_TIMESTAMP(a.submission_date)) / 86400.0 END
                                                                      AS days_to_decision,
    CASE WHEN a.application_status_code NOT IN (1, 2, 3) THEN 1 ELSE 0 END AS is_open,
    CASE WHEN a.application_status_code NOT IN (1, 2, 3) AND a.submission_date IS NOT NULL
         THEN DATEDIFF(CURRENT_DATE(), CAST(a.submission_date AS DATE)) END AS open_age_days,
    CASE WHEN a.application_status_code IN (1, 2, 3) OR a.submission_date IS NULL THEN NULL
         WHEN DATEDIFF(CURRENT_DATE(), CAST(a.submission_date AS DATE)) <= 30  THEN '0-30'
         WHEN DATEDIFF(CURRENT_DATE(), CAST(a.submission_date AS DATE)) <= 60  THEN '31-60'
         WHEN DATEDIFF(CURRENT_DATE(), CAST(a.submission_date AS DATE)) <= 90  THEN '61-90'
         WHEN DATEDIFF(CURRENT_DATE(), CAST(a.submission_date AS DATE)) <= 120 THEN '91-120'
         ELSE '120+' END                                              AS open_age_bucket,
    CASE WHEN a.application_status_code IN (1, 2, 3) OR a.submission_date IS NULL THEN NULL
         WHEN DATEDIFF(CURRENT_DATE(), CAST(a.submission_date AS DATE)) <= 30  THEN 1
         WHEN DATEDIFF(CURRENT_DATE(), CAST(a.submission_date AS DATE)) <= 60  THEN 2
         WHEN DATEDIFF(CURRENT_DATE(), CAST(a.submission_date AS DATE)) <= 90  THEN 3
         WHEN DATEDIFF(CURRENT_DATE(), CAST(a.submission_date AS DATE)) <= 120 THEN 4
         ELSE 5 END                                                   AS open_age_bucket_sort,
    CASE WHEN t.tenure_number_id IS NOT NULL AND tt.tenure_type IS NOT NULL THEN 1 ELSE 0 END AS has_tenure,
    CASE WHEN x.tenure_number_id IS NOT NULL THEN 1 ELSE 0 END        AS is_excluded,
    CURRENT_DATE()                                                    AS built_date
FROM app a
LEFT JOIN tenure t   ON t.tenure_number_id = a.tenure_number_id
LEFT JOIN ttype tt   ON tt.mta_tenure_type_code = t.mta_tenure_type_code
LEFT JOIN status s   ON s.application_status_code = a.application_status_code
LEFT JOIN decision d ON d.tenure_number_id = a.tenure_number_id
LEFT JOIN evt ev     ON ev.event_number_id = d.event_number_id
LEFT JOIN excluded x ON x.tenure_number_id = a.tenure_number_id
""")
print("built dataframe:", df.count(), "rows,", len(df.columns), "cols")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Power BI cannot store dates before 1899-12-30 - null junk pre-1900 dates
for c, t in df.dtypes:
    if t in ("date", "timestamp"):
        df = df.withColumn(c, F.when(F.col(c) < F.lit("1900-01-01").cast(t), F.lit(None).cast(t)).otherwise(F.col(c)))

(df.write.format("delta").mode("overwrite")
   .option("overwriteSchema", "true").saveAsTable(TARGET_TABLE))
print("wrote", spark.table(TARGET_TABLE).count(), "rows to", TARGET_TABLE)

# Tie-out against Metabase dashboard 32 (tiles use has_tenure = 1 and is_excluded = 0)
spark.sql(f"""
    SELECT COALESCE(tenure_type, '(no tenure)') AS tenure_type, is_excluded,
           COUNT(*) AS received, SUM(is_processed) AS processed, SUM(is_open) AS open_now,
           ROUND(PERCENTILE_APPROX(days_to_decision, 0.5), 1) AS median_days_to_decision
    FROM {TARGET_TABLE}
    GROUP BY COALESCE(tenure_type, '(no tenure)'), is_excluded ORDER BY 1, 2
""").show(50, truncate=False)
spark.sql(f"""
    SELECT open_age_bucket, COUNT(*) AS open_applications
    FROM {TARGET_TABLE} WHERE is_open = 1 AND is_excluded = 0 AND open_age_bucket IS NOT NULL
    GROUP BY open_age_bucket, open_age_bucket_sort ORDER BY open_age_bucket_sort
""").show(truncate=False)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
