output "parent_zone_name_servers" {
  description = "Name servers of the parent zone. Set these as custom name servers at the domain registrar."
  value       = azurerm_dns_zone.parent.name_servers
}

output "app_zone_name" {
  description = "Application zone name (used by the workload stack for the apex alias record)."
  value       = azurerm_dns_zone.app.name
}

output "private_zone_name" {
  description = "Internal private DNS zone name."
  value       = azurerm_private_dns_zone.internal.name
}
