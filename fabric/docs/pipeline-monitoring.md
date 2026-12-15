# Pipeline Monitoring dashboard

A Power BI report over the warehouse's pipeline logging tables, published with the
rest of `fabric/items/` by `.github/workflows/fabric.yml`.

| Item | Path |
|------|------|
| Semantic model | `fabric/items/semantic-models/Pipeline Monitoring Semantic Model.SemanticModel` |
| Report | `fabric/items/reports/Pipeline Monitoring Report.Report` (open `Pipeline Monitoring Report.pbip` in Desktop) |
| One-time setup helper (run by hand) | `fabric/configure_monitoring.py` |

## Data

| Model table | Source | Grain |
|-------------|--------|-------|
| `Pipeline Log` | `app.pipeline_log` (written by `app.usp_pipeline_log` START/END from every `pl_ingest_*` pipeline) | one row per table per pipeline run |
| `Pipeline Control` | `app.pipeline_control` (seeded by `src/data/load_control.sql`) | one row per configured source table |
| `Date` | calculated, first logged day to today | day (UTC) |

`Pipeline Log[control_id]` is parsed from `activity_run_id` (`<pipeline RunId>-<control_id>`)
and related to `Pipeline Control[control_id]`, so every log row picks up its data source
(`source_system`) and load type. Connection strings, Key Vault URLs and query templates are
not imported.

Storage mode is Import (small tables; lets the model add run date, duration and target
object). Parameters in `expressions.tmdl`:

- `SqlEndpoint`, `WarehouseName`: the DEV values; `fabric/parameter.yml.tpl` rewrites
  both for TEST and PROD at publish time, like the other models.
- `HistoryDays` (default 180): how much of `app.pipeline_log` to import.

## Pages

1. **Overview**: runs, success rate, failures, average duration, last run status, hours since
   the last run; tables, data sources and pipelines configured vs processed; runs per day;
   duration trend.
2. **Runs**: one row per pipeline run (status, duration, tables, failed tables, rows), runs
   and duration by pipeline.
3. **Table loads**: loads per day, slowest tables, and a per-table grid (loads, failures,
   success rate, avg/max seconds, rows written, last load).
4. **Failures**: failed runs/loads/tables, failures per day, by error code, and the failed
   rows with their error messages.
5. **Control table**: the configured inventory: tables, data sources, source schemas,
   incremental vs full, never run, last run failed, not run in 48 hours.

Slicers: run date, pipeline, data source, load type. Times are UTC, as stored.

Definitions: a *run* is one `run_id`; it is FAILED if any of its table loads failed and
RUNNING while any load is still RUNNING. A *table load* is one log row. *Tables processed*
counts distinct `target_schema/target_table`; *data sources processed* counts distinct
`source_system` among the loaded tables.

## Deployment

Deployment uses the existing `fabric.yml` workflow and `fabric/deploy.py`, unchanged.
Merging to `dev` (then `test`, `main`) publishes the model and the report, the same as
every other report.

The model is in Import mode, so it needs an explicit connection. Each deployment binds it to
that environment's warehouse connection: `fabric/parameter.yml.tpl` loads
`fabric/items/connection-bindings/<ENV>.yml`, which holds the connection ID.

| Environment | Connection |
|-------------|------------|
| DEV | `warehouse-mcm-mdp-dev` |
| TEST | `warehouse-mcm-mdp-test` |
| PROD | `warehouse-mcm-mdp-prod` |

The deployment service principal must be a user of each connection. If binding fails, the
deployment still succeeds and the job log shows a warning or error, so check the
**Publish Fabric items** step.

### One-time setup per workspace

Publishing does not load data or set a schedule. After the first publish to each workspace:

1. Choose **Refresh now** on the model.
2. In the model's **Settings → Scheduled refresh**, add 09:00, 12:00 and 18:00 Pacific
   (pipelines run 08:00 and 17:00). Only the model's owner can change this.

`fabric/configure_monitoring.py` does both. It needs `requests` and `azure-identity`, and
`FABRIC_WORKSPACE_ID`, `AZURE_TENANT_ID`, `AZURE_CLIENT_ID` and `AZURE_CLIENT_SECRET` set to
the deployment service principal's values. Set `MONITOR_CONNECTION_ID` as well only if the
deployment could not bind the connection. It prints a warning and still exits 0 if a step
fails, so read the output.

If the connection has to be set by hand, use **Settings → Gateway and cloud connections**.

## Editing

Open `fabric/items/reports/Pipeline Monitoring Report.pbip` in Power BI Desktop (PBIR and
TMDL preview features on). Desktop connects with the DEV values; sign in with your
organizational account when prompted. Commit the changed files; do not commit
`.pbi/localSettings.json` or `cache.abf`.
