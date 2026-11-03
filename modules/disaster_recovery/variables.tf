variable "resource_group_name" {
  description = "Name of the resource group for DR resources"
  type        = string
}

variable "primary_location" {
  description = "Primary Azure region"
  type        = string
  default     = "eastus"
}

variable "secondary_location" {
  description = "Disaster recovery paired Azure region"
  type        = string
  default     = "centralus"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "tags" {
  description = "Tags applied to DR resources"
  type        = map(string)
  default     = {}
}

variable "dr_storage_account_name" {
  description = "Globally unique name for GRS disaster recovery storage account"
  type        = string
}

variable "enable_traffic_manager" {
  description = "Provision Azure Traffic Manager profile for global failover routing"
  type        = bool
  default     = true
}

variable "traffic_manager_dns_name" {
  description = "DNS name label for Azure Traffic Manager profile"
  type        = string
  default     = "enterprise-cloudops-dr"
}
