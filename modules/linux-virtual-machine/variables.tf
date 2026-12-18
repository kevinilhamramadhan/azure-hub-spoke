variable "name" {
  description = "VM name (also used as the hostname)."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group for the VM and NIC."
  type        = string
}

variable "location" {
  description = "Azure region of the VM."
  type        = string
}

variable "zone" {
  description = "VM availability zone. null = no zone (regional)."
  type        = string
  default     = null
}

variable "size" {
  description = "VM size."
  type        = string
  default     = "Standard_B2ats_v2"
}

variable "subnet_id" {
  description = "Subnet ID for the NIC."
  type        = string
}

variable "nic_name" {
  description = "NIC name. Defaults to <name>-nic. Set explicitly for existing NICs (portal-generated names)."
  type        = string
  default     = null
}

variable "private_ip_address" {
  description = "Static private IP address. null = dynamic allocation."
  type        = string
  default     = null
}

variable "ip_forwarding_enabled" {
  description = "Enable IP forwarding on the NIC (required for an NVA/router)."
  type        = bool
  default     = false
}

variable "accelerated_networking_enabled" {
  description = "Enable accelerated networking on the NIC."
  type        = bool
  default     = true
}

variable "admin_username" {
  description = "Linux admin username."
  type        = string
  default     = "azureuser"
}

variable "admin_ssh_public_key" {
  description = "SSH public key for the admin user. Password login is disabled."
  type        = string
}

variable "os_disk_storage_account_type" {
  description = "OS disk type."
  type        = string
  default     = "StandardSSD_LRS"

  validation {
    condition     = contains(["Standard_LRS", "StandardSSD_LRS", "Premium_LRS", "StandardSSD_ZRS", "Premium_ZRS"], var.os_disk_storage_account_type)
    error_message = "Unknown OS disk type."
  }
}

variable "os_disk_size_gb" {
  description = "OS disk size (GB)."
  type        = number
  default     = 30
}

variable "source_image_reference" {
  description = "Marketplace image for the VM."
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  default = {
    publisher = "canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }
}

variable "system_assigned_identity_enabled" {
  description = "Enable the system-assigned managed identity."
  type        = bool
  default     = false
}

variable "application_security_group_ids" {
  description = "Map of label => application security group ID attached to the NIC."
  type        = map(string)
  default     = {}
}

variable "load_balancer_backend_pool_ids" {
  description = "Map of label => load balancer backend pool ID that contains this NIC."
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Tags for the NIC and VM."
  type        = map(string)
  default     = {}
}
