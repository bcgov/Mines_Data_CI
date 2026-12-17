# ─────────────────────────────────────────────────────────────────────────────
# MCCT (Dataverse) connection used by pl_ingest_mcct.
#
# Each Fabric environment reads the matching MCCT environment. The connection
# authenticates as the deployment service principal, which MCCT has added as
# an application user in each environment.
#
# fabric.yml reads the output below from terraform-<env>.tfstate and swaps it
# into pl_ingest_mcct through fabric/parameter.yml.tpl.
# ─────────────────────────────────────────────────────────────────────────────

locals {
  mcct_dataverse_urls = {
    dev  = "https://mcm-mccfct-dev.crm3.dynamics.com"
    test = "https://mcm-mccfct-test.crm3.dynamics.com"
    prod = "https://mcm-mccfct-prod.crm3.dynamics.com"
  }
}

module "dataverse_mcct_connection" {
  source = "../modules/azure/fabric_connection"

  display_name      = "dataverse-mcct-${var.ENVIRONMENT}"
  connection_type   = "Dataverse"
  connectivity_type = "ShareableCloud"
  server            = local.mcct_dataverse_urls[var.ENVIRONMENT]

  owner_principal_ids = var.WORKSPACE_OWNERS
}

output "mcct_dataverse_connection_id" {
  description = "Fabric connection GUID for MCCT Dataverse in this environment (pl_ingest_mcct source)."
  value       = module.dataverse_mcct_connection.connection_id
}
