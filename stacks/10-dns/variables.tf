variable "tags" {
  description = "Tag wajib di semua resource (R15): project, owner, env. Diisi dari stacks/common.tfvars."
  type        = map(string)

  validation {
    condition     = alltrue([for k in ["project", "owner", "env"] : contains(keys(var.tags), k)])
    error_message = "tags wajib berisi project, owner, dan env."
  }
}

variable "resource_group_name" {
  description = "Resource group khusus DNS (permanen, tidak ikut dihapus bersama lab)."
  type        = string
}

variable "parent_zone_name" {
  description = "Domain yang terdaftar di registrar dan didelegasikan ke Azure DNS (nameserver registrar = name server zone ini)."
  type        = string
}

variable "app_subdomain" {
  description = "Label subdomain aplikasi di bawah parent zone (zone anak terpisah, didelegasikan dengan record NS)."
  type        = string
}

variable "dev_subdomain" {
  description = "Label subdomain dev di bawah zone aplikasi (zone cucu, didelegasikan dengan record NS)."
  type        = string
}

variable "app_cname_records" {
  description = "CNAME di zone aplikasi: nama => target FQDN."
  type        = map(string)
  default     = {}
}

variable "dev_a_records" {
  description = "Record A di zone dev: nama => daftar IP."
  type        = map(list(string))
  default     = {}
}

variable "private_zone_name" {
  description = "Private DNS zone untuk nama VM internal (R12), auto-registration diatur di stack network."
  type        = string
}

variable "subscription_id" {
  description = "ID subscription Azure untuk membangun ID import. Isi lewat environment variable TF_VAR_subscription_id; jangan ditulis di file yang di-commit."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", var.subscription_id))
    error_message = "subscription_id harus berupa GUID."
  }
}
