variable "scope_id" {
  description = "Scope at which Azure policies will be assigned (Resource Group or Subscription ID)"
  type        = string
}

variable "allowed_locations" {
  description = "List of approved Azure regions for resource deployment"
  type        = list(string)
  default     = ["eastus", "eastus2", "centralus", "westus2", "northeurope", "westeurope"]
}

variable "mandatory_tags" {
  description = "List of mandatory tags that must be present on all resource groups / resources"
  type        = list(string)
  default     = ["Environment", "Owner", "Project", "CostCenter", "ManagedBy"]
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}
