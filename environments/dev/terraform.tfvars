# ==============================================================================
# DEVELOPMENT ENVIRONMENT CONFIGURATION (DEV)
# ==============================================================================

project_name       = "cloudops"
environment        = "dev"
primary_location   = "eastus"
secondary_location = "centralus"

# Cost-Optimized Dev Toggles
enable_networking        = true
enable_firewall          = false # Disabled in dev to optimize cost
enable_bastion           = false # Disabled in dev to optimize cost
enable_security          = true
enable_defender          = false
enable_sentinel          = false
enable_disaster_recovery = false # Disabled in dev
enable_monitoring        = true
enable_policies          = true
enable_governance        = true
enable_backup            = true
enable_resource_locks    = false

# Networking Address Space
hub_vnet_address_space   = ["10.200.0.0/16"]
spoke_vnet_address_space = ["10.201.0.0/16"]

# FinOps & Alerting
monthly_budget_usd       = 500
alert_notification_email = "shubhamarora4000@gmail.com"

# Enterprise Tagging Standard
tags = {
  Project        = "Azure-Enterprise-LandingZone"
  Environment    = "dev"
  Owner          = "Shubham Arora"
  CostCenter     = "CC-DEV-001"
  ManagedBy      = "Terraform"
  Compliance     = "CIS-Azure-Foundations-v2"
  Classification = "Non-Production"
}
