# fabric_data_pipeline module

Creates a Microsoft Fabric **Data Pipeline** with one Copy activity per
table mapping. Source is a PostgreSQL connection referenced by connection ID.
Sink is a Fabric Warehouse.

Uses the confirmed-working ADF-style Copy activity schema with
`PostgreSqlSource` and `WarehouseSink` — the same schema shown in the
official Microsoft Fabric documentation examples.

## Usage

```hcl
module "pipeline_mds_to_bronze" {
  source = "./modules/fabric_data_pipeline"

  providers = {
    fabric.auth = fabric.auth
  }

  workspace_id         = "8f380f88-5ce5-48d1-9fa5-fbbfbe2685a0"
  display_name         = "pl-mds-core-to-bronze"
  source_connection_id = "21b383a1-c561-4540-980d-ce3683e89236"
  source_database      = "mds"
  source_schema        = "public"

  sink_workspace_id    = "8f380f88-5ce5-48d1-9fa5-fbbfbe2685a0"
  sink_warehouse_id    = "9ed9a608-33e5-408b-bd51-adc2dad1e7ab"
  sink_schema          = "bronze"

  table_option         = "autoCreate"
  write_behavior       = "insert"

  table_mappings = [
    { source_table = "etl_permit",  sink_table = "etl_permit"  },
    { source_table = "camp_detail", sink_table = "camp_detail" },
  ]
}
```

## Running the pipeline

Trigger it via the Fabric Portal (Run) or via REST API:

```bash
TOKEN=$(az account get-access-token --resource https://api.fabric.microsoft.com --query accessToken -o tsv)

curl -X POST \
  -H "Authorization: Bearer $TOKEN" \
  "https://api.fabric.microsoft.com/v1/workspaces/<workspace_id>/items/<pipeline_id>/jobs/instances?jobType=Pipeline"
```

Or use the `run_rest_command` Terraform output directly:
```bash
TOKEN=$(az account get-access-token --resource https://api.fabric.microsoft.com --query accessToken -o tsv)
eval $(terraform output -raw run_rest_command)
```

## On-premises sources

If your PostgreSQL is behind a private endpoint or on-prem, set:

```hcl
enable_staging = true
```

You'll also need an external Azure Storage staging account configured in
the pipeline. Staging is required by Fabric when copying from on-premises
connections to a Warehouse sink — workspace-internal staging is not supported.

## Inputs

| Name | Description | Type | Default |
|---|---|---|---|
| `workspace_id` | Target workspace | string | — |
| `display_name` | Pipeline display name | string | — |
| `description` | Pipeline description | string | `On-demand Data Pipeline: PostgreSQL → Fabric Warehouse` |
| `source_connection_id` | Fabric connection GUID | string | — |
| `source_database` | PostgreSQL database | string | — |
| `source_schema` | PostgreSQL schema | string | `public` |
| `sink_workspace_id` | Sink workspace | string | — |
| `sink_warehouse_id` | Sink warehouse ID | string | — |
| `sink_schema` | Sink schema | string | `bronze` |
| `table_mappings` | `[{source_table, sink_table}]` | list(object) | — |
| `write_behavior` | `insert` or `upsert` | string | `insert` |
| `table_option` | `autoCreate` or `none` | string | `autoCreate` |
| `allow_data_truncation` | Allow truncation on type mismatch | bool | `true` |
| `enable_staging` | Enable staging for on-prem sources | bool | `false` |
| `activity_timeout` | Timeout per activity | string | `0.12:00:00` |
| `activity_retry` | Retry count per activity | number | `0` |

## Outputs

| Name | Description |
|---|---|
| `pipeline_id` | GUID of the Data Pipeline |
| `pipeline_display_name` | Display name |
| `run_rest_command` | Ready-to-use REST API trigger command |

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.6 |
| <a name="requirement_fabric"></a> [fabric](#requirement\_fabric) | >= 1.5 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_fabric.auth"></a> [fabric.auth](#provider\_fabric.auth) | >= 1.5 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [fabric_data_pipeline.this](https://registry.terraform.io/providers/microsoft/fabric/latest/docs/resources/data_pipeline) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_activity_retry"></a> [activity\_retry](#input\_activity\_retry) | Number of retry attempts per activity on failure. | `number` | `0` | no |
| <a name="input_activity_timeout"></a> [activity\_timeout](#input\_activity\_timeout) | Timeout per Copy activity in d.HH:MM:SS format. | `string` | `"0.12:00:00"` | no |
| <a name="input_description"></a> [description](#input\_description) | Description shown in the Fabric Portal. | `string` | `"Control table driven pipeline: PostgreSQL → Lakehouse raw files (parquet) with full logging"` | no |
| <a name="input_display_name"></a> [display\_name](#input\_display\_name) | Display name shown in the Fabric Portal. | `string` | n/a | yes |
| <a name="input_enable_staging"></a> [enable\_staging](#input\_enable\_staging) | Copy through Fabric workspace staging: source to staging, then staging to the Lakehouse. | `bool` | `false` | no |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment name written to app.pipeline\_log (e.g. DEV, TEST, PROD). | `string` | `"DEV"` | no |
| <a name="input_folder_id"></a> [folder\_id](#input\_folder\_id) | Fabric workspace folder ID where the Data Pipeline will be created. | `string` | n/a | yes |
| <a name="input_lakehouse_id"></a> [lakehouse\_id](#input\_lakehouse\_id) | Artifact ID of the destination Fabric Lakehouse. | `string` | n/a | yes |
| <a name="input_lakehouse_name"></a> [lakehouse\_name](#input\_lakehouse\_name) | Display name of the destination Fabric Lakehouse. | `string` | n/a | yes |
| <a name="input_parallel_copies"></a> [parallel\_copies](#input\_parallel\_copies) | Max number of tables to copy in parallel within the same ForEach batch. | `number` | `10` | no |
| <a name="input_pipeline_name_param_default"></a> [pipeline\_name\_param\_default](#input\_pipeline\_name\_param\_default) | Default value for the pipeline\_name parameter shown in the Fabric Portal run dialog. | `string` | `""` | no |
| <a name="input_sink_warehouse_name"></a> [sink\_warehouse\_name](#input\_sink\_warehouse\_name) | Display name of the Fabric Warehouse. Written into the `database` field of<br>the control-table Lookup datasets and every logging Script activity, so the<br>generic SQL connection knows which database to run against.<br><br>No default on purpose: the previous hardcoded default silently pointed at a<br>warehouse that no longer exists. Pass it from the warehouse module, e.g.<br>sink\_warehouse\_name = module.fabric\_warehouse\_01.warehouse.display\_name | `string` | n/a | yes |
| <a name="input_source_connection_id"></a> [source\_connection\_id](#input\_source\_connection\_id) | Fabric connection ID for the source (PostgreSQL, Oracle or Dataverse). Used for all tables driven by the control table. | `string` | n/a | yes |
| <a name="input_source_type"></a> [source\_type](#input\_source\_type) | Source type: PostgreSql (default), Oracle, or Dataverse (FetchXML, FULL loads only). Sets the copy source type, dataset type and query property. | `string` | `"PostgreSql"` | no |
| <a name="input_triggered_by_default"></a> [triggered\_by\_default](#input\_triggered\_by\_default) | Default value for the triggered\_by pipeline parameter. | `string` | `"manual"` | no |
| <a name="input_warehouse_connection_id"></a> [warehouse\_connection\_id](#input\_warehouse\_connection\_id) | Fabric connection ID for the warehouse (output of the fabric\_connection module). Used by Script and Lookup activities to connect to app.pipeline\_control and app.pipeline\_log. | `string` | n/a | yes |
| <a name="input_watermark_lag_days"></a> [watermark\_lag\_days](#input\_watermark\_lag\_days) | n/a | `number` | `7` | no |
| <a name="input_workspace_id"></a> [workspace\_id](#input\_workspace\_id) | Fabric workspace ID where the Data Pipeline will be created. | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_pipeline_display_name"></a> [pipeline\_display\_name](#output\_pipeline\_display\_name) | Display name of the Data Pipeline. |
| <a name="output_pipeline_id"></a> [pipeline\_id](#output\_pipeline\_id) | GUID of the created Data Pipeline. |
| <a name="output_run_rest_command"></a> [run\_rest\_command](#output\_run\_rest\_command) | curl command to trigger this pipeline on-demand (replace TOKEN). |
<!-- END_TF_DOCS -->