# ==============================================================================
# ENTERPRISE MONITORING & OBSERVABILITY PIPELINE
# ==============================================================================

# Central Log Analytics Workspace
resource "azurerm_log_analytics_workspace" "law" {
  name                = "law-enterprise-${var.environment}-${var.location}"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = var.retention_in_days
  daily_quota_gb      = var.daily_quota_gb
  tags                = var.tags
}

# Workspace-Based Application Insights
resource "azurerm_application_insights" "app_insights" {
  name                = "appi-enterprise-${var.environment}-${var.location}"
  location            = var.location
  resource_group_name = var.resource_group_name
  application_type    = "web"
  workspace_id        = azurerm_log_analytics_workspace.law.id
  tags                = var.tags
}

# Enterprise Action Group
resource "azurerm_monitor_action_group" "action_group" {
  name                = "ag-cloudops-${var.environment}"
  resource_group_name = var.resource_group_name
  short_name          = "CloudOps"
  tags                = var.tags

  email_receiver {
    name                    = "cloudops-primary"
    email_address           = var.action_group_email
    use_common_alert_schema = true
  }
}
