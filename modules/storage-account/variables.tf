variable "name" {
  description = "Storage account name (3-24 lowercase letters/digits, globally unique)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.name))
    error_message = "Storage account name must be 3-24 lowercase letters or digits."
  }
}

variable "resource_group_name" {
  description = "Resource group for the storage account."
  type        = string
}

variable "location" {
  description = "Azure region of the storage account."
  type        = string
}

variable "replication_type" {
  description = "Replication type (LRS, ZRS, GRS, ...)."
  type        = string
  default     = "LRS"
}

variable "public_network_access_enabled" {
  description = "false = public endpoint fully disabled (access only through a private endpoint)."
  type        = bool
  default     = false
}

variable "allowed_subnet_ids" {
  description = "Subnets allowed by the storage firewall (requires the Microsoft.Storage service endpoint on the subnet)."
  type        = list(string)
  default     = []
}

variable "blob_soft_delete_retention_days" {
  description = "Soft delete retention for blobs and containers (days)."
  type        = number
  default     = 7
}

variable "containers" {
  description = "Blob containers to create (all private)."
  type        = set(string)
  default     = []
}

variable "tags" {
  description = "Tags for the storage account."
  type        = map(string)
  default     = {}
}
