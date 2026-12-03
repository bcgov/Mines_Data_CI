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
# GOLD TRANSFORM — fact_now_delay   (NoW Received report tab 6 "After the permit": time net of delays)
#   Cell 1  imports + Spark properties              (this cell)
#   Cell 2  derive TARGET_TABLE from notebook name + register sources
#   Cell 3  drop the existing stg table
#   Cell 4  SparkSQL business logic -> DataFrame
#   Cell 5  write the DataFrame to TARGET_TABLE + tie-out
#
# Grain: one row per delay (now_application_delay_id). Added 2026-12-03.
# Fact type: reload_fact — full rebuild every run. Level 0 (silver only).
# now_application_id comes from now_application_identity (delays carry the guid only).
# delay_days = end - start in decimal days (closed delays only); open delays have is_open = 1.
# Free-text delay comments are deliberately left out.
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

spark.table("silver.now_application_delay").createOrReplaceTempView("dly_nad")
spark.table("silver.now_application_delay_type").createOrReplaceTempView("dly_nadt")
spark.table("silver.now_application_identity").createOrReplaceTempView("dly_nid")
print("notebook:", NOTEBOOK_NAME, "-> target:", TARGET_TABLE)
print("now_application_delay source rows:", spark.table("dly_nad").count())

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
WITH ident AS (
    SELECT now_application_guid, MAX(now_application_id) AS now_application_id
    FROM dly_nid GROUP BY now_application_guid
),
dtype AS (
    SELECT delay_type_code, MAX(description) AS description
    FROM dly_nadt GROUP BY delay_type_code
)
SELECT
    nad.now_application_delay_id,
    nad.now_application_delay_guid,
    nad.now_application_guid,
    i.now_application_id,
    nad.delay_type_code,
    t.description                                         AS delay_type,
    nad.start_date,
    CAST(nad.start_date AS DATE)                          AS start_date_key,
    nad.end_date,
    CAST(nad.end_date AS DATE)                            AS end_date_key,
    CASE WHEN nad.start_date IS NOT NULL AND nad.end_date IS NULL THEN 1 ELSE 0 END AS is_open,
    CASE WHEN nad.start_date IS NOT NULL AND nad.end_date IS NOT NULL
         THEN (UNIX_TIMESTAMP(nad.end_date) - UNIX_TIMESTAMP(nad.start_date)) / 86400.0 END
                                                          AS delay_days,
    CURRENT_DATE()                                        AS built_date
FROM dly_nad nad
LEFT JOIN ident i ON i.now_application_guid = nad.now_application_guid
LEFT JOIN dtype t ON t.delay_type_code = nad.delay_type_code
WHERE nad.now_application_delay_id IS NOT NULL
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
    SELECT delay_type, COUNT(*) AS delays, SUM(is_open) AS open_delays,
           COUNT(DISTINCT now_application_id) AS applications,
           SUM(CASE WHEN now_application_id IS NULL THEN 1 ELSE 0 END) AS no_core_app,
           ROUND(SUM(delay_days), 1) AS total_days
    FROM {TARGET_TABLE}
    GROUP BY delay_type ORDER BY delays DESC
""").show(50, truncate=False)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
