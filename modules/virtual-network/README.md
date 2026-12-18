# Module `virtual-network`

Virtual network with subnets, service endpoints, and per-subnet NSG/route table associations.

## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.9.0, < 2.0.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 5.15 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | 5.15.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_subnet.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/subnet) | resource |
| [azurerm_subnet_network_security_group_association.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/subnet_network_security_group_association) | resource |
| [azurerm_subnet_route_table_association.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/subnet_route_table_association) | resource |
| [azurerm_virtual_network.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_address_space"></a> [address\_space](#input\_address\_space) | VNet address space CIDRs. | `list(string)` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | Azure region of the VNet. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Virtual network name. | `string` | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group where the VNet is created. | `string` | n/a | yes |
| <a name="input_subnet_network_security_group_ids"></a> [subnet\_network\_security\_group\_ids](#input\_subnet\_network\_security\_group\_ids) | Map of subnet name => NSG ID associated with that subnet. | `map(string)` | `{}` | no |
| <a name="input_subnet_route_table_ids"></a> [subnet\_route\_table\_ids](#input\_subnet\_route\_table\_ids) | Map of subnet name => route table ID associated with that subnet. | `map(string)` | `{}` | no |
| <a name="input_subnets"></a> [subnets](#input\_subnets) | Subnets in the VNet, key = subnet name. | <pre>map(object({<br/>    address_prefixes                  = list(string)<br/>    default_outbound_access_enabled   = optional(bool, false)<br/>    private_endpoint_network_policies = optional(string, "Disabled")<br/>    service_endpoints                 = optional(list(string), [])<br/>    service_endpoint_policy_ids       = optional(list(string))<br/>  }))</pre> | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags applied to the VNet. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | Virtual network ID. |
| <a name="output_name"></a> [name](#output\_name) | Virtual network name. |
| <a name="output_subnet_ids"></a> [subnet\_ids](#output\_subnet\_ids) | Map of subnet name => subnet ID. |
