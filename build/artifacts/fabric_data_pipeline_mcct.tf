# ─────────────────────────────────────────────────────────────────────────────
# pl_ingest_mcct — MCCT (Dataverse) → raw parquet, driven by app.pipeline_control.
#
# Terraform owns the pipelines: fabric/deploy.py leaves DataPipeline out of
# scope, so a definition under fabric/items/ alone is never published.
#
# The Dataverse connection comes from dataverse_mcct_connection.tf. The
# fabric_data_pipeline module only builds PostgreSQL and Oracle copies, so this
# pipeline has its own template.
# ─────────────────────────────────────────────────────────────────────────────

resource "fabric_data_pipeline" "ingest_mcct" {
  provider     = fabric.auth
  workspace_id = module.fabric_workspace_01.workspace_id
  folder_id    = local.fabric_item_folder_ids["pipelines"]
  display_name = "pl_ingest_mcct"
  description  = "MCCT (Dataverse) to raw parquet. Full loads listed in app.pipeline_control."
  format       = "Default"

  definition_update_enabled = true

  definition = {
    "pipeline-content.json" = {
      source = "${path.module}/pl_ingest_mcct.json.tpl"
      tokens = {
        environment             = var.ENVIRONMENT
        workspace_id            = module.fabric_workspace_01.workspace_id
        lakehouse_id            = module.fabric_lakehouse_01.lakehouse_id
        lakehouse_name          = module.fabric_lakehouse_01.lakehouse_name
        warehouse_name          = module.fabric_warehouse_01.warehouse.display_name
        warehouse_connection_id = var.WAREHOUSE_CONNECTION_ID
        mcct_connection_id      = module.dataverse_mcct_connection.connection_id
      }
    }
  }

  lifecycle {
    # The lookup returns "" when the connection is missing or not visible to the
    # service principal. Stop here rather than publish an empty connection.
    precondition {
      condition     = module.dataverse_mcct_connection.connection_id != ""
      error_message = "Dataverse connection dataverse-mcct-${var.ENVIRONMENT} was not found, so pl_ingest_mcct cannot be published."
    }
  }
}

output "pipeline_ingest_mcct_id" {
  description = "pl_ingest_mcct item ID."
  value       = fabric_data_pipeline.ingest_mcct.id
}
