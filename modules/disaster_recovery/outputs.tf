output "dr_vault_id" {
  description = "ID of the Disaster Recovery Recovery Services Vault"
  value       = azurerm_recovery_services_vault.dr_vault.id
}

output "dr_vault_name" {
  description = "Name of the Disaster Recovery Recovery Services Vault"
  value       = azurerm_recovery_services_vault.dr_vault.name
}

output "asr_policy_id" {
  description = "ID of the ASR replication policy"
  value       = azurerm_site_recovery_replication_policy.asr_policy.id
}

output "dr_storage_account_id" {
  description = "ID of the Geo-redundant storage account"
  value       = azurerm_storage_account.dr_storage.id
}

output "dr_storage_primary_blob_endpoint" {
  description = "Primary blob endpoint for DR storage"
  value       = azurerm_storage_account.dr_storage.primary_blob_endpoint
}

output "dr_storage_secondary_blob_endpoint" {
  description = "Secondary blob endpoint for DR storage"
  value       = azurerm_storage_account.dr_storage.secondary_blob_endpoint
}

output "traffic_manager_fqdn" {
  description = "FQDN of the Azure Traffic Manager profile"
  value       = var.enable_traffic_manager ? azurerm_traffic_manager_profile.tm[0].fqdn : null
}
