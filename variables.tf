# ==============================================================================
# GLOBAL PROJECT VARIABLES & TAGGING
# ==============================================================================
variable "project_name" {
  description = "Name of the project / workload"
  type        = string
  default     = "cloudops"
}

variable "environment" {
  description = "Environment tier (prod, staging, dev)"
  type        = string
  default     = "prod"
}

variable "primary_location" {
  description = "Primary Azure region for production workload"
  type        = string
  default     = "eastus"
}

variable "secondary_location" {
  description = "Secondary Azure region for disaster recovery (BCDR)"
  type        = string
  default     = "centralus"
}

variable "resource_group_name" {
  description = "Override name for primary resource group (leave empty for CAF standard naming)"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Mandatory enterprise tags applied to all cloud resources"
  type        = map(string)
  default = {
    Project     = "Azure-Enterprise-LandingZone"
    Environment = "prod"
    Owner       = "Shubham Arora"
    CostCenter  = "CC-10492"
    ManagedBy   = "Terraform"
    Compliance  = "CIS-Azure-Foundations"
  }
}

# ==============================================================================
# FEATURE TOGGLES (PILLARS)
# ==============================================================================
variable "enable_networking" {
  description = "Deploy enterprise Hub-and-Spoke networking architecture"
  type        = bool
  default     = true
}

variable "enable_firewall" {
  description = "Deploy Azure Firewall in the Hub VNet"
  type        = bool
  default     = true
}

variable "enable_bastion" {
  description = "Deploy Azure Bastion Host for secure zero-trust access"
  type        = bool
  default     = true
}

variable "enable_security" {
  description = "Deploy Azure Key Vault, CMK, and Defender for Cloud baseline"
  type        = bool
  default     = true
}

variable "enable_defender" {
  description = "Activate Microsoft Defender for Cloud plans"
  type        = bool
  default     = true
}

variable "enable_sentinel" {
  description = "Onboard Microsoft Sentinel on Log Analytics"
  type        = bool
  default     = true
}

variable "enable_disaster_recovery" {
  description = "Deploy cross-region Disaster Recovery (ASR, GRS Storage, Traffic Manager)"
  type        = bool
  default     = true
}

variable "enable_monitoring" {
  description = "Deploy centralized Log Analytics, App Insights, and Action Groups"
  type        = bool
  default     = true
}

variable "enable_policies" {
  description = "Deploy Azure Policy definitions and CIS compliance assignments"
  type        = bool
  default     = true
}

variable "enable_governance" {
  description = "Deploy Azure Cost Management Budget and Governance Locks"
  type        = bool
  default     = true
}

variable "enable_backup" {
  description = "Deploy Azure Recovery Services Vault with GFS Backup Policies"
  type        = bool
  default     = true
}

variable "enable_resource_locks" {
  description = "Apply CanNotDelete management locks to production resource groups"
  type        = bool
  default     = false
}

# ==============================================================================
# NETWORKING CIDR CONFIGURATIONS
# ==============================================================================
variable "hub_vnet_address_space" {
  description = "Address space for the Hub VNet"
  type        = list(string)
  default     = ["10.100.0.0/16"]
}

variable "spoke_vnet_address_space" {
  description = "Address space for the Workload Spoke VNet"
  type        = list(string)
  default     = ["10.101.0.0/16"]
}

# ==============================================================================
# FINOPS & ALERTS CONFIGURATION
# ==============================================================================
variable "monthly_budget_usd" {
  description = "Monthly spending budget limit in USD"
  type        = number
  default     = 2500
}

variable "alert_notification_email" {
  description = "Notification recipient email for alerts and budget thresholds"
  type        = string
  default     = "shubhamarora4000@gmail.com"
}
