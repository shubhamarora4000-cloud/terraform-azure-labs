variable "resource_group_name" {
  description = "Name of the resource group for security resources"
  type        = string
}

variable "location" {
  description = "Azure region where resources will be provisioned"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "tags" {
  description = "Tags applied to all security resources"
  type        = map(string)
  default     = {}
}

variable "key_vault_name" {
  description = "Globally unique name for Azure Key Vault"
  type        = string
}

variable "log_analytics_workspace_id" {
  description = "Log Analytics Workspace ID for Sentinel onboarding and diagnostic logs"
  type        = string
  default     = ""
}

variable "enable_defender" {
  description = "Enable Microsoft Defender for Cloud baseline protection"
  type        = bool
  default     = true
}

variable "enable_sentinel" {
  description = "Enable Microsoft Sentinel onboarding on Log Analytics"
  type        = bool
  default     = true
}

variable "allowed_subnet_ids" {
  description = "List of subnet IDs permitted to access Key Vault network ACLs"
  type        = list(string)
  default     = []
}

variable "security_contact_email" {
  description = "Security alert notification contact email for Defender for Cloud"
  type        = string
  default     = "security-ops@enterprise.cloud"
}
