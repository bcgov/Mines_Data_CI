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

# Same MTO TEST login through the gateway Terraform manages (mcm-mdp-fabricgw1-<env>),
# to tell a problem with the older gateway above from a problem on the shared
# network path. skip_test_connection: a failed login must not fail the apply.
module "mto_test_gw01_connection" {
  source               = "../modules/azure/fabric_connection"
  display_name         = "mto-oracle-test-gw01-${var.ENVIRONMENT}"
  connection_type      = "Oracle"
  connectivity_type    = "VirtualNetworkGateway"
  gateway_id           = module.fabric_data_gateway_01.gateway_id
  server               = "nrcdb02.bcgov:1521/mtotest.nrs.bcgov"
  database             = "MTO"
  username             = var.mto_test_user
  password             = var.mto_test_password
  skip_test_connection = true
  owner_principal_ids  = ["b0bf68e8-4e08-433c-8903-19b2fec4cc20"]
}
