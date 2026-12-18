# Module `storage-account`

StorageV2 account with a security baseline: shared key access disabled, no anonymous access, TLS 1.2, firewall default Deny, and soft delete.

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
| [azurerm_storage_account.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/storage_account) | resource |
| [azurerm_storage_container.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/storage_container) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_allowed_subnet_ids"></a> [allowed\_subnet\_ids](#input\_allowed\_subnet\_ids) | Subnets allowed by the storage firewall (requires the Microsoft.Storage service endpoint on the subnet). | `list(string)` | `[]` | no |
| <a name="input_blob_soft_delete_retention_days"></a> [blob\_soft\_delete\_retention\_days](#input\_blob\_soft\_delete\_retention\_days) | Soft delete retention for blobs and containers (days). | `number` | `7` | no |
| <a name="input_containers"></a> [containers](#input\_containers) | Blob containers to create (all private). | `set(string)` | `[]` | no |
| <a name="input_location"></a> [location](#input\_location) | Azure region of the storage account. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Storage account name (3-24 lowercase letters/digits, globally unique). | `string` | n/a | yes |
| <a name="input_public_network_access_enabled"></a> [public\_network\_access\_enabled](#input\_public\_network\_access\_enabled) | false = public endpoint fully disabled (access only through a private endpoint). | `bool` | `false` | no |
| <a name="input_replication_type"></a> [replication\_type](#input\_replication\_type) | Replication type (LRS, ZRS, GRS, ...). | `string` | `"LRS"` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group for the storage account. | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags for the storage account. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | Storage account ID. |
| <a name="output_name"></a> [name](#output\_name) | Storage account name. |
| <a name="output_primary_blob_endpoint"></a> [primary\_blob\_endpoint](#output\_primary\_blob\_endpoint) | Blob endpoint (https://<name>.blob.core.windows.net/). |
