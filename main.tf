# ==============================================================================
# ENTERPRISE AZURE LANDING ZONE ORCHESTRATION
# ==============================================================================

resource "random_string" "suffix" {
  length  = 5
  special = false
  upper   = false
}

# Primary Workload Resource Group
resource "azurerm_resource_group" "primary" {
  name     = var.resource_group_name != "" ? var.resource_group_name : "rg-${var.project_name}-${var.environment}-${var.primary_location}"
  location = var.primary_location
  tags     = var.tags
}

# Secondary Resource Group for Disaster Recovery (Cross-Region Paired)
resource "azurerm_resource_group" "secondary" {
  count    = var.enable_disaster_recovery ? 1 : 0
  name     = "rg-${var.project_name}-dr-${var.environment}-${var.secondary_location}"
  location = var.secondary_location
  tags     = var.tags
}

# ==============================================================================
# 1. MONITORING & OBSERVABILITY PILLAR
# ==============================================================================
module "monitoring" {
  count               = var.enable_monitoring ? 1 : 0
  source              = "./modules/monitoring"
  resource_group_name = azurerm_resource_group.primary.name
  location            = azurerm_resource_group.primary.location
  environment         = var.environment
  retention_in_days   = 90
  daily_quota_gb      = 10
  action_group_email  = var.alert_notification_email
  tags                = var.tags
}

# ==============================================================================
# 2. NETWORKING & PERIMETER DEFENSE PILLAR (HUB & SPOKE)
# ==============================================================================
module "networking" {
  count                    = var.enable_networking ? 1 : 0
  source                   = "./modules/networking"
  resource_group_name      = azurerm_resource_group.primary.name
  location                 = azurerm_resource_group.primary.location
  environment              = var.environment
  hub_vnet_address_space   = var.hub_vnet_address_space
  spoke_vnet_address_space = var.spoke_vnet_address_space
  enable_firewall          = var.enable_firewall
  enable_bastion           = var.enable_bastion
  tags                     = var.tags
}

# ==============================================================================
# 3. ZERO-TRUST SECURITY & SIEM PILLAR
# ==============================================================================
module "security" {
  count                      = var.enable_security ? 1 : 0
  source                     = "./modules/security"
  resource_group_name        = azurerm_resource_group.primary.name
  location                   = azurerm_resource_group.primary.location
  environment                = var.environment
  key_vault_name             = "kv-${var.project_name}-${random_string.suffix.result}"
  log_analytics_workspace_id = var.enable_monitoring ? module.monitoring[0].log_analytics_workspace_id : ""
  enable_defender            = var.enable_defender
  enable_sentinel            = var.enable_sentinel
  allowed_subnet_ids         = var.enable_networking ? [module.networking[0].spoke_app_subnet_id] : []
  security_contact_email     = var.alert_notification_email
  tags                       = var.tags

  depends_on = [module.monitoring]
}

# ==============================================================================
# 4. DISASTER RECOVERY & BUSINESS CONTINUITY (BCDR) PILLAR
# ==============================================================================
module "disaster_recovery" {
  count                    = var.enable_disaster_recovery ? 1 : 0
  source                   = "./modules/disaster_recovery"
  resource_group_name      = azurerm_resource_group.secondary[0].name
  primary_location         = var.primary_location
  secondary_location       = var.secondary_location
  environment              = var.environment
  dr_storage_account_name  = "stdr${var.project_name}${random_string.suffix.result}"
  enable_traffic_manager   = true
  traffic_manager_dns_name = "tm-${var.project_name}-${random_string.suffix.result}"
  tags                     = var.tags

  depends_on = [azurerm_resource_group.secondary]
}

# ==============================================================================
# 5. ENTERPRISE POLICIES & COMPLIANCE PILLAR
# ==============================================================================
module "policies_compliance" {
  count       = var.enable_policies ? 1 : 0
  source      = "./modules/policies_compliance"
  scope_id    = azurerm_resource_group.primary.id
  environment = var.environment

  depends_on = [azurerm_resource_group.primary]
}

# ==============================================================================
# 6. CLOUD GOVERNANCE & FINOPS PILLAR
# ==============================================================================
module "governance" {
  count                      = var.enable_governance ? 1 : 0
  source                     = "./modules/governance"
  resource_group_name        = azurerm_resource_group.primary.name
  resource_group_id          = azurerm_resource_group.primary.id
  environment                = var.environment
  monthly_budget_amount      = var.monthly_budget_usd
  budget_notification_emails = [var.alert_notification_email]
  enable_resource_locks      = var.enable_resource_locks
  tags                       = var.tags

  depends_on = [azurerm_resource_group.primary]
}

# ==============================================================================
# 7. BACKUP & LONG-TERM RETENTION PILLAR
# ==============================================================================
module "backup" {
  count               = var.enable_backup ? 1 : 0
  source              = "./modules/backup"
  resource_group_name = azurerm_resource_group.primary.name
  location            = azurerm_resource_group.primary.location
  environment         = var.environment
  tags                = var.tags

  depends_on = [azurerm_resource_group.primary]
}
