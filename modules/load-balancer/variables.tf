variable "name" {
  description = "Load balancer name."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group for the load balancer."
  type        = string
}

variable "location" {
  description = "Azure region of the load balancer."
  type        = string
}

variable "frontend" {
  description = <<-EOT
    Frontend IP. Public LB: set public_ip_address_id. Internal LB: set subnet_id
    (and private_ip_address for a static IP).
  EOT
  type = object({
    name                 = string
    public_ip_address_id = optional(string)
    subnet_id            = optional(string)
    private_ip_address   = optional(string)
    zones                = optional(list(string))
  })

  validation {
    condition     = (var.frontend.public_ip_address_id == null) != (var.frontend.subnet_id == null)
    error_message = "Set exactly one of frontend.public_ip_address_id (public LB) or frontend.subnet_id (internal LB)."
  }
}

variable "backend_pool_name" {
  description = "Backend address pool name."
  type        = string
}

variable "probe" {
  description = "Health probe."
  type = object({
    name                = string
    protocol            = string
    port                = number
    request_path        = optional(string)
    interval_in_seconds = optional(number, 5)
    probe_threshold     = optional(number, 1)
    number_of_probes    = optional(number, 1)
  })

  validation {
    condition     = contains(["Tcp", "Http", "Https"], var.probe.protocol)
    error_message = "probe.protocol must be Tcp, Http, or Https."
  }
}

variable "rules" {
  description = "Load balancing rules, key = rule name. All rules use the frontend, pool, and probe above."
  type = map(object({
    protocol                = optional(string, "Tcp")
    frontend_port           = number
    backend_port            = number
    disable_outbound_snat   = optional(bool, true)
    idle_timeout_in_minutes = optional(number, 4)
    floating_ip_enabled     = optional(bool, false)
    tcp_reset_enabled       = optional(bool, false)
  }))
}

variable "tags" {
  description = "Tags for the load balancer."
  type        = map(string)
  default     = {}
}
