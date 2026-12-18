# Module `linux-virtual-machine`

Linux VM (Ubuntu 24.04, Trusted Launch, SSH key authentication only) with its NIC, ASG associations, and load balancer backend pool membership.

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
| [azurerm_linux_virtual_machine.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/linux_virtual_machine) | resource |
| [azurerm_network_interface.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/network_interface) | resource |
| [azurerm_network_interface_application_security_group_association.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/network_interface_application_security_group_association) | resource |
| [azurerm_network_interface_backend_address_pool_association.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/network_interface_backend_address_pool_association) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_accelerated_networking_enabled"></a> [accelerated\_networking\_enabled](#input\_accelerated\_networking\_enabled) | Enable accelerated networking on the NIC. | `bool` | `true` | no |
| <a name="input_admin_ssh_public_key"></a> [admin\_ssh\_public\_key](#input\_admin\_ssh\_public\_key) | SSH public key for the admin user. Password login is disabled. | `string` | n/a | yes |
| <a name="input_admin_username"></a> [admin\_username](#input\_admin\_username) | Linux admin username. | `string` | `"azureuser"` | no |
| <a name="input_application_security_group_ids"></a> [application\_security\_group\_ids](#input\_application\_security\_group\_ids) | Map of label => application security group ID attached to the NIC. | `map(string)` | `{}` | no |
| <a name="input_ip_forwarding_enabled"></a> [ip\_forwarding\_enabled](#input\_ip\_forwarding\_enabled) | Enable IP forwarding on the NIC (required for an NVA/router). | `bool` | `false` | no |
| <a name="input_load_balancer_backend_pool_ids"></a> [load\_balancer\_backend\_pool\_ids](#input\_load\_balancer\_backend\_pool\_ids) | Map of label => load balancer backend pool ID that contains this NIC. | `map(string)` | `{}` | no |
| <a name="input_location"></a> [location](#input\_location) | Azure region of the VM. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | VM name (also used as the hostname). | `string` | n/a | yes |
| <a name="input_nic_name"></a> [nic\_name](#input\_nic\_name) | NIC name. Defaults to <name>-nic. Set explicitly for existing NICs (portal-generated names). | `string` | `null` | no |
| <a name="input_os_disk_size_gb"></a> [os\_disk\_size\_gb](#input\_os\_disk\_size\_gb) | OS disk size (GB). | `number` | `30` | no |
| <a name="input_os_disk_storage_account_type"></a> [os\_disk\_storage\_account\_type](#input\_os\_disk\_storage\_account\_type) | OS disk type. | `string` | `"StandardSSD_LRS"` | no |
| <a name="input_private_ip_address"></a> [private\_ip\_address](#input\_private\_ip\_address) | Static private IP address. null = dynamic allocation. | `string` | `null` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group for the VM and NIC. | `string` | n/a | yes |
| <a name="input_size"></a> [size](#input\_size) | VM size. | `string` | `"Standard_B2ats_v2"` | no |
| <a name="input_source_image_reference"></a> [source\_image\_reference](#input\_source\_image\_reference) | Marketplace image for the VM. | <pre>object({<br/>    publisher = string<br/>    offer     = string<br/>    sku       = string<br/>    version   = string<br/>  })</pre> | <pre>{<br/>  "offer": "ubuntu-24_04-lts",<br/>  "publisher": "canonical",<br/>  "sku": "server",<br/>  "version": "latest"<br/>}</pre> | no |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | Subnet ID for the NIC. | `string` | n/a | yes |
| <a name="input_system_assigned_identity_enabled"></a> [system\_assigned\_identity\_enabled](#input\_system\_assigned\_identity\_enabled) | Enable the system-assigned managed identity. | `bool` | `false` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags for the NIC and VM. | `map(string)` | `{}` | no |
| <a name="input_zone"></a> [zone](#input\_zone) | VM availability zone. null = no zone (regional). | `string` | `null` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | VM ID. |
| <a name="output_name"></a> [name](#output\_name) | VM name. |
| <a name="output_network_interface_id"></a> [network\_interface\_id](#output\_network\_interface\_id) | VM NIC ID. |
| <a name="output_principal_id"></a> [principal\_id](#output\_principal\_id) | Object ID of the system-assigned managed identity (null when disabled). |
| <a name="output_private_ip_address"></a> [private\_ip\_address](#output\_private\_ip\_address) | VM private IP address. |
