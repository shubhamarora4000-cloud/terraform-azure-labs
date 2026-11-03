# 🌐 Enterprise Networking Module (Hub-and-Spoke Topology)

## Overview
This module provisions an enterprise-grade **Hub-and-Spoke Virtual Network topology** strictly adhering to the Microsoft Cloud Adoption Framework (CAF) and CIS Microsoft Azure Foundations Benchmark.

### Architecture Highlights
- **Hub Virtual Network (`10.100.0.0/16`)**:
  - `AzureFirewallSubnet` (`/26`): Hosts high-availability Azure Firewall with Availability Zones (1, 2, 3).
  - `AzureBastionSubnet` (`/26`): Hosts Azure Bastion for secure RDP/SSH tunnel without internet-facing public IPs.
  - `GatewaySubnet` (`/27`): Reserved for ExpressRoute or VPN Gateway.
  - `snet-shared-services` (`/24`): Domain controllers, shared CI/CD runners, and monitoring agents.
- **Spoke Workload Virtual Network (`10.101.0.0/16`)**:
  - `snet-workload-app` (`/24`): Application tier.
  - `snet-workload-db` (`/24`): Database tier with zero-trust isolation.
  - `snet-private-endpoints` (`/24`): PaaS Private Endpoints.
- **Security & Routing**:
  - Bi-directional VNet peering with forwarded traffic enabled.
  - Route Table (UDR) force-tunneling default internet egress (`0.0.0.0/0`) through Azure Firewall's private IP.
  - CIS-compliant Network Security Groups (NSGs) denying direct inbound traffic from the internet.
  - Private DNS Zones linked across both VNets.

## Inputs

| Name | Description | Type | Default | Required |
| :--- | :--- | :--- | :--- | :---: |
| `resource_group_name` | Resource Group where networking resources reside | `string` | n/a | yes |
| `location` | Target Azure region | `string` | n/a | yes |
| `environment` | Environment identifier (prod, dev, staging) | `string` | n/a | yes |
| `hub_vnet_address_space` | Hub VNet address space | `list(string)` | `["10.100.0.0/16"]` | no |
| `spoke_vnet_address_space` | Spoke VNet address space | `list(string)` | `["10.101.0.0/16"]` | no |
| `enable_firewall` | Enable Azure Firewall deployment | `bool` | `true` | no |
| `firewall_sku_tier` | Azure Firewall SKU (Standard or Premium) | `string` | `"Standard"` | no |
| `enable_bastion` | Enable Azure Bastion Host deployment | `bool` | `true` | no |
| `tags` | Resource tags map | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| :--- | :--- |
| `hub_vnet_id` | Resource ID of the Hub VNet |
| `hub_vnet_name` | Name of the Hub VNet |
| `spoke_vnet_id` | Resource ID of the Spoke VNet |
| `firewall_private_ip` | Private IP of Azure Firewall for UDR next-hop routing |
| `bastion_host_id` | Resource ID of Azure Bastion Host |
| `spoke_app_subnet_id` | Resource ID of Spoke Application subnet |
| `spoke_db_subnet_id` | Resource ID of Spoke Database subnet |
| `vault_private_dns_zone_id` | Resource ID of the Key Vault Private DNS Zone |
