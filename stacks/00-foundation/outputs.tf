output "resource_group_names" {
  description = "Names of the managed resource groups."
  value       = keys(azurerm_resource_group.this)
}

output "policy_assignment_ids" {
  description = "Subscription-level policy assignment IDs."
  value = {
    require_rg_tag   = azurerm_subscription_policy_assignment.require_rg_tag.id
    nic_no_public_ip = azurerm_subscription_policy_assignment.nic_no_public_ip.id
  }
}
