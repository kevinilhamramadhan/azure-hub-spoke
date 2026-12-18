output "id" {
  description = "VM ID."
  value       = azurerm_linux_virtual_machine.this.id
}

output "name" {
  description = "VM name."
  value       = azurerm_linux_virtual_machine.this.name
}

output "network_interface_id" {
  description = "VM NIC ID."
  value       = azurerm_network_interface.this.id
}

output "private_ip_address" {
  description = "VM private IP address."
  value       = azurerm_network_interface.this.private_ip_address
}

output "principal_id" {
  description = "Object ID of the system-assigned managed identity (null when disabled)."
  value       = try(azurerm_linux_virtual_machine.this.identity[0].principal_id, null)
}
