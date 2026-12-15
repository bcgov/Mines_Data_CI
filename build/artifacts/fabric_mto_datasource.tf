module "postgres_mto_test_connection" {
  source              = "../modules/azure/fabric_connection"
  display_name        = "postgres-mto-gw-test"
  connection_type     = "Oracle"
  connectivity_type   = "VirtualNetworkGateway"
  gateway_id          = "f15b9af0-2bda-4add-85a1-066d89935a82"
  server              = "nrcdb02.bcgov:1521/mtotest.nrs.bcgov"
  database            = "MTO"
  username            = var.mto_test_user
  password            = var.mto_test_password
  owner_principal_ids = ["b0bf68e8-4e08-433c-8903-19b2fec4cc20"]
}

output "postgres_mto_test_connection_id" {
  description = "Pass this into pipeline modules as source_connection_id for MDS Core Test."
  value       = module.postgres_mto_test_connection.connection_id
}
