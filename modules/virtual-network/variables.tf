variable "name" {
  description = "Virtual network name."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group where the VNet is created."
  type        = string
}

variable "location" {
  description = "Azure region of the VNet."
  type        = string
}

variable "address_space" {
  description = "VNet address space CIDRs."
  type        = list(string)

  validation {
    condition     = alltrue([for c in var.address_space : can(cidrhost(c, 0))])
    error_message = "Every address_space entry must be a valid CIDR."
  }
}

variable "subnets" {
  description = "Subnets in the VNet, key = subnet name."
  type = map(object({
    address_prefixes                  = list(string)
    default_outbound_access_enabled   = optional(bool, false)
    private_endpoint_network_policies = optional(string, "Disabled")
    service_endpoints                 = optional(list(string), [])
    service_endpoint_policy_ids       = optional(list(string))
  }))

  validation {
    condition     = alltrue(flatten([for s in values(var.subnets) : [for p in s.address_prefixes : can(cidrhost(p, 0))]]))
    error_message = "Every subnet address_prefixes entry must be a valid CIDR."
  }
}

variable "subnet_network_security_group_ids" {
  description = "Map of subnet name => NSG ID associated with that subnet."
  type        = map(string)
  default     = {}
}

variable "subnet_route_table_ids" {
  description = "Map of subnet name => route table ID associated with that subnet."
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Tags applied to the VNet."
  type        = map(string)
  default     = {}
}
