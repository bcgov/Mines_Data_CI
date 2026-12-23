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
# GOLD TRANSFORM — fact_mto_application_status   (MTO Executive Summary: days spent in each status)
#   Cell 1  imports + Spark properties              (this cell)
#   Cell 2  derive TARGET_TABLE from notebook name + register sources
#   Cell 3  drop the existing stg table
#   Cell 4  SparkSQL business logic -> DataFrame
#   Cell 5  write the DataFrame to TARGET_TABLE + tie-out
#
# Grain: one row per application and status period. Added 2026-12-17.
# Fact type: reload_fact — full rebuild every run. Level 0 (silver only).
# Logic follows Mike McRae's Metabase question 424:
#   - committed status-change events per application, in date order
#   - INITIAL period    = submission date to the first event, in the event's old status
#   - each event opens a period in its new status, ending at the next event
#   - the last period is CURRENT and ends at the build time
#   - applications with no committed event get one CURRENT period in their present status
# The Metabase tile leaves out statuses 1, 2 and 3; is_final_status marks them here.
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
spark.table("silver.mta_appli_event").createOrReplaceTempView("mto_app_evt")
spark.table("silver.mta_event").createOrReplaceTempView("mto_event")
spark.table("silver.mta_application_status_code").createOrReplaceTempView("mto_app_status")

print("notebook:", NOTEBOOK_NAME, "-> target:", TARGET_TABLE)
print("mta_appli_event source rows:", spark.table("mto_app_evt").count())
print("mta_event rows:", spark.table("mto_event").count(), "| distinct events:", spark.table("mto_event").select("event_number_id").distinct().count())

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
    SELECT CAST(application_id AS BIGINT) AS application_id,
           CAST(application_status_code AS INT) AS current_status, submission_date
    FROM mto_app WHERE application_id IS NOT NULL
),
status AS (
    SELECT CAST(application_status_code AS INT) AS application_status_code,
           MAX(TRIM(description))               AS application_status
    FROM mto_app_status GROUP BY CAST(application_status_code AS INT)
),
-- one row per event and per application event: the raw load can land the same row twice
evt AS (
    SELECT CAST(event_number_id AS BIGINT) AS event_number_id,
           MAX(effective_date) AS effective_date, MAX(committed_ind) AS committed_ind
    FROM mto_event GROUP BY CAST(event_number_id AS BIGINT)
),
app_evt AS (
    SELECT DISTINCT CAST(application_id AS BIGINT)              AS application_id,
                    CAST(event_number_id AS BIGINT)             AS event_number_id,
                    CAST(application_status_code_new AS INT)    AS status_new,
                    CAST(application_status_code_old AS INT)    AS status_old
    FROM mto_app_evt
),
committed_events AS (
    SELECT a.application_id, a.submission_date,
           ae.event_number_id, ae.status_new, ae.status_old,
           e.effective_date,
           ROW_NUMBER() OVER (PARTITION BY a.application_id
                              ORDER BY e.effective_date, ae.event_number_id) AS event_sequence,
           LEAD(e.effective_date) OVER (PARTITION BY a.application_id
                              ORDER BY e.effective_date, ae.event_number_id) AS next_effective_date
    FROM app a
    JOIN app_evt ae ON a.application_id = ae.application_id
    JOIN evt e      ON ae.event_number_id = e.event_number_id
    WHERE e.committed_ind = 'Y'
),
periods AS (
    SELECT application_id, status_old AS status_code, submission_date AS status_start_date,
           effective_date AS status_end_date, 'INITIAL' AS period_type
    FROM committed_events WHERE event_sequence = 1
    UNION ALL
    SELECT application_id, status_new, effective_date,
           COALESCE(next_effective_date, CURRENT_TIMESTAMP()),
           CASE WHEN next_effective_date IS NULL THEN 'CURRENT' ELSE 'HISTORICAL' END
    FROM committed_events
    UNION ALL
    SELECT a.application_id, a.current_status, a.submission_date, CURRENT_TIMESTAMP(), 'CURRENT'
    FROM app a
    WHERE NOT EXISTS (SELECT 1 FROM committed_events c WHERE c.application_id = a.application_id)
)
SELECT
    p.application_id,
    p.status_code,
    s.application_status,
    p.period_type,
    p.status_start_date,
    CAST(p.status_start_date AS DATE)                                 AS status_start_date_key,
    p.status_end_date,
    (UNIX_TIMESTAMP(p.status_end_date) - UNIX_TIMESTAMP(p.status_start_date)) / 86400.0 AS days_in_status,
    CASE WHEN p.status_code IN (1, 2, 3) THEN 1 ELSE 0 END            AS is_final_status,
    CURRENT_DATE()                                                    AS built_date
FROM periods p
LEFT JOIN status s ON s.application_status_code = p.status_code
WHERE p.status_code IS NOT NULL
  AND p.status_start_date IS NOT NULL
  AND p.status_end_date >= p.status_start_date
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

# Tie-out against Metabase question 424 (days are summed per application and status first)
spark.sql(f"""
    WITH tot AS (
        SELECT application_id, application_status, SUM(days_in_status) AS total_days
        FROM {TARGET_TABLE} WHERE is_final_status = 0 GROUP BY application_id, application_status
    )
    SELECT application_status, COUNT(*) AS applications, ROUND(AVG(total_days), 0) AS avg_days,
           ROUND(PERCENTILE_APPROX(total_days, 0.5), 0) AS median_days,
           ROUND(MIN(total_days), 0) AS min_days, ROUND(MAX(total_days), 0) AS max_days
    FROM tot GROUP BY application_status ORDER BY applications DESC
""").show(50, truncate=False)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
