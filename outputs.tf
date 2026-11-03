# ==============================================================================
# ENTERPRISE OUTPUTS
# ==============================================================================

output "primary_resource_group" {
  description = "Primary resource group details"
  value = {
    name     = azurerm_resource_group.primary.name
    id       = azurerm_resource_group.primary.id
    location = azurerm_resource_group.primary.location
  }
}

output "secondary_resource_group" {
  description = "Secondary DR resource group details"
  value = var.enable_disaster_recovery ? {
    name     = azurerm_resource_group.secondary[0].name
    id       = azurerm_resource_group.secondary[0].id
    location = azurerm_resource_group.secondary[0].location
  } : null
}

output "networking_topology" {
  description = "Hub and Spoke network topology endpoints and IDs"
  value = var.enable_networking ? {
    hub_vnet_id         = module.networking[0].hub_vnet_id
    hub_vnet_name       = module.networking[0].hub_vnet_name
    spoke_vnet_id       = module.networking[0].spoke_vnet_id
    spoke_vnet_name     = module.networking[0].spoke_vnet_name
    firewall_private_ip = module.networking[0].firewall_private_ip
    firewall_public_ip  = module.networking[0].firewall_public_ip
    bastion_host_id     = module.networking[0].bastion_host_id
    spoke_app_subnet_id = module.networking[0].spoke_app_subnet_id
    spoke_db_subnet_id  = module.networking[0].spoke_db_subnet_id
  } : null
}

output "security_infrastructure" {
  description = "Zero-Trust security and identity endpoints"
  value = var.enable_security ? {
    key_vault_id         = module.security[0].key_vault_id
    key_vault_uri        = module.security[0].key_vault_uri
    cmk_key_id           = module.security[0].cmk_key_id
    workload_identity_id = module.security[0].workload_identity_id
  } : null
}

output "monitoring_observability" {
  description = "Observability pipeline endpoints"
  value = var.enable_monitoring ? {
    log_analytics_id          = module.monitoring[0].log_analytics_workspace_id
    log_analytics_customer_id = module.monitoring[0].log_analytics_workspace_customer_id
    application_insights_id   = module.monitoring[0].application_insights_id
    action_group_id           = module.monitoring[0].action_group_id
  } : null
}

output "disaster_recovery" {
  description = "Business continuity and disaster recovery components"
  value = var.enable_disaster_recovery ? {
    dr_recovery_vault_id = module.disaster_recovery[0].dr_vault_id
    asr_policy_id        = module.disaster_recovery[0].asr_policy_id
    dr_storage_id        = module.disaster_recovery[0].dr_storage_account_id
    traffic_manager_fqdn = module.disaster_recovery[0].traffic_manager_fqdn
  } : null
}

output "governance_finops" {
  description = "FinOps budgets and resource locks"
  value = var.enable_governance ? {
    budget_id        = module.governance[0].budget_id
    resource_lock_id = module.governance[0].resource_lock_id
  } : null
}

output "backup_resilience" {
  description = "Backup vault and retention policies"
  value = var.enable_backup ? {
    backup_vault_id         = module.backup[0].backup_vault_id
    vm_backup_policy_id     = module.backup[0].vm_backup_policy_id
    fileshare_backup_policy = module.backup[0].fileshare_backup_policy_id
  } : null
}
