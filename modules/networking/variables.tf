variable "resource_group_name" {
  description = "Name of the resource group for networking resources"
  type        = string
}

variable "location" {
  description = "Azure region where resources will be provisioned"
  type        = string
}

variable "environment" {
  description = "Deployment environment (e.g. prod, staging, dev)"
  type        = string
}

variable "tags" {
  description = "Map of tags applied to networking resources"
  type        = map(string)
  default     = {}
}

variable "hub_vnet_address_space" {
  description = "Address space for the Hub Virtual Network"
  type        = list(string)
  default     = ["10.100.0.0/16"]
}

variable "spoke_vnet_address_space" {
  description = "Address space for the Spoke Virtual Network"
  type        = list(string)
  default     = ["10.101.0.0/16"]
}

variable "firewall_subnet_cidr" {
  description = "CIDR block for AzureFirewallSubnet (min /26 required)"
  type        = string
  default     = "10.100.1.0/26"
}

variable "bastion_subnet_cidr" {
  description = "CIDR block for AzureBastionSubnet (min /26 required)"
  type        = string
  default     = "10.100.2.0/26"
}

variable "gateway_subnet_cidr" {
  description = "CIDR block for GatewaySubnet (min /27 required)"
  type        = string
  default     = "10.100.3.0/27"
}

variable "shared_services_subnet_cidr" {
  description = "CIDR block for Hub Shared Services Subnet"
  type        = string
  default     = "10.100.4.0/24"
}

variable "spoke_app_subnet_cidr" {
  description = "CIDR block for Spoke Application Tier Subnet"
  type        = string
  default     = "10.101.1.0/24"
}

variable "spoke_db_subnet_cidr" {
  description = "CIDR block for Spoke Database Tier Subnet"
  type        = string
  default     = "10.101.2.0/24"
}

variable "spoke_private_endpoints_subnet_cidr" {
  description = "CIDR block for Spoke Private Endpoints Subnet"
  type        = string
  default     = "10.101.3.0/24"
}

variable "enable_firewall" {
  description = "Enable Azure Firewall deployment in the Hub VNet"
  type        = bool
  default     = true
}

variable "firewall_sku_tier" {
  description = "Azure Firewall SKU Tier (Standard or Premium)"
  type        = string
  default     = "Standard"
}

variable "enable_bastion" {
  description = "Enable Azure Bastion Host for secure zero-trust management"
  type        = bool
  default     = true
}
