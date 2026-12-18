output "vnet_ids" {
  description = "Map of VNet key => ID."
  value       = { for k, v in module.vnet : k => v.id }
}

output "subnet_ids" {
  description = "Map of VNet key => (map of subnet name => subnet ID). Read by the 30-workload stack."
  value       = { for k, v in module.vnet : k => v.subnet_ids }
}

output "application_security_group_ids" {
  description = "Map of ASG key => ID. Read by the 30-workload stack to attach to VM NICs."
  value       = { for k, a in azurerm_application_security_group.this : k => a.id }
}

output "privatelink_blob_zone_id" {
  description = "ID of the privatelink.blob private DNS zone for the private endpoint DNS zone group."
  value       = azurerm_private_dns_zone.privatelink_blob.id
}

output "nat_gateway_public_ips" {
  description = "Outbound public IP per NAT Gateway (empty when NAT is disabled)."
  value       = { for k, p in azurerm_public_ip.nat : k => p.ip_address }
}
