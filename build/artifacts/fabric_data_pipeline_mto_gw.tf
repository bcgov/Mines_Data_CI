# MTO through the VNet data gateway: a copy of pl_ingest_mto used to test the
# gateway connection. It reads the MTO TEST database (see
# fabric_mto_datasource.tf), not MTOPROD.
#
# Rows in app.pipeline_control with pipeline_name = 'pl_ingest_mto_gw'
# (src/data/load_control.sql) land in Files/raw/parquet_gw_test, outside the
# folder nb_bronze_load reads. No schedule: run it by hand.
module "pipeline_raw_to_bronze_mto_gw" {
  source = "../modules/azure/fabric_data_pipeline"

  providers = {
    fabric.auth = fabric.auth
  }

  environment                 = var.ENVIRONMENT
  workspace_id                = module.fabric_workspace_01.workspace_id
  folder_id                   = local.fabric_item_folder_ids["pipelines"]
  display_name                = "pl_ingest_mto_gw"
  description                 = "Gateway test copy of pl_ingest_mto: MTO TEST (Oracle, VNet data gateway) → Lakehouse raw files (parquet) with full logging"
  pipeline_name_param_default = "pl_ingest_mto_gw"

  source_type          = "Oracle"
  source_connection_id = module.postgres_mto_test_connection.connection_id

  warehouse_connection_id = var.WAREHOUSE_CONNECTION_ID
  sink_warehouse_name     = module.fabric_warehouse_01.warehouse.display_name

  lakehouse_name  = module.fabric_lakehouse_01.lakehouse_name
  lakehouse_id    = module.fabric_lakehouse_01.lakehouse_id
  parallel_copies = 10

  # Two hops: the gateway copies MTO to workspace staging, then a second hop
  # writes the parquet to the Lakehouse. Workspace staging times out at 60 minutes.
  enable_staging = true
}
