variable "resource_group_name" {
  description = "Name of the resource group for governance resources"
  type        = string
}

variable "resource_group_id" {
  description = "Resource Group ID for lock and budget assignments"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "tags" {
  description = "Base tags map"
  type        = map(string)
  default     = {}
}

variable "monthly_budget_amount" {
  description = "Monthly budget threshold amount in USD for the resource group"
  type        = number
  default     = 1000
}

variable "budget_notification_emails" {
  description = "List of emails to receive budget breach notifications"
  type        = list(string)
  default     = ["finops-alerts@enterprise.cloud"]
}

variable "enable_resource_locks" {
  description = "Enable CanNotDelete lock on the production resource group"
  type        = bool
  default     = false
}

variable "enable_management_groups" {
  description = "Create enterprise CAF management group hierarchy (requires Tenant Root permissions)"
  type        = bool
  default     = false
}
