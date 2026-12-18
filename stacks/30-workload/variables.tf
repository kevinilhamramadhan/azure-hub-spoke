variable "tags" {
  description = "Required tags on every resource: project, owner, env. Set from stacks/common.tfvars."
  type        = map(string)

  validation {
    condition     = alltrue([for k in ["project", "owner", "env"] : contains(keys(var.tags), k)])
    error_message = "tags must include project, owner, and env."
  }
}

variable "subnets" {
  description = "Subnets from the 20-network stack used here, short key => subnet location."
  type = map(object({
    name                 = string
    virtual_network_name = string
    resource_group_name  = string
  }))
}

variable "application_security_groups" {
  description = "ASGs from the 20-network stack, short key => ASG location."
  type = map(object({
    name                = string
    resource_group_name = string
  }))
}

variable "private_dns_zones" {
  description = "Private DNS zone from the 20-network stack for the private endpoint DNS zone group."
  type = map(object({
    name                = string
    resource_group_name = string
  }))
}

variable "public_dns_zone" {
  description = "Public application zone from the 10-dns stack, holding the apex alias record to the public LB IP."
  type = object({
    name                = string
    resource_group_name = string
    apex_ttl            = optional(number, 300)
    apex_lb             = string
  })
}

variable "ssh_public_key" {
  description = "Azure SSH public key resource used by every VM (a public key is not a secret)."
  type = object({
    name                = string
    resource_group_name = string
    location            = string
    public_key          = string
  })
}

variable "virtual_machines" {
  description = "Linux VMs, key = VM name. subnet/asgs/load_balancer hold keys from other variables."
  type = map(object({
    resource_group_name              = string
    location                         = string
    zone                             = optional(string)
    size                             = optional(string, "Standard_B2ats_v2")
    subnet                           = string
    nic_name                         = string
    private_ip_address               = optional(string)
    ip_forwarding_enabled            = optional(bool, false)
    os_disk_storage_account_type     = optional(string, "StandardSSD_LRS")
    system_assigned_identity_enabled = optional(bool, false)
    asgs                             = optional(list(string), [])
    load_balancer                    = optional(string)
  }))
}

variable "load_balancers" {
  description = "Standard load balancers. Set public_ip for a public LB, or subnet for an internal LB."
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    frontend_name       = string
    public_ip = optional(object({
      name  = string
      zones = optional(list(string), ["1", "2", "3"])
    }))
    subnet             = optional(string)
    private_ip_address = optional(string)
    frontend_zones     = optional(list(string))
    backend_pool_name  = string
    probe = object({
      name         = string
      protocol     = string
      port         = number
      request_path = optional(string)
    })
    rules = map(object({
      frontend_port = number
      backend_port  = number
    }))
  }))
}

variable "storage_accounts" {
  description = "Storage accounts, short key => configuration. allowed_subnets holds keys from var.subnets."
  type = map(object({
    name                          = string
    resource_group_name           = string
    location                      = string
    public_network_access_enabled = bool
    allowed_subnets               = optional(list(string), [])
    containers                    = set(string)
  }))
}

variable "private_endpoints" {
  description = "Private endpoints to storage accounts, key = private endpoint name."
  type = map(object({
    resource_group_name             = string
    location                        = string
    subnet                          = string
    storage_account                 = string
    subresource                     = string
    private_service_connection_name = optional(string)
    dns_zone_group_name             = string
    private_dns_zone                = string
  }))
}

variable "role_assignments" {
  description = "RBAC assignments from VM managed identities to storage accounts (least privilege), key = any descriptive name."
  type = map(object({
    virtual_machine = string
    storage_account = string
    role            = string
  }))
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
