output "backup_vault_id" {
  description = "Resource ID of the Backup Recovery Services Vault"
  value       = azurerm_recovery_services_vault.backup_vault.id
}

output "backup_vault_name" {
  description = "Name of the Backup Recovery Services Vault"
  value       = azurerm_recovery_services_vault.backup_vault.name
}

output "vm_backup_policy_id" {
  description = "Resource ID of the VM GFS Backup Policy"
  value       = azurerm_backup_policy_vm.daily_gfs_vm_policy.id
}

output "fileshare_backup_policy_id" {
  description = "Resource ID of the File Share Backup Policy"
  value       = azurerm_backup_policy_file_share.fileshare_policy.id
}
