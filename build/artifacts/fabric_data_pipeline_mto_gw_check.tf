# pl_test_mto_gw_connection: checks that the VNet data gateway can log in to the
# MTO TEST database (connection in fabric_mto_datasource.tf). One Lookup, no
# tables read and nothing written. Succeeded = connected. Run it by hand.
resource "fabric_data_pipeline" "mto_gw_check" {
  provider     = fabric.auth
  workspace_id = module.fabric_workspace_01.workspace_id
  folder_id    = local.fabric_item_folder_ids["pipelines"]
  display_name = "pl_test_mto_gw_connection"
  description  = "Connection test only: logs in to MTO TEST (Oracle) through the VNet data gateway. Reads no tables, writes nothing."
  format       = "Default"

  definition_update_enabled = true

  definition = {
    "pipeline-content.json" = {
      source = "${path.module}/pl_test_mto_gw_connection.json.tpl"
      tokens = {
        connection_id = module.postgres_mto_test_connection.connection_id
      }
    }
  }
}
