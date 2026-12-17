# MCCT (Dataverse) ingest. Rows in app.pipeline_control with
# pipeline_name = 'pl_ingest_mcct' (src/data/load_control.sql), FULL loads.
module "pipeline_raw_to_bronze_mcct" {
  source = "../modules/azure/fabric_data_pipeline"

  providers = {
    fabric.auth = fabric.auth
  }

  environment                 = var.ENVIRONMENT
  workspace_id                = module.fabric_workspace_01.workspace_id
  folder_id                   = local.fabric_item_folder_ids["pipelines"]
  display_name                = "pl_ingest_mcct"
  description                 = "Control table driven pipeline: MCCT Dataverse (FetchXML) → Lakehouse raw files (parquet) with full logging"
  pipeline_name_param_default = "pl_ingest_mcct"

  source_type          = "Dataverse"
  source_connection_id = module.dataverse_mcct_connection.connection_id

  warehouse_connection_id = local.warehouse_connection_id
  sink_warehouse_name     = module.fabric_warehouse_01.warehouse.display_name

  lakehouse_name  = module.fabric_lakehouse_01.lakehouse_name
  lakehouse_id    = module.fabric_lakehouse_01.lakehouse_id
  parallel_copies = 10
}
