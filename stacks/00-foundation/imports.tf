# Import satu kali (brownfield): mengambil resource yang dibuat lewat portal ke dalam state.
# Setelah `terraform apply` sukses, file ini dihapus (lihat README > Import).
locals {
  subscription_scope = "/subscriptions/00000000-0000-0000-0000-000000000000"
}

import {
  for_each = var.resource_groups
  to       = azurerm_resource_group.this[each.key]
  id       = "${local.subscription_scope}/resourceGroups/${each.key}"
}

import {
  to = azurerm_subscription_policy_assignment.require_rg_tag
  id = "${local.subscription_scope}/providers/Microsoft.Authorization/policyAssignments/94332485d895561d82e001fa"
}

import {
  to = azurerm_subscription_policy_assignment.nic_no_public_ip
  id = "${local.subscription_scope}/providers/Microsoft.Authorization/policyAssignments/91479eee66ca52d080df32c3"
}
