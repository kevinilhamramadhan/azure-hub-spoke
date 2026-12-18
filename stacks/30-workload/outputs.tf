output "public_lb_ip" {
  description = "Public IP of the web load balancer. The app is served at http://<ip>/."
  value       = { for k, p in azurerm_public_ip.lb : k => p.ip_address }
}

output "vm_private_ips" {
  description = "Private IP address of each VM."
  value       = { for k, v in module.vm : k => v.private_ip_address }
}

output "internal_lb_ip" {
  description = "Internal load balancer frontend IP (target of the nginx /api/ proxy)."
  value       = { for k, l in module.lb : k => l.frontend_private_ip_address if var.load_balancers[k].subnet != null }
}

output "vm_principal_ids" {
  description = "Managed identity object ID of each VM (where enabled)."
  value       = { for k, v in module.vm : k => v.principal_id if v.principal_id != null }
}
