output "key_vault_id" {
  description = "The ID of the Key Vault"
  value       = azurerm_key_vault.kv.id
}

output "key_vault_uri" {
  description = "The URI of the Key Vault"
  value       = azurerm_key_vault.kv.vault_uri
}

output "key_vault_name" {
  description = "The name of the Key Vault"
  value       = azurerm_key_vault.kv.name
}

output "cmk_key_id" {
  description = "The ID of the Customer-Managed Key"
  value       = azurerm_key_vault_key.cmk.id
}

output "workload_identity_id" {
  description = "The Resource ID of the User Assigned Managed Identity"
  value       = azurerm_user_assigned_identity.workload_identity.id
}

output "workload_identity_principal_id" {
  description = "The Principal ID of the User Assigned Managed Identity"
  value       = azurerm_user_assigned_identity.workload_identity.principal_id
}

output "workload_identity_client_id" {
  description = "The Client ID of the User Assigned Managed Identity"
  value       = azurerm_user_assigned_identity.workload_identity.client_id
}
