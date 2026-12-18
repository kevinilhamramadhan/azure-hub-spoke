variable "name" {
  description = "Network security group name."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group where the NSG is created."
  type        = string
}

variable "location" {
  description = "Azure region of the NSG."
  type        = string
}

variable "rules" {
  description = <<-EOT
    NSG rules, key = rule name. Set either *_address_prefix or *_application_security_group_ids
    for source/destination, and either destination_port_range or destination_port_ranges.
  EOT
  type = map(object({
    priority                                   = number
    direction                                  = string
    access                                     = string
    protocol                                   = string
    description                                = optional(string)
    source_port_range                          = optional(string, "*")
    destination_port_range                     = optional(string)
    destination_port_ranges                    = optional(list(string))
    source_address_prefix                      = optional(string)
    destination_address_prefix                 = optional(string)
    source_application_security_group_ids      = optional(list(string))
    destination_application_security_group_ids = optional(list(string))
  }))
  default = {}

  validation {
    condition     = alltrue([for r in values(var.rules) : r.priority >= 100 && r.priority <= 4096])
    error_message = "NSG priority must be between 100 and 4096."
  }

  validation {
    condition     = alltrue([for r in values(var.rules) : contains(["Inbound", "Outbound"], r.direction)])
    error_message = "direction must be Inbound or Outbound."
  }

  validation {
    condition     = alltrue([for r in values(var.rules) : contains(["Allow", "Deny"], r.access)])
    error_message = "access must be Allow or Deny."
  }

  validation {
    condition     = alltrue([for r in values(var.rules) : (r.destination_port_range == null) != (r.destination_port_ranges == null)])
    error_message = "Set exactly one of destination_port_range or destination_port_ranges."
  }
}

variable "tags" {
  description = "Tags applied to the NSG."
  type        = map(string)
  default     = {}
}
