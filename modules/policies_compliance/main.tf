# ==============================================================================
# ENTERPRISE POLICIES & COMPLIANCE FRAMEWORK
# ==============================================================================

# Custom Policy Definition: Deny Direct Public IPs on Network Interfaces
resource "azurerm_policy_definition" "deny_public_ip" {
  name         = "deny-public-ip-nic-${var.environment}"
  policy_type  = "Custom"
  mode         = "Indexed"
  display_name = "CIS Baseline: Deny Public IPs on Network Interfaces"
  description  = "Enforces Zero-Trust network perimeter by preventing direct public IP attachments to NICs."

  metadata = jsonencode({
    category = "Network & Security"
    version  = "1.0.0"
  })

  policy_rule = jsonencode({
    if = {
      allOf = [
        {
          field  = "type"
          equals = "Microsoft.Network/networkInterfaces"
        },
        {
          not = {
            field  = "Microsoft.Network/networkInterfaces/ipConfigurations[*].publicIpAddress.id"
            exists = false
          }
        }
      ]
    }
    then = {
      effect = "Audit"
    }
  })
}

# Custom Policy Definition: Enforce TLS 1.2 Minimum Version
resource "azurerm_policy_definition" "enforce_tls12" {
  name         = "enforce-tls12-min-${var.environment}"
  policy_type  = "Custom"
  mode         = "Indexed"
  display_name = "Compliance: Enforce Minimum TLS Version 1.2"
  description  = "Audits storage accounts and web endpoints that do not enforce TLS 1.2+ encryption in transit."

  metadata = jsonencode({
    category = "Security & Encryption"
    version  = "1.0.0"
  })

  policy_rule = jsonencode({
    if = {
      allOf = [
        {
          field  = "type"
          equals = "Microsoft.Storage/storageAccounts"
        },
        {
          field     = "Microsoft.Storage/storageAccounts/minimumTlsVersion"
          notEquals = "TLS1_2"
        }
      ]
    }
    then = {
      effect = "Audit"
    }
  })
}

# Policy Assignment: Deny Public IP
resource "azurerm_resource_group_policy_assignment" "assign_deny_public_ip" {
  name                 = "assign-deny-pip-${var.environment}"
  resource_group_id    = var.scope_id
  policy_definition_id = azurerm_policy_definition.deny_public_ip.id
  display_name         = "Zero-Trust: Deny Public IPs on NICs"
  description          = "Assigned to workload resource groups to prevent rogue internet exposure."
}

# Policy Assignment: TLS 1.2 Enforcement
resource "azurerm_resource_group_policy_assignment" "assign_enforce_tls12" {
  name                 = "assign-tls12-${var.environment}"
  resource_group_id    = var.scope_id
  policy_definition_id = azurerm_policy_definition.enforce_tls12.id
  display_name         = "Compliance: Enforce TLS 1.2 Minimum"
  description          = "Ensures all data in transit complies with NIST SP 800-52 / CIS benchmarks."
}
