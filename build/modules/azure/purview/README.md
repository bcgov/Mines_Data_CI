# Purview

Registers the Fabric tenant as a Purview data source with a recurring scan, and
grants a list of principals Root Collection Admin. Attaches to the tenant's
existing Purview account by default; can create one where the tenant has none.

## One account per tenant

A Microsoft Entra tenant may hold exactly one Purview account. Creating a second
fails at the ARM layer:

```
Error: creating Account ... unexpected status 409 (409 Conflict) with error:
35001: Validation failed for <name>. An Enterprise Tenant-level Purview Account
already exists for tenant with ID: <tenant>.
```

So `create_account` defaults to `false` and the module discovers the account
instead. The Fabric data source and scan are named from the workspace
convention (`mcm-mdp-fabric01-dev`), not the account name, so each environment
gets its own entry under the shared account.

Find the existing account:

```bash
az graph query -q "Resources | where type =~ 'microsoft.purview/accounts' | project name, resourceGroup, subscriptionId, location"
```

Discovery covers only the subscription Terraform is authenticated against. If
the account lives in another subscription, the deploying principal needs Reader
on it and `purview_account_name` must be set. If the subscription holds more
than one account, the module stops and asks which to use rather than guessing.

Set `create_account = true` only for a tenant with no account, or one holding
pre-existing quota for several. Additional accounts otherwise require a quota
increase from Microsoft support.

## Usage

```hcl
module "purview_01" {
  source = "../modules/azure/purview"

  env             = var.ENVIRONMENT
  prefix          = var.PREFIX
  project         = var.PROJECT
  instance_number = "01"
  location        = var.LOCATION

  purview_account_name = var.PURVIEW_ACCOUNT_NAME # null = discover
  admins               = var.WORKSPACE_OWNERS
  scan_workspace_ids   = [module.fabric_workspace_01.workspace_id]
}
```

## What Terraform manages, and what it does not

| Layer | Managed by | Resource |
|-------|-----------|----------|
| Account discovery | `azurerm` / `azapi` | `azurerm_resources` data source, then `azapi_resource` to read identity and endpoints |
| Account creation (opt-in) | `azurerm` | `azurerm_purview_account` |
| Root Collection Admin | REST via `local-exec` | `add_root_collection_admins.sh` |
| ARM RBAC on the account (optional) | `azurerm` | `azurerm_role_assignment` |
| Fabric data source, scan, schedule | REST via `local-exec` | `configure_fabric_scan.sh` |

There is no Terraform provider for the Purview scanning data plane, so the last
row is driven by `configure_fabric_scan.sh` in the same way
`modules/azure/fabric_connection` drives the Fabric connections API. Every call
is an idempotent `PUT`, so re-running an apply is safe. Terraform state holds a
hash of the scan configuration, not the scan itself.

`azapi_resource` is used for the second read because azurerm ships
`azurerm_purview_account` only as a managed resource — there is no data source
of that name, so an existing account's managed identity principal ID and
endpoints are not reachable through azurerm at all.

Attaching to an existing account does not modify it — network posture,
identity and tags stay as their owner set them. Only collection admins, the data
source and the scan are added.

### Why admin grants are not an `azapi_resource_action`

Each `addRootCollectionAdmin` call rewrites the root collection's metadata
policy under optimistic concurrency. One `azapi_resource_action` per admin means
Terraform issues them in parallel, they all read the same entity tag, and the
losers fail:

```
400 / 1002 — The payload is invalid.
             Error: The entity Etag did not match in artifact store.
```

`add_root_collection_admins.sh` makes the calls one at a time with a settle gap
between them, and retries the etag collision with exponential backoff. It also
retries 409/429/5xx, which is what a freshly created account returns while its
root collection policy is still being written. A genuinely malformed payload or
a 403 fails immediately rather than burning six attempts.

## Permissions

The deploying service principal needs, on the Purview account:

- `Microsoft.Purview/accounts/read` — Reader is enough for discovery.
- `Microsoft.Purview/accounts/addRootCollectionAdmin/action` — carried by Owner
  and Contributor. Without it the admin grants fail with 403.
- Root Collection Admin in the catalog itself, to register the data source and
  scan. `include_deploying_principal_as_admin` (default true) grants this via
  the action above. On an account created here it is redundant — the creator
  gets the role automatically — but on someone else's account it is the step
  that makes the data plane usable.

If the principal cannot be granted the ARM action, ask a current collection
admin to add it under **Data Map → Collections → Root → Role assignments**, then
set `include_deploying_principal_as_admin = false`.

`enable_rbac_assignments` is off by default because the landing-zone service
principal generally lacks `Microsoft.Authorization/roleAssignments/write`. Turn
it on only if the admins also need to manage the Azure resource itself; catalog
access does not depend on it.

## Manual prerequisites for the Fabric scan

Three steps cannot be expressed in Terraform, and the scan will fail its
connection test until they are done:

1. Create an Entra security group (or reuse one) and add the Purview managed
   identity to it — `purview_identity_principal_id` is emitted as an output for
   exactly this.
2. In the Fabric admin portal → **Tenant settings** → **Admin API settings**,
   enable **Allow service principals to use read-only admin APIs** for that
   group, plus **Enhance admin APIs responses with detailed metadata**.
3. Under **OneLake settings**, enable **Users can access data stored in OneLake
   with apps external to Fabric**.

Microsoft asks for roughly 15 minutes between changing those tenant settings and
running a scan.

## Notes

- **Fabric and Power BI are one connector.** The portal calls the data source
  "Fabric"; on the wire the kind is still `PowerBI`, and the scan kind is
  `PowerBIMsi`. Scanning the tenant brings in Fabric items — lakehouses,
  warehouses, pipelines, notebooks — as well as Power BI items.
- **Registration is tenant-scoped, scans are not.** `scan_workspace_ids`
  narrows the scan to specific workspaces through a scan filter. Scoped scanning
  for Fabric is a preview feature; if a scan comes back with assets from outside
  the intended workspace, check the filter in the portal before assuming the
  workspace ID is wrong.
- **Shared account, shared blast radius.** Root Collection Admin on a
  tenant-level account is admin over every collection in it, including
  collections owned by other teams. If that is too broad, have a collection
  admin create a dedicated collection for this platform, pass its name as
  `collection_name`, and grant admins on that collection through the portal
  instead — set `admins = []` and
  `include_deploying_principal_as_admin = false` once the deploying principal
  has Data Source Admin there.
- **Public network access** applies only when creating an account. A
  private-only Purview account needs the managed VNet runtime, which this module
  does not configure.
- Empty workspaces are skipped by the scanner, so a brand-new workspace can
  legitimately produce a scan that discovers nothing.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.6 |
| <a name="requirement_azapi"></a> [azapi](#requirement\_azapi) | >= 2.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | >= 4.0 |
| <a name="requirement_null"></a> [null](#requirement\_null) | >= 3.0 |
| <a name="requirement_time"></a> [time](#requirement\_time) | >= 0.9 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_azapi"></a> [azapi](#provider\_azapi) | >= 2.0 |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | >= 4.0 |
| <a name="provider_null"></a> [null](#provider\_null) | >= 3.0 |
| <a name="provider_time"></a> [time](#provider\_time) | >= 0.9 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [azurerm_purview_account.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/purview_account) | resource |
| [azurerm_role_assignment.admins](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/role_assignment) | resource |
| [null_resource.fabric_scan](https://registry.terraform.io/providers/hashicorp/null/latest/docs/resources/resource) | resource |
| [null_resource.root_collection_admins](https://registry.terraform.io/providers/hashicorp/null/latest/docs/resources/resource) | resource |
| [time_sleep.wait_for_data_plane](https://registry.terraform.io/providers/hashicorp/time/latest/docs/resources/sleep) | resource |
| [azapi_resource.existing](https://registry.terraform.io/providers/Azure/azapi/latest/docs/data-sources/resource) | data source |
| [azurerm_client_config.current](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/client_config) | data source |
| [azurerm_resources.purview](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/resources) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_account_api_version"></a> [account\_api\_version](#input\_account\_api\_version) | API version for the Purview control plane (used by the addRootCollectionAdmin action). | `string` | `"2021-12-01"` | no |
| <a name="input_admin_retry_attempts"></a> [admin\_retry\_attempts](#input\_admin\_retry\_attempts) | Attempts per admin grant. Each grant rewrites the root collection policy under optimistic concurrency, so a retry is needed when calls collide or when a newly created account is still initialising. | `number` | `6` | no |
| <a name="input_admin_retry_delay_seconds"></a> [admin\_retry\_delay\_seconds](#input\_admin\_retry\_delay\_seconds) | Seconds before the first retry of a failed admin grant. Doubles on each subsequent attempt. | `number` | `10` | no |
| <a name="input_admin_role_definition_name"></a> [admin\_role\_definition\_name](#input\_admin\_role\_definition\_name) | Built-in Azure role granted to the admins on the account resource when enable\_rbac\_assignments is true. | `string` | `"Contributor"` | no |
| <a name="input_admin_settle_seconds"></a> [admin\_settle\_seconds](#input\_admin\_settle\_seconds) | Seconds to wait between consecutive admin grants, so each call reads the policy the previous write left behind. | `number` | `5` | no |
| <a name="input_admins"></a> [admins](#input\_admins) | Entra object IDs granted Root Collection Admin on the Purview account — the data-plane admin role covering every collection, data source and scan. | `list(string)` | `[]` | no |
| <a name="input_collection_name"></a> [collection\_name](#input\_collection\_name) | Collection the data source and scan are registered under. Defaults to the root collection, which carries the same reference name as the account. | `string` | `null` | no |
| <a name="input_create_account"></a> [create\_account](#input\_create\_account) | Whether to create the Purview account. A Microsoft Entra tenant may hold only one account, so this defaults to false and the module attaches to the existing account instead. Creating a second returns 409 / error 35001. | `bool` | `false` | no |
| <a name="input_data_plane_propagation_delay"></a> [data\_plane\_propagation\_delay](#input\_data\_plane\_propagation\_delay) | How long to wait after account creation before calling the data plane. The catalog is not immediately reachable once ARM reports success. | `string` | `"60s"` | no |
| <a name="input_enable_fabric_scan"></a> [enable\_fabric\_scan](#input\_enable\_fabric\_scan) | Whether to register the Fabric tenant as a data source and configure a scan. | `bool` | `true` | no |
| <a name="input_enable_rbac_assignments"></a> [enable\_rbac\_assignments](#input\_enable\_rbac\_assignments) | Whether to also create ARM role assignments on the account resource for the admins. Disable if the service principal lacks Microsoft.Authorization/roleAssignments/write. | `bool` | `false` | no |
| <a name="input_env"></a> [env](#input\_env) | Environment name (dev, test, prod). | `string` | `"dev"` | no |
| <a name="input_fabric_datasource_name"></a> [fabric\_datasource\_name](#input\_fabric\_datasource\_name) | Optional data source name override. Must be 3-63 characters, alphanumeric and single hyphens only. | `string` | `null` | no |
| <a name="input_fabric_scan_name"></a> [fabric\_scan\_name](#input\_fabric\_scan\_name) | Optional scan name override. Must be 3-63 characters, alphanumeric and single hyphens only. | `string` | `null` | no |
| <a name="input_fabric_tenant_id"></a> [fabric\_tenant\_id](#input\_fabric\_tenant\_id) | Entra tenant ID of the Fabric tenant to scan. Defaults to the tenant of the deploying service principal (same-tenant scenario). | `string` | `null` | no |
| <a name="input_include_deploying_principal_as_admin"></a> [include\_deploying\_principal\_as\_admin](#input\_include\_deploying\_principal\_as\_admin) | Whether to add the deploying service principal to the Root Collection Admins. Required on an account this module did not create — without it the principal cannot call the scanning data plane. Harmless when creating, since the creator gets the role automatically. | `bool` | `true` | no |
| <a name="input_include_personal_workspaces"></a> [include\_personal\_workspaces](#input\_include\_personal\_workspaces) | Whether personal (My workspace) workspaces are included in the scan. | `bool` | `false` | no |
| <a name="input_instance_number"></a> [instance\_number](#input\_instance\_number) | Zero-padded instance number. | `string` | `"01"` | no |
| <a name="input_location"></a> [location](#input\_location) | Azure region for the Purview account. | `string` | `"canadacentral"` | no |
| <a name="input_managed_event_hub_enabled"></a> [managed\_event\_hub\_enabled](#input\_managed\_event\_hub\_enabled) | Whether Purview provisions its managed Event Hub namespace (used by the Atlas Kafka endpoints). | `bool` | `false` | no |
| <a name="input_managed_resource_group_name"></a> [managed\_resource\_group\_name](#input\_managed\_resource\_group\_name) | Name of the resource group Purview creates for its managed resources. Must not already exist. Defaults to <account name>-managed. | `string` | `null` | no |
| <a name="input_prefix"></a> [prefix](#input\_prefix) | Resource name prefix. | `string` | n/a | yes |
| <a name="input_project"></a> [project](#input\_project) | Project name. | `string` | `"mdp"` | no |
| <a name="input_public_network_enabled"></a> [public\_network\_enabled](#input\_public\_network\_enabled) | Whether the Purview account is reachable over the public network. Scanning Fabric with the Azure integration runtime requires public access; set to false only when using a managed VNet runtime. | `bool` | `true` | no |
| <a name="input_purview_account_name"></a> [purview\_account\_name](#input\_purview\_account\_name) | Name of the Purview account. When create\_account is false this identifies the existing account — leave null to discover the single account in the subscription. When create\_account is true it overrides the generated name. | `string` | `null` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group holding the Purview account. Required when create\_account is true; otherwise optional, and used only to narrow the search for the existing account. | `string` | `null` | no |
| <a name="input_run_scan_on_apply"></a> [run\_scan\_on\_apply](#input\_run\_scan\_on\_apply) | Whether to kick off a scan run immediately after the scan is configured, rather than waiting for the first scheduled run. | `bool` | `false` | no |
| <a name="input_scan_api_version"></a> [scan\_api\_version](#input\_scan\_api\_version) | API version for the Purview scanning data plane. | `string` | `"2023-09-01"` | no |
| <a name="input_scan_level"></a> [scan\_level](#input\_scan\_level) | Scan level used by the recurring trigger. Accepted values: Full, Incremental. | `string` | `"Incremental"` | no |
| <a name="input_scan_recurrence"></a> [scan\_recurrence](#input\_scan\_recurrence) | Recurrence for the scan trigger. start\_time must be an ISO-8601 UTC timestamp; week\_days applies when frequency is Week. | <pre>object({<br>    frequency  = optional(string, "Week")<br>    interval   = optional(number, 1)<br>    start_time = optional(string, "2026-01-05T06:00:00Z")<br>    timezone   = optional(string, "UTC")<br>    hours      = optional(list(number), [6])<br>    minutes    = optional(list(number), [0])<br>    week_days  = optional(list(string), ["Sunday"])<br>  })</pre> | `{}` | no |
| <a name="input_scan_workspace_ids"></a> [scan\_workspace\_ids](#input\_scan\_workspace\_ids) | Fabric workspace IDs to scope the scan to. Leave empty to scan the whole tenant. | `list(string)` | `[]` | no |
| <a name="input_suffix"></a> [suffix](#input\_suffix) | Resource type abbreviation used in the account name. | `string` | `"pv"` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags to apply to the Purview account. | `map(string)` | <pre>{<br>  "application_environment": "dev",<br>  "client_code": "",<br>  "deployment_automation": "Terraform",<br>  "deployment_automation_version": "v0.1",<br>  "expense_authority": "",<br>  "information_security_classification": "protected_e",<br>  "ministry_name_prefix": "citz",<br>  "program_area": "permitting",<br>  "project_number": "",<br>  "responsibility_centre": "",<br>  "service_line": ""<br>}</pre> | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_fabric_datasource_name"></a> [fabric\_datasource\_name](#output\_fabric\_datasource\_name) | Name of the registered Fabric data source. |
| <a name="output_fabric_scan_name"></a> [fabric\_scan\_name](#output\_fabric\_scan\_name) | Name of the Fabric scan. |
| <a name="output_fabric_scan_workspace_uris"></a> [fabric\_scan\_workspace\_uris](#output\_fabric\_scan\_workspace\_uris) | Workspace URI prefixes the scan is scoped to. Empty means the whole tenant is scanned. |
| <a name="output_purview_catalog_endpoint"></a> [purview\_catalog\_endpoint](#output\_purview\_catalog\_endpoint) | Catalog (Atlas) endpoint of the Purview account. |
| <a name="output_purview_collection_name"></a> [purview\_collection\_name](#output\_purview\_collection\_name) | Reference name of the root collection the data source is registered under. |
| <a name="output_purview_created_here"></a> [purview\_created\_here](#output\_purview\_created\_here) | Whether this configuration owns the account lifecycle, or is attached to an account managed elsewhere. |
| <a name="output_purview_id"></a> [purview\_id](#output\_purview\_id) | Resource ID of the Purview account — the one created here, or the existing tenant account this module attached to. |
| <a name="output_purview_identity_principal_id"></a> [purview\_identity\_principal\_id](#output\_purview\_identity\_principal\_id) | Object ID of the Purview system-assigned managed identity. Add this to the Entra security group allowed to use the Fabric read-only admin APIs. |
| <a name="output_purview_name"></a> [purview\_name](#output\_purview\_name) | Name of the Purview account. |
| <a name="output_purview_resource_group_name"></a> [purview\_resource\_group\_name](#output\_purview\_resource\_group\_name) | Resource group holding the Purview account. |
| <a name="output_purview_scan_endpoint"></a> [purview\_scan\_endpoint](#output\_purview\_scan\_endpoint) | Scanning data-plane endpoint of the Purview account. |
<!-- END_TF_DOCS -->
