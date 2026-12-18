variable "tags" {
  description = "Required tags on every resource: project, owner, env. Set from stacks/common.tfvars."
  type        = map(string)

  validation {
    condition     = alltrue([for k in ["project", "owner", "env"] : contains(keys(var.tags), k)])
    error_message = "tags must include project, owner, and env."
  }
}

variable "resource_group_name" {
  description = "Dedicated DNS resource group (long-lived, not deleted with the rest of the environment)."
  type        = string
}

variable "parent_zone_name" {
  description = "Domain registered at the registrar and delegated to Azure DNS (registrar name servers = this zone's name servers)."
  type        = string
}

variable "app_subdomain" {
  description = "Application subdomain label under the parent zone (separate child zone, delegated with NS records)."
  type        = string
}

variable "dev_subdomain" {
  description = "Dev subdomain label under the application zone (grandchild zone, delegated with NS records)."
  type        = string
}

variable "app_cname_records" {
  description = "CNAME records in the application zone: name => target FQDN."
  type        = map(string)
  default     = {}
}

variable "dev_a_records" {
  description = "A records in the dev zone: name => list of IPs."
  type        = map(list(string))
  default     = {}
}

variable "private_zone_name" {
  description = "Private DNS zone for internal VM names. Auto-registration is configured in the network stack."
  type        = string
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
