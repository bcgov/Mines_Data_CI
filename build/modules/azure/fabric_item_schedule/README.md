# fabric_item_schedule

Recurring trigger for a Fabric item (Data Pipeline, notebook, …) via the Job
Scheduler REST API. The `microsoft/fabric` provider has no schedule resource
yet ([issue #179]), so this module wraps the API the same way
`fabric_connection` does.

## Usage

```hcl
module "schedule_pipeline_mds" {
  source = "../modules/azure/fabric_item_schedule"

  workspace_id = module.fabric_workspace_01.workspace_id
  item_id      = module.pipeline_raw_to_bronze.pipeline_id
  job_type     = "Pipeline"
  label        = "pl_ingest_mds"

  times              = ["08:00", "17:00"]
  local_time_zone_id = "Pacific Standard Time"
  enabled            = true
}
```

## Idempotency

`upsert_schedule.sh` lists the item's schedules before writing:

| State              | Action                       |
| ------------------ | ---------------------------- |
| no schedule exists | `POST` — create              |
| schedule exists    | `PATCH` — update in place    |

Re-applying never stacks duplicate triggers. The `null_resource` re-runs only
when `times`, `enabled`, the time zone, or the date window change, because
`triggers.payload_hash` is a hash of the request body.

This module assumes it is the **only** owner of schedules on the item: it
adopts the first schedule the API returns. If someone adds a second schedule
by hand in the portal, Terraform will not see or manage it.

## Time zones

`local_time_zone_id` takes a **Windows** time zone ID, not an IANA name.
Use `Pacific Standard Time` (not `America/Vancouver`) — it observes daylight
saving automatically, so 08:00 stays 08:00 local through the PST ↔ PDT switch.

## Parameters at run time

The Fabric scheduler cannot pass pipeline parameters, so scheduled runs use the
pipeline's **default** parameter values. For these ingest pipelines that means
`override_from_date` / `override_to_date` stay empty and the run is a normal
incremental load off the stored watermark.

One consequence: `triggered_by` also takes its default (`manual`), so
`app.pipeline_log` will record scheduled runs as `manual`. If most runs will be
scheduled, set `triggered_by_default = "schedule"` on the pipeline module to
make the logs read correctly, at the cost of portal-triggered runs also
reporting `schedule`.

## Requirements

- `az`, `curl`, `python3` on the runner
- `ARM_CLIENT_ID`, `ARM_CLIENT_SECRET`, `ARM_TENANT_ID` in the environment
- The SP needs Contributor (or higher) on the workspace. Create and Update
  Item Schedule both support service principal identities.

[issue #179]: https://github.com/microsoft/terraform-provider-fabric/issues/179

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.6 |
| <a name="requirement_external"></a> [external](#requirement\_external) | >= 2.0 |
| <a name="requirement_null"></a> [null](#requirement\_null) | >= 3.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_external"></a> [external](#provider\_external) | >= 2.0 |
| <a name="provider_null"></a> [null](#provider\_null) | >= 3.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [null_resource.schedule](https://registry.terraform.io/providers/hashicorp/null/latest/docs/resources/resource) | resource |
| [external_external.schedule_id](https://registry.terraform.io/providers/hashicorp/external/latest/docs/data-sources/external) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_enabled"></a> [enabled](#input\_enabled) | Whether the schedule is active. Set false to keep the trigger defined but paused. | `bool` | `true` | no |
| <a name="input_end_date_time"></a> [end\_date\_time](#input\_end\_date\_time) | Schedule expiry timestamp, yyyy-MM-ddTHH:mm:ss. Must be later than start\_date\_time. | `string` | `"2099-12-31T23:59:00"` | no |
| <a name="input_item_id"></a> [item\_id](#input\_item\_id) | Fabric item ID to schedule (e.g. module.pipeline\_x.pipeline\_id). | `string` | n/a | yes |
| <a name="input_job_type"></a> [job\_type](#input\_job\_type) | Fabric job type for the item. Data Pipelines use 'Pipeline'; notebooks use 'RunNotebook'. | `string` | `"Pipeline"` | no |
| <a name="input_label"></a> [label](#input\_label) | Human-readable name used only in log output, so a CI run shows which pipeline was scheduled. | `string` | `""` | no |
| <a name="input_local_time_zone_id"></a> [local\_time\_zone\_id](#input\_local\_time\_zone\_id) | Windows time zone ID the times are interpreted in. "Pacific Standard Time"<br>covers BC and observes daylight saving automatically, so 08:00 stays 08:00<br>local year-round. Do not use IANA names like America/Vancouver here. | `string` | `"Pacific Standard Time"` | no |
| <a name="input_start_date_time"></a> [start\_date\_time](#input\_start\_date\_time) | Schedule activation timestamp, yyyy-MM-ddTHH:mm:ss. Kept as a fixed literal<br>(not a timestamp() call) so re-applying does not change the payload hash and<br>re-trigger the schedule on every run. | `string` | `"2026-01-01T00:00:00"` | no |
| <a name="input_times"></a> [times](#input\_times) | Daily run times in hh:mm (24h), local to local\_time\_zone\_id. Max 100 slots. | `list(string)` | <pre>[<br>  "08:00",<br>  "17:00"<br>]</pre> | no |
| <a name="input_workspace_id"></a> [workspace\_id](#input\_workspace\_id) | Fabric workspace ID that owns the item being scheduled. | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_enabled"></a> [enabled](#output\_enabled) | Whether the schedule is currently active. |
| <a name="output_local_time_zone_id"></a> [local\_time\_zone\_id](#output\_local\_time\_zone\_id) | Windows time zone the run times are interpreted in. |
| <a name="output_schedule_id"></a> [schedule\_id](#output\_schedule\_id) | GUID of the Fabric item schedule — stored in Terraform state. |
| <a name="output_times"></a> [times](#output\_times) | Daily run times applied to the item, local to local\_time\_zone\_id. |
<!-- END_TF_DOCS -->