data "azurerm_client_config" "current" {}

# ==============================================================================
# ENTERPRISE ZERO-TRUST AZURE KEY VAULT
# ==============================================================================
resource "azurerm_key_vault" "kv" {
  name                          = var.key_vault_name
  location                      = var.location
  resource_group_name           = var.resource_group_name
  tenant_id                     = data.azurerm_client_config.current.tenant_id
  sku_name                      = "standard"
  soft_delete_retention_days    = 90
  purge_protection_enabled      = true
  rbac_authorization_enabled    = true
  public_network_access_enabled = true

  network_acls {
    bypass                     = "AzureServices"
    default_action             = length(var.allowed_subnet_ids) > 0 ? "Deny" : "Allow"
    virtual_network_subnet_ids = var.allowed_subnet_ids
  }

  tags = var.tags
}

# Customer-Managed Key (CMK) for Envelope Encryption
resource "azurerm_key_vault_key" "cmk" {
  name         = "cmk-disk-encryption-${var.environment}"
  key_vault_id = azurerm_key_vault.kv.id
  key_type     = "RSA"
  key_size     = 4096

  key_opts = [
    "decrypt",
    "encrypt",
    "sign",
    "unwrapKey",
    "verify",
    "wrapKey"
  ]

  depends_on = [azurerm_key_vault.kv]
}

# ==============================================================================
# USER-ASSIGNED MANAGED IDENTITY
# ==============================================================================
resource "azurerm_user_assigned_identity" "workload_identity" {
  name                = "uami-workload-${var.environment}-${var.location}"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

# RBAC Least Privilege: Key Vault Secrets User
resource "azurerm_role_assignment" "kv_secrets_user" {
  scope                = azurerm_key_vault.kv.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_user_assigned_identity.workload_identity.principal_id
}

# ==============================================================================
# MICROSOFT DEFENDER FOR CLOUD (SECURITY POSTURE BASELINE)
# ==============================================================================
resource "azurerm_security_center_contact" "security_alert_contact" {
  count = var.enable_defender ? 1 : 0
  name  = "default"
  email = var.security_contact_email
  phone = "+1-800-555-0199"

  alert_notifications = true
  alerts_to_admins    = true
}

resource "azurerm_security_center_subscription_pricing" "defender_vms" {
  count         = var.enable_defender ? 1 : 0
  tier          = "Standard"
  resource_type = "VirtualMachines"
}

resource "azurerm_security_center_subscription_pricing" "defender_storage" {
  count         = var.enable_defender ? 1 : 0
  tier          = "Standard"
  resource_type = "StorageAccounts"
}

resource "azurerm_security_center_subscription_pricing" "defender_keyvault" {
  count         = var.enable_defender ? 1 : 0
  tier          = "Standard"
  resource_type = "KeyVaults"
}

# ==============================================================================
# MICROSOFT SENTINEL (SIEM/SOAR INTEGRATION)
# ==============================================================================
resource "azurerm_log_analytics_solution" "sentinel" {
  count                 = (var.enable_sentinel && var.log_analytics_workspace_id != "") ? 1 : 0
  solution_name         = "SecurityInsights"
  location              = var.location
  resource_group_name   = var.resource_group_name
  workspace_resource_id = var.log_analytics_workspace_id
  workspace_name        = element(split("/", var.log_analytics_workspace_id), length(split("/", var.log_analytics_workspace_id)) - 1)

  plan {
    publisher = "Microsoft"
    product   = "OMSGallery/SecurityInsights"
  }

  tags = var.tags
}
