# ==============================================================================
# ENTERPRISE AZURE BACKUP & DATA RETENTION
# ==============================================================================

locals {
  vault_name = var.vault_name != "" ? var.vault_name : "rsv-backup-${var.environment}-${var.location}"
}

# Recovery Services Vault for Backups
resource "azurerm_recovery_services_vault" "backup_vault" {
  name                         = local.vault_name
  location                     = var.location
  resource_group_name          = var.resource_group_name
  sku                          = "Standard"
  storage_mode_type            = "GeoRedundant"
  cross_region_restore_enabled = true
  tags                         = var.tags
}

# Grandfather-Father-Son (GFS) VM Backup Policy
resource "azurerm_backup_policy_vm" "daily_gfs_vm_policy" {
  name                = "bkp-policy-vm-gfs-${var.environment}"
  resource_group_name = var.resource_group_name
  recovery_vault_name = azurerm_recovery_services_vault.backup_vault.name
  timezone            = var.timezone

  backup {
    frequency = "Daily"
    time      = "23:00"
  }

  retention_daily {
    count = 30
  }

  retention_weekly {
    count    = 12
    weekdays = ["Sunday"]
  }

  retention_monthly {
    count    = 12
    weekdays = ["Sunday"]
    weeks    = ["First"]
  }

  retention_yearly {
    count    = 5
    weekdays = ["Sunday"]
    weeks    = ["First"]
    months   = ["January"]
  }

  instant_restore_retention_days = 5
}

# Azure File Share Backup Policy
resource "azurerm_backup_policy_file_share" "fileshare_policy" {
  name                = "bkp-policy-files-daily-${var.environment}"
  resource_group_name = var.resource_group_name
  recovery_vault_name = azurerm_recovery_services_vault.backup_vault.name
  timezone            = var.timezone

  backup {
    frequency = "Daily"
    time      = "22:00"
  }

  retention_daily {
    count = 30
  }
}
