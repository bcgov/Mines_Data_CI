# fabric_copy_job module

Creates an **on-demand** Microsoft Fabric Copy Job that moves data from
a source (PostgreSQL / Oracle / etc.) to a Fabric Warehouse sink.

## Usage

```hcl
module "mds_copy" {
  source = "./modules/fabric_copy_job"

  workspace_id = var.fabric_workspace_id
  display_name = "mds-pg-to-warehouse"

  source_type          = "PostgreSQL"
  source_connection_id = module.postgres_connection.connection_id
  source_database      = "mds"
  source_schema        = "public"

  sink_workspace_id = var.fabric_workspace_id
  sink_warehouse_id = var.fabric_warehouse_id
  sink_schema       = "bronze"

  table_mappings = [
    { source_table = "mines",   sink_table = "mines" },
    { source_table = "permits", sink_table = "permits" },
  ]
}
```

## Running the job

This module creates the job definition only — no schedule is attached.
Trigger it via one of:

**Fabric Portal** — open the Copy Job, click *Run now*.

**Fabric CLI**
```bash
fab job run -w <workspace_id> -i <copy_job_id>
```

**REST API**
```bash
curl -X POST \
  -H "Authorization: Bearer $FABRIC_TOKEN" \
  "https://api.fabric.microsoft.com/v1/workspaces/<workspace_id>/items/<copy_job_id>/jobs/instances?jobType=CopyJob"
```

## Inputs

| Name | Description | Type | Default |
|---|---|---|---|
| `workspace_id` | Target Fabric workspace | string | — |
| `display_name` | Display name | string | — |
| `description` | Description | string | `On-demand Copy Job to Fabric Warehouse` |
| `source_type` | `PostgreSQL` or `Oracle` | string | — |
| `source_connection_id` | Fabric connection GUID | string | — |
| `source_database` | Source database name | string | — |
| `source_schema` | Source schema | string | `public` |
| `sink_workspace_id` | Sink workspace | string | — |
| `sink_warehouse_id` | Sink warehouse ID | string | — |
| `sink_schema` | Sink schema | string | `bronze` |
| `table_mappings` | `[{source_table, sink_table}]` | list(object) | — |

## Outputs

| Name | Description |
|---|---|
| `copy_job_id` | GUID of the Copy Job |
| `copy_job_display_name` | Display name |
| `run_command` | Ready-to-paste `fab job run` command |

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_fabric"></a> [fabric](#requirement\_fabric) | 1.10.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_fabric"></a> [fabric](#provider\_fabric) | 1.10.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [fabric_copy_job.this](https://registry.terraform.io/providers/microsoft/fabric/1.10.0/docs/resources/copy_job) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_description"></a> [description](#input\_description) | Description shown in the Fabric Portal. | `string` | `"On-demand Copy Job to Fabric Warehouse"` | no |
| <a name="input_display_name"></a> [display\_name](#input\_display\_name) | Display name shown in the Fabric Portal. | `string` | n/a | yes |
| <a name="input_sink_schema"></a> [sink\_schema](#input\_sink\_schema) | Destination schema in the warehouse (e.g. 'bronze'). | `string` | `"bronze"` | no |
| <a name="input_sink_warehouse_id"></a> [sink\_warehouse\_id](#input\_sink\_warehouse\_id) | Fabric Warehouse artifact ID (destination). | `string` | n/a | yes |
| <a name="input_sink_workspace_id"></a> [sink\_workspace\_id](#input\_sink\_workspace\_id) | Workspace ID of the destination Fabric Warehouse (often the same as workspace\_id). | `string` | n/a | yes |
| <a name="input_source_connection_id"></a> [source\_connection\_id](#input\_source\_connection\_id) | Fabric connection ID — typically the output of the fabric\_connection module. | `string` | n/a | yes |
| <a name="input_source_database"></a> [source\_database](#input\_source\_database) | Source database name. | `string` | n/a | yes |
| <a name="input_source_schema"></a> [source\_schema](#input\_source\_schema) | Source schema. For PostgreSQL typically 'public'; for Oracle this is the schema/user owning the tables. | `string` | `"public"` | no |
| <a name="input_source_type"></a> [source\_type](#input\_source\_type) | Source connector type. One of: PostgreSql, Oracle. | `string` | n/a | yes |
| <a name="input_table_mappings"></a> [table\_mappings](#input\_table\_mappings) | List of {source\_table, sink\_table} pairs. Each pair creates one table-to-table copy operation. | <pre>list(object({<br>    source_table = string<br>    sink_table   = string<br>  }))</pre> | n/a | yes |
| <a name="input_table_option"></a> [table\_option](#input\_table\_option) | Behaviour when target table doesn't exist. 'autoCreate' creates it from the source schema; 'useExistingTable' requires it to exist already. | `string` | `"autoCreate"` | no |
| <a name="input_workspace_id"></a> [workspace\_id](#input\_workspace\_id) | Fabric workspace ID where the Copy Job will be created. | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_copy_job_display_name"></a> [copy\_job\_display\_name](#output\_copy\_job\_display\_name) | Display name. |
| <a name="output_copy_job_id"></a> [copy\_job\_id](#output\_copy\_job\_id) | GUID of the created Copy Job. |
| <a name="output_run_command"></a> [run\_command](#output\_run\_command) | Fabric CLI command to trigger this Copy Job on-demand. |
<!-- END_TF_DOCS -->