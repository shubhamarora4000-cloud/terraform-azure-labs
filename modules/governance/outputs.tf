output "budget_id" {
  description = "ID of the Consumption Budget resource"
  value       = azurerm_consumption_budget_resource_group.budget.id
}

output "resource_lock_id" {
  description = "ID of the Management Lock if enabled"
  value       = var.enable_resource_locks ? azurerm_management_lock.rg_lock[0].id : null
}

output "root_management_group_id" {
  description = "ID of the root management group if created"
  value       = var.enable_management_groups ? azurerm_management_group.mg_root[0].id : null
}
