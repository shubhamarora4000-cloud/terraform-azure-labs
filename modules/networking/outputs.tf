output "hub_vnet_id" {
  description = "The ID of the Hub Virtual Network"
  value       = azurerm_virtual_network.hub.id
}

output "hub_vnet_name" {
  description = "The name of the Hub Virtual Network"
  value       = azurerm_virtual_network.hub.name
}

output "spoke_vnet_id" {
  description = "The ID of the Spoke Virtual Network"
  value       = azurerm_virtual_network.spoke.id
}

output "spoke_vnet_name" {
  description = "The name of the Spoke Virtual Network"
  value       = azurerm_virtual_network.spoke.name
}

output "firewall_private_ip" {
  description = "Private IP address of the Azure Firewall"
  value       = var.enable_firewall ? azurerm_firewall.hub_firewall[0].ip_configuration[0].private_ip_address : null
}

output "firewall_public_ip" {
  description = "Public IP address of the Azure Firewall"
  value       = var.enable_firewall ? azurerm_public_ip.firewall_pip[0].ip_address : null
}

output "bastion_host_id" {
  description = "ID of the Azure Bastion Host"
  value       = var.enable_bastion ? azurerm_bastion_host.bastion[0].id : null
}

output "spoke_app_subnet_id" {
  description = "Subnet ID of the application tier"
  value       = azurerm_subnet.spoke_app.id
}

output "spoke_db_subnet_id" {
  description = "Subnet ID of the database tier"
  value       = azurerm_subnet.spoke_db.id
}

output "spoke_private_endpoints_subnet_id" {
  description = "Subnet ID of the private endpoints"
  value       = azurerm_subnet.spoke_private_endpoints.id
}

output "vault_private_dns_zone_id" {
  description = "ID of the Key Vault Private DNS Zone"
  value       = azurerm_private_dns_zone.vault_dns.id
}
