variable "tags" {
  description = "Required tags on every resource: project, owner, env. Set from stacks/common.tfvars."
  type        = map(string)

  validation {
    condition     = alltrue([for k in ["project", "owner", "env"] : contains(keys(var.tags), k)])
    error_message = "tags must include project, owner, and env."
  }
}

variable "resource_groups" {
  description = "Resource groups per function, key = RG name, value = RG metadata region."
  type        = map(string)
}

variable "required_resource_group_tag" {
  description = "Tag name required on every resource group (Azure Policy, Deny effect)."
  type        = string
  default     = "project"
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
