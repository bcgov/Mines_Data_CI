<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_fabric"></a> [fabric](#requirement\_fabric) | 1.10.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_fabric.auth"></a> [fabric.auth](#provider\_fabric.auth) | 1.10.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [fabric_gateway.this](https://registry.terraform.io/providers/microsoft/fabric/1.10.0/docs/resources/gateway) | resource |
| [fabric_gateway_role_assignment.this](https://registry.terraform.io/providers/microsoft/fabric/1.10.0/docs/resources/gateway_role_assignment) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_capacity_id"></a> [capacity\_id](#input\_capacity\_id) | ID of the Fabric Capacity to assign to the Virtual Network Gateway. Required for VirtualNetwork type. | `string` | n/a | yes |
| <a name="input_env"></a> [env](#input\_env) | Environment name appended as a suffix to the gateway name (e.g. dev, test, prod). Empty string omits the suffix. | `string` | `""` | no |
| <a name="input_gateway_name"></a> [gateway\_name](#input\_gateway\_name) | Optional gateway name to override the default naming convention. | `string` | `null` | no |
| <a name="input_inactivity_minutes_before_sleep"></a> [inactivity\_minutes\_before\_sleep](#input\_inactivity\_minutes\_before\_sleep) | Number of minutes of inactivity before the gateway goes to sleep. Must be between 30 and 1440. | `number` | `30` | no |
| <a name="input_instance_number"></a> [instance\_number](#input\_instance\_number) | Instance number for the gateway. | `number` | `1` | no |
| <a name="input_number_of_member_gateways"></a> [number\_of\_member\_gateways](#input\_number\_of\_member\_gateways) | Number of member gateways. Must be between 1 and 7. | `number` | `1` | no |
| <a name="input_prefix"></a> [prefix](#input\_prefix) | Prefix for the gateway name. | `string` | n/a | yes |
| <a name="input_project"></a> [project](#input\_project) | Project name for the gateway. | `string` | n/a | yes |
| <a name="input_role_assignments"></a> [role\_assignments](#input\_role\_assignments) | List of principals to grant access on the gateway. Each entry: { principal\_id, principal\_type, role }. principal\_type: User, Group, ServicePrincipal. role: Admin, ConnectionCreator, ConnectionCreatorWithResharing. | <pre>list(object({<br>    principal_id   = string<br>    principal_type = string<br>    role           = string<br>  }))</pre> | `[]` | no |
| <a name="input_timeouts"></a> [timeouts](#input\_timeouts) | Timeout settings for the Fabric Virtual Network Gateway resource. | <pre>object({<br>    create = optional(string, "30m")<br>    read   = optional(string, "5m")<br>    update = optional(string, "30m")<br>    delete = optional(string, "30m")<br>  })</pre> | `{}` | no |
| <a name="input_virtual_network_azure_resource"></a> [virtual\_network\_azure\_resource](#input\_virtual\_network\_azure\_resource) | Azure Virtual Network resource details for the gateway. All fields are required. | <pre>object({<br>    resource_group_name  = string<br>    virtual_network_name = string<br>    subnet_name          = string<br>    subscription_id      = string<br>  })</pre> | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_gateway_capacity_id"></a> [gateway\_capacity\_id](#output\_gateway\_capacity\_id) | Capacity ID assigned to the gateway |
| <a name="output_gateway_id"></a> [gateway\_id](#output\_gateway\_id) | Fabric gateway resource ID |
| <a name="output_gateway_name"></a> [gateway\_name](#output\_gateway\_name) | Display name of the gateway |
<!-- END_TF_DOCS -->
