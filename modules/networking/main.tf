# ==============================================================================
# HUB & SPOKE ENTERPRISE NETWORK TOPOLOGY
# ==============================================================================

# Hub Virtual Network
resource "azurerm_virtual_network" "hub" {
  name                = "vnet-hub-${var.environment}-${var.location}"
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.hub_vnet_address_space
  tags                = var.tags
}

# Hub Subnets
resource "azurerm_subnet" "firewall" {
  count                = var.enable_firewall ? 1 : 0
  name                 = "AzureFirewallSubnet"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = [var.firewall_subnet_cidr]
}

resource "azurerm_subnet" "bastion" {
  count                = var.enable_bastion ? 1 : 0
  name                 = "AzureBastionSubnet"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = [var.bastion_subnet_cidr]
}

resource "azurerm_subnet" "gateway" {
  name                 = "GatewaySubnet"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = [var.gateway_subnet_cidr]
}

resource "azurerm_subnet" "hub_shared" {
  name                 = "snet-shared-services"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = [var.shared_services_subnet_cidr]
}

# Spoke Virtual Network (Workload Landing Zone)
resource "azurerm_virtual_network" "spoke" {
  name                = "vnet-spoke-workload-${var.environment}-${var.location}"
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.spoke_vnet_address_space
  tags                = var.tags
}

# Spoke Subnets
resource "azurerm_subnet" "spoke_app" {
  name                 = "snet-workload-app"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.spoke.name
  address_prefixes     = [var.spoke_app_subnet_cidr]
}

resource "azurerm_subnet" "spoke_db" {
  name                 = "snet-workload-db"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.spoke.name
  address_prefixes     = [var.spoke_db_subnet_cidr]
}

resource "azurerm_subnet" "spoke_private_endpoints" {
  name                 = "snet-private-endpoints"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.spoke.name
  address_prefixes     = [var.spoke_private_endpoints_subnet_cidr]
}

# ==============================================================================
# BIDIRECTIONAL VNET PEERING
# ==============================================================================
resource "azurerm_virtual_network_peering" "hub_to_spoke" {
  name                         = "peer-hub-to-spoke-${var.environment}"
  resource_group_name          = var.resource_group_name
  virtual_network_name         = azurerm_virtual_network.hub.name
  remote_virtual_network_id    = azurerm_virtual_network.spoke.id
  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
  allow_gateway_transit        = false
  use_remote_gateways          = false
}

resource "azurerm_virtual_network_peering" "spoke_to_hub" {
  name                         = "peer-spoke-to-hub-${var.environment}"
  resource_group_name          = var.resource_group_name
  virtual_network_name         = azurerm_virtual_network.spoke.name
  remote_virtual_network_id    = azurerm_virtual_network.hub.id
  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
  allow_gateway_transit        = false
  use_remote_gateways          = false

  depends_on = [azurerm_virtual_network_peering.hub_to_spoke]
}

# ==============================================================================
# AZURE FIREWALL (PERIMETER DEFENSE)
# ==============================================================================
resource "azurerm_public_ip" "firewall_pip" {
  count               = var.enable_firewall ? 1 : 0
  name                = "pip-afw-${var.environment}-${var.location}"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  zones               = ["1", "2", "3"]
  tags                = var.tags
}

resource "azurerm_firewall_policy" "fw_policy" {
  count               = var.enable_firewall ? 1 : 0
  name                = "afwp-${var.environment}-${var.location}"
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = var.firewall_sku_tier
  tags                = var.tags

  threat_intelligence_mode = "Alert"

  dns {
    proxy_enabled = true
  }
}

resource "azurerm_firewall_policy_rule_collection_group" "core_rules" {
  count              = var.enable_firewall ? 1 : 0
  name               = "rcg-core-enterprise-rules"
  firewall_policy_id = azurerm_firewall_policy.fw_policy[0].id
  priority           = 100

  network_rule_collection {
    name     = "nrc-internal-east-west"
    priority = 110
    action   = "Allow"
    rule {
      name                  = "allow-spoke-to-hub-dns"
      protocols             = ["UDP", "TCP"]
      source_addresses      = var.spoke_vnet_address_space
      destination_ports     = ["53"]
      destination_addresses = var.hub_vnet_address_space
    }
    rule {
      name                  = "allow-ntp-time-sync"
      protocols             = ["UDP"]
      source_addresses      = ["*"]
      destination_ports     = ["123"]
      destination_addresses = ["*"]
    }
  }

  application_rule_collection {
    name     = "arc-egress-secure"
    priority = 120
    action   = "Allow"
    rule {
      name             = "allow-microsoft-updates"
      source_addresses = var.spoke_vnet_address_space
      destination_fqdns = [
        "*.microsoft.com",
        "*.windowsupdate.com",
        "*.azure.com"
      ]
      protocols {
        port = "443"
        type = "Https"
      }
    }
    rule {
      name             = "allow-github-apis"
      source_addresses = var.spoke_vnet_address_space
      destination_fqdns = [
        "github.com",
        "*.github.com",
        "*.githubusercontent.com"
      ]
      protocols {
        port = "443"
        type = "Https"
      }
    }
  }
}

resource "azurerm_firewall" "hub_firewall" {
  count               = var.enable_firewall ? 1 : 0
  name                = "afw-${var.environment}-${var.location}"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku_name            = "AZFW_VNet"
  sku_tier            = var.firewall_sku_tier
  firewall_policy_id  = azurerm_firewall_policy.fw_policy[0].id
  zones               = ["1", "2", "3"]
  tags                = var.tags

  ip_configuration {
    name                 = "fw-ipconfig"
    subnet_id            = azurerm_subnet.firewall[0].id
    public_ip_address_id = azurerm_public_ip.firewall_pip[0].id
  }
}

# ==============================================================================
# SECURE MANAGEMENT (AZURE BASTION)
# ==============================================================================
resource "azurerm_public_ip" "bastion_pip" {
  count               = var.enable_bastion ? 1 : 0
  name                = "pip-bastion-${var.environment}-${var.location}"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

resource "azurerm_bastion_host" "bastion" {
  count               = var.enable_bastion ? 1 : 0
  name                = "bas-${var.environment}-${var.location}"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Standard"
  tunneling_enabled   = true
  ip_connect_enabled  = true
  tags                = var.tags

  ip_configuration {
    name                 = "bastion-ipconfig"
    subnet_id            = azurerm_subnet.bastion[0].id
    public_ip_address_id = azurerm_public_ip.bastion_pip[0].id
  }
}

# ==============================================================================
# ROUTE TABLE (FORCE TUNNELING SPOKE TRAFFIC TO FIREWALL)
# ==============================================================================
resource "azurerm_route_table" "spoke_udr" {
  name                          = "rt-spoke-to-firewall-${var.environment}"
  location                      = var.location
  resource_group_name           = var.resource_group_name
  bgp_route_propagation_enabled = true
  tags                          = var.tags

  dynamic "route" {
    for_each = var.enable_firewall ? [1] : []
    content {
      name                   = "route-default-to-hub-firewall"
      address_prefix         = "0.0.0.0/0"
      next_hop_type          = "VirtualAppliance"
      next_hop_in_ip_address = azurerm_firewall.hub_firewall[0].ip_configuration[0].private_ip_address
    }
  }
}

resource "azurerm_subnet_route_table_association" "spoke_app_udr" {
  subnet_id      = azurerm_subnet.spoke_app.id
  route_table_id = azurerm_route_table.spoke_udr.id
}

resource "azurerm_subnet_route_table_association" "spoke_db_udr" {
  subnet_id      = azurerm_subnet.spoke_db.id
  route_table_id = azurerm_route_table.spoke_udr.id
}

# ==============================================================================
# NETWORK SECURITY GROUPS (ZERO-TRUST COMPLIANCE)
# ==============================================================================
resource "azurerm_network_security_group" "nsg_app" {
  name                = "nsg-workload-app-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags

  security_rule {
    name                       = "allow-https-inbound-internal"
    priority                   = 200
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = "VirtualNetwork"
    destination_address_prefix = var.spoke_app_subnet_cidr
  }

  security_rule {
    name                       = "deny-all-direct-internet-inbound"
    priority                   = 4096
    direction                  = "Inbound"
    access                     = "Deny"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "Internet"
    destination_address_prefix = "*"
  }
}

resource "azurerm_subnet_network_security_group_association" "app_nsg_assoc" {
  subnet_id                 = azurerm_subnet.spoke_app.id
  network_security_group_id = azurerm_network_security_group.nsg_app.id
}

resource "azurerm_network_security_group" "nsg_db" {
  name                = "nsg-workload-db-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags

  security_rule {
    name                       = "allow-db-from-app-only"
    priority                   = 200
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_ranges    = ["1433", "5432", "3306"]
    source_address_prefix      = var.spoke_app_subnet_cidr
    destination_address_prefix = var.spoke_db_subnet_cidr
  }

  security_rule {
    name                       = "deny-all-inbound-default"
    priority                   = 4096
    direction                  = "Inbound"
    access                     = "Deny"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_subnet_network_security_group_association" "db_nsg_assoc" {
  subnet_id                 = azurerm_subnet.spoke_db.id
  network_security_group_id = azurerm_network_security_group.nsg_db.id
}

# ==============================================================================
# PRIVATE DNS ZONES
# ==============================================================================
resource "azurerm_private_dns_zone" "vault_dns" {
  name                = "privatelink.vaultcore.azure.net"
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

resource "azurerm_private_dns_zone_virtual_network_link" "vault_dns_hub_link" {
  name                = "link-dns-vault-hub"
  private_dns_zone_id = azurerm_private_dns_zone.vault_dns.id
  virtual_network_id  = azurerm_virtual_network.hub.id
}

resource "azurerm_private_dns_zone_virtual_network_link" "vault_dns_spoke_link" {
  name                = "link-dns-vault-spoke"
  private_dns_zone_id = azurerm_private_dns_zone.vault_dns.id
  virtual_network_id  = azurerm_virtual_network.spoke.id
}
