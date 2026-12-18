# Module `load-balancer`

Standard Azure Load Balancer (public or internal) with one frontend, one backend pool, one health probe, and load balancing rules.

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
| [azurerm_lb.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/lb) | resource |
| [azurerm_lb_backend_address_pool.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/lb_backend_address_pool) | resource |
| [azurerm_lb_probe.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/lb_probe) | resource |
| [azurerm_lb_rule.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/lb_rule) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_backend_pool_name"></a> [backend\_pool\_name](#input\_backend\_pool\_name) | Backend address pool name. | `string` | n/a | yes |
| <a name="input_frontend"></a> [frontend](#input\_frontend) | Frontend IP. Public LB: set public\_ip\_address\_id. Internal LB: set subnet\_id<br/>(and private\_ip\_address for a static IP). | <pre>object({<br/>    name                 = string<br/>    public_ip_address_id = optional(string)<br/>    subnet_id            = optional(string)<br/>    private_ip_address   = optional(string)<br/>    zones                = optional(list(string))<br/>  })</pre> | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | Azure region of the load balancer. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Load balancer name. | `string` | n/a | yes |
| <a name="input_probe"></a> [probe](#input\_probe) | Health probe. | <pre>object({<br/>    name                = string<br/>    protocol            = string<br/>    port                = number<br/>    request_path        = optional(string)<br/>    interval_in_seconds = optional(number, 5)<br/>    probe_threshold     = optional(number, 1)<br/>    number_of_probes    = optional(number, 1)<br/>  })</pre> | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group for the load balancer. | `string` | n/a | yes |
| <a name="input_rules"></a> [rules](#input\_rules) | Load balancing rules, key = rule name. All rules use the frontend, pool, and probe above. | <pre>map(object({<br/>    protocol                = optional(string, "Tcp")<br/>    frontend_port           = number<br/>    backend_port            = number<br/>    disable_outbound_snat   = optional(bool, true)<br/>    idle_timeout_in_minutes = optional(number, 4)<br/>    floating_ip_enabled     = optional(bool, false)<br/>    tcp_reset_enabled       = optional(bool, false)<br/>  }))</pre> | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags for the load balancer. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_backend_address_pool_id"></a> [backend\_address\_pool\_id](#output\_backend\_address\_pool\_id) | Backend address pool ID. |
| <a name="output_frontend_private_ip_address"></a> [frontend\_private\_ip\_address](#output\_frontend\_private\_ip\_address) | Frontend private IP address (internal LB). Empty for a public LB. |
| <a name="output_id"></a> [id](#output\_id) | Load balancer ID. |
