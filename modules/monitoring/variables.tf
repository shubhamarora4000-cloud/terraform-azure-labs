variable "resource_group_name" {
  description = "Name of the resource group for monitoring resources"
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
  description = "Tags applied to monitoring resources"
  type        = map(string)
  default     = {}
}

variable "retention_in_days" {
  description = "Log retention period in days (min 30, enterprise standard 90)"
  type        = number
  default     = 90
}

variable "daily_quota_gb" {
  description = "Daily ingestion quota limit in GB (-1 for unlimited)"
  type        = number
  default     = 10
}

variable "action_group_email" {
  description = "Primary email address for CloudOps alert notifications"
  type        = string
  default     = "cloudops-alerts@enterprise.cloud"
}

variable "target_resource_id_for_alerts" {
  description = "Optional resource ID (such as VNet, VM, or Firewall) to bind sample metric alerts"
  type        = string
  default     = ""
}
