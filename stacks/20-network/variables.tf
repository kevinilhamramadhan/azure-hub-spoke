variable "tags" {
  description = "Required tags on every resource: project, owner, env. Set from stacks/common.tfvars."
  type        = map(string)

  validation {
    condition     = alltrue([for k in ["project", "owner", "env"] : contains(keys(var.tags), k)])
    error_message = "tags must include project, owner, and env."
  }
}

variable "hub_vnet_key" {
  description = "Key of the hub VNet in var.vnets. All other VNets are spokes peered to the hub."
  type        = string
  default     = "hub"
}

variable "vnets" {
  description = "Hub-spoke VNets. Short keys (hub/web/api) are referenced by other variables."
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    address_space       = list(string)
    subnets = map(object({
      address_prefixes                  = list(string)
      default_outbound_access_enabled   = optional(bool, false)
      private_endpoint_network_policies = optional(string, "Disabled")
      service_endpoints                 = optional(list(string), [])
      service_endpoint_policy_keys      = optional(list(string), [])
    }))
    private_dns_link_name = string
  }))
}

variable "application_security_groups" {
  description = "ASGs for role-based NSG rules, short key => ASG location."
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
  }))
}

variable "network_security_groups" {
  description = <<-EOT
    NSGs per subnet. In rules, source_asgs/destination_asgs hold keys from var.application_security_groups
    (not IDs), so rules can be written in tfvars.
  EOT
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    subnets             = list(object({ vnet = string, subnet = string }))
    rules = map(object({
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      description                = optional(string)
      source_port_range          = optional(string, "*")
      destination_port_range     = optional(string)
      destination_port_ranges    = optional(list(string))
      source_address_prefix      = optional(string)
      destination_address_prefix = optional(string)
      source_asgs                = optional(list(string))
      destination_asgs           = optional(list(string))
    }))
  }))
}

variable "route_tables" {
  description = "Route tables (UDRs) that force spoke-to-spoke traffic through the NVA in the hub."
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    subnets             = list(object({ vnet = string, subnet = string }))
    routes = map(object({
      address_prefix         = string
      next_hop_type          = optional(string, "VirtualAppliance")
      next_hop_in_ip_address = optional(string)
    }))
  }))
}

variable "service_endpoint_policies" {
  description = "Service endpoint policies: subnets may reach only specific storage accounts over the service endpoint."
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    definition_name     = string
    storage_accounts    = list(object({ name = string, resource_group_name = string }))
  }))
  default = {}
}

variable "private_link_dns" {
  description = "privatelink private DNS zone for the blob private endpoint, plus the VNets that resolve it."
  type = object({
    zone_name           = string
    resource_group_name = string
    links               = map(object({ vnet = string, name = string }))
  })
}

variable "internal_dns_zone" {
  description = "Internal private DNS zone from the 10-dns stack. Every VNet is linked with auto-registration."
  type = object({
    name                = string
    resource_group_name = string
  })
}

variable "nat_gateways" {
  description = <<-EOT
    NAT Gateway per region for outbound internet with a fixed IP. Set enabled = false to save cost:
    the resource is removed and recreated when package installs are needed.
  EOT
  type = map(object({
    enabled             = bool
    name                = string
    public_ip_name      = string
    resource_group_name = string
    location            = string
    subnets             = list(object({ vnet = string, subnet = string }))
  }))
  default = {}
}

variable "bastion" {
  description = "Azure Bastion Basic in the hub. Set enabled = false to save cost."
  type = object({
    enabled             = bool
    name                = string
    public_ip_name      = string
    resource_group_name = string
    location            = string
  })
}

variable "subscription_id" {
  description = "Azure subscription ID used to build import IDs. Set it through the TF_VAR_subscription_id environment variable; never write it in a committed file."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", var.subscription_id))
    error_message = "subscription_id must be a GUID."
  }
}
