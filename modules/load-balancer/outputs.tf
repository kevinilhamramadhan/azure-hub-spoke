output "id" {
  description = "Load balancer ID."
  value       = azurerm_lb.this.id
}

output "backend_address_pool_id" {
  description = "Backend address pool ID."
  value       = azurerm_lb_backend_address_pool.this.id
}

output "frontend_private_ip_address" {
  description = "Frontend private IP address (internal LB). Empty for a public LB."
  value       = azurerm_lb.this.frontend_ip_configuration[0].private_ip_address
}
