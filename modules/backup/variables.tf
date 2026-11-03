variable "resource_group_name" {
  description = "Name of the resource group for backup resources"
  type        = string
}

variable "location" {
  description = "Azure region for backup vault"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "tags" {
  description = "Tags applied to backup resources"
  type        = map(string)
  default     = {}
}

variable "vault_name" {
  description = "Name of the Recovery Services Vault for backups"
  type        = string
  default     = ""
}

variable "timezone" {
  description = "Timezone for backup schedule execution"
  type        = string
  default     = "UTC"
}
