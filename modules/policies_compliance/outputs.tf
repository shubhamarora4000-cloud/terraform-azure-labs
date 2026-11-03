output "deny_public_ip_policy_id" {
  description = "Policy definition ID for denying public IPs"
  value       = azurerm_policy_definition.deny_public_ip.id
}

output "enforce_tls12_policy_id" {
  description = "Policy definition ID for TLS 1.2 enforcement"
  value       = azurerm_policy_definition.enforce_tls12.id
}

output "deny_public_ip_assignment_id" {
  description = "Assignment ID for denying public IPs"
  value       = azurerm_resource_group_policy_assignment.assign_deny_public_ip.id
}

output "enforce_tls12_assignment_id" {
  description = "Assignment ID for TLS 1.2 policy"
  value       = azurerm_resource_group_policy_assignment.assign_enforce_tls12.id
}
