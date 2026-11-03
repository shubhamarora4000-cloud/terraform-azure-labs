# ==============================================================================
# CLOUD GOVERNANCE, FINOPS & RESOURCE PROTECTION
# ==============================================================================

# Management Groups Hierarchy (Enterprise-Scale CAF)
resource "azurerm_management_group" "mg_root" {
  count        = var.enable_management_groups ? 1 : 0
  display_name = "Enterprise-Root"
  name         = "mg-enterprise-root-${var.environment}"
}

resource "azurerm_management_group" "mg_platform" {
  count                      = var.enable_management_groups ? 1 : 0
  display_name               = "Platform"
  name                       = "mg-platform-${var.environment}"
  parent_management_group_id = azurerm_management_group.mg_root[0].id
}

resource "azurerm_management_group" "mg_landing_zones" {
  count                      = var.enable_management_groups ? 1 : 0
  display_name               = "Landing-Zones"
  name                       = "mg-landing-zones-${var.environment}"
  parent_management_group_id = azurerm_management_group.mg_root[0].id
}

# Resource Lock (CanNotDelete for Production Integrity)
resource "azurerm_management_lock" "rg_lock" {
  count      = var.enable_resource_locks ? 1 : 0
  name       = "lock-cannot-delete-${var.environment}"
  scope      = var.resource_group_id
  lock_level = "CanNotDelete"
  notes      = "Critical production infrastructure protected by cloud governance automation."
}

# FinOps: Monthly Spending Budget with Tiered Escalation
resource "azurerm_consumption_budget_resource_group" "budget" {
  name              = "budget-${var.resource_group_name}"
  resource_group_id = var.resource_group_id
  amount            = var.monthly_budget_amount
  time_grain        = "Monthly"

  time_period {
    start_date = "2026-01-01T00:00:00Z"
  }

  notification {
    enabled        = true
    threshold      = 50.0
    operator       = "GreaterThan"
    threshold_type = "Actual"
    contact_emails = var.budget_notification_emails
  }

  notification {
    enabled        = true
    threshold      = 75.0
    operator       = "GreaterThan"
    threshold_type = "Actual"
    contact_emails = var.budget_notification_emails
  }

  notification {
    enabled        = true
    threshold      = 90.0
    operator       = "GreaterThan"
    threshold_type = "Actual"
    contact_emails = var.budget_notification_emails
  }

  notification {
    enabled        = true
    threshold      = 100.0
    operator       = "GreaterThan"
    threshold_type = "Forecasted"
    contact_emails = var.budget_notification_emails
  }
}
