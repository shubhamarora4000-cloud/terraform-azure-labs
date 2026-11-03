output "log_analytics_workspace_id" {
  description = "Resource ID of the Log Analytics Workspace"
  value       = azurerm_log_analytics_workspace.law.id
}

output "log_analytics_workspace_name" {
  description = "Name of the Log Analytics Workspace"
  value       = azurerm_log_analytics_workspace.law.name
}

output "log_analytics_workspace_customer_id" {
  description = "Workspace customer ID (Workspace GUID)"
  value       = azurerm_log_analytics_workspace.law.workspace_id
}

output "application_insights_id" {
  description = "Resource ID of Application Insights"
  value       = azurerm_application_insights.app_insights.id
}

output "application_insights_connection_string" {
  description = "Connection string for Application Insights"
  value       = azurerm_application_insights.app_insights.connection_string
  sensitive   = true
}

output "application_insights_instrumentation_key" {
  description = "Instrumentation key for Application Insights"
  value       = azurerm_application_insights.app_insights.instrumentation_key
  sensitive   = true
}

output "action_group_id" {
  description = "Resource ID of the CloudOps Action Group"
  value       = azurerm_monitor_action_group.action_group.id
}
