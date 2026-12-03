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
# GOLD TRANSFORM — fact_now_stage   (NoW Received report tab 5 "Decided" + real stage dates on tab 3)
#   Cell 1  imports + Spark properties              (this cell)
#   Cell 2  derive TARGET_TABLE from notebook name + register sources
#   Cell 3  drop the existing stg table
#   Cell 4  SparkSQL business logic -> DataFrame
#   Cell 5  write the DataFrame to TARGET_TABLE + tie-out
#
# Grain: one row per progress record (application_progress_id). Added 2026-12-03.
# Fact type: reload_fact — full rebuild every run. Level 0 (silver only).
# Stages kept = the five 2391 reports: REV, REF, CON, PUB, DFT.
# stage_status (same rule as 2391): start set, end empty -> In progress;
#   both empty -> Not started; otherwise Complete.
# stage_days = end - start in decimal days (Complete only);
# days_in_stage_so_far = today - start (In progress only, as of the build date).
# active_ind is kept as a column (2391 does not filter on it).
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

spark.table("silver.now_application_progress").createOrReplaceTempView("stg_nap")
print("notebook:", NOTEBOOK_NAME, "-> target:", TARGET_TABLE)
print("now_application_progress source rows:", spark.table("stg_nap").count())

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
SELECT
    nap.application_progress_id,
    nap.now_application_id,
    nap.application_progress_status_code                 AS stage_code,
    CASE nap.application_progress_status_code
        WHEN 'REV' THEN 'Technical review'
        WHEN 'REF' THEN 'Referral'
        WHEN 'CON' THEN 'Consultation'
        WHEN 'PUB' THEN 'Public comment'
        WHEN 'DFT' THEN 'Draft permit'
    END                                                  AS stage_name,
    CASE nap.application_progress_status_code
        WHEN 'REV' THEN 1 WHEN 'REF' THEN 2 WHEN 'CON' THEN 3 WHEN 'PUB' THEN 4 WHEN 'DFT' THEN 5
    END                                                  AS stage_order,
    nap.start_date,
    CAST(nap.start_date AS DATE)                         AS start_date_key,
    nap.end_date,
    CAST(nap.end_date AS DATE)                           AS end_date_key,
    CASE WHEN nap.start_date IS NOT NULL AND nap.end_date IS NULL THEN 'In progress'
         WHEN nap.start_date IS NULL AND nap.end_date IS NULL     THEN 'Not started'
         ELSE 'Complete' END                             AS stage_status,
    CASE WHEN nap.start_date IS NOT NULL AND nap.end_date IS NOT NULL
         THEN (UNIX_TIMESTAMP(nap.end_date) - UNIX_TIMESTAMP(nap.start_date)) / 86400.0 END
                                                         AS stage_days,
    CASE WHEN nap.start_date IS NOT NULL AND nap.end_date IS NULL
         THEN (UNIX_TIMESTAMP(CAST(CURRENT_DATE() AS TIMESTAMP)) - UNIX_TIMESTAMP(nap.start_date)) / 86400.0 END
                                                         AS days_in_stage_so_far,
    nap.active_ind,
    CURRENT_DATE()                                       AS built_date
FROM stg_nap nap
WHERE nap.application_progress_status_code IN ('REV', 'REF', 'CON', 'PUB', 'DFT')
  AND nap.now_application_id IS NOT NULL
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

spark.sql(f"""
    SELECT stage_order, stage_name, stage_status, COUNT(*) AS records,
           COUNT(DISTINCT now_application_id) AS applications,
           ROUND(AVG(stage_days), 1) AS avg_days_complete
    FROM {TARGET_TABLE}
    GROUP BY stage_order, stage_name, stage_status ORDER BY stage_order, stage_status
""").show(50, truncate=False)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
