# ==============================================================================
# ENTERPRISE AZURE LANDING ZONE - VARIABLES CONFIGURATION
# ==============================================================================

project_name       = "cloudops"
environment        = "prod"
primary_location   = "eastus"
secondary_location = "centralus"

# Feature Toggles (Enable all 7 enterprise pillars)
enable_networking        = true
enable_firewall          = true
enable_bastion           = true
enable_security          = true
enable_defender          = true
enable_sentinel          = true
enable_disaster_recovery = true
enable_monitoring        = true
enable_policies          = true
enable_governance        = true
enable_backup            = true
enable_resource_locks    = false # Set to true once verified to lock resource group

# CIDR Subnet Design
hub_vnet_address_space   = ["10.100.0.0/16"]
spoke_vnet_address_space = ["10.101.0.0/16"]

# FinOps & Operational Alerts
monthly_budget_usd       = 2500
alert_notification_email = "shubhamarora4000@gmail.com"

# Enterprise Tagging Standard
tags = {
  Project        = "Azure-Enterprise-LandingZone"
  Environment    = "prod"
  Owner          = "Shubham Arora"
  CostCenter     = "CC-10492"
  ManagedBy      = "Terraform"
  Compliance     = "CIS-Azure-Foundations-v2"
  Classification = "Mission-Critical"
}
