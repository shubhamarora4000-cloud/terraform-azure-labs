# ⚡ Business Continuity & Disaster Recovery (BCDR) Module

## Overview
This module provisions a resilient cross-region disaster recovery architecture linking a Primary Azure region with a Secondary paired DR region.

### Architecture Highlights
- **Azure Site Recovery (ASR)**:
  - Geo-Redundant Recovery Services Vault deployed in secondary paired region.
  - Primary and secondary replication fabrics with automated container mappings.
  - Replication Policy configured with **15-minute crash-consistent snapshot frequency** and 24-hour recovery point retention.
- **Geo-Redundant Storage (RA-GRS)**:
  - Read-Access Geo-Redundant Storage (RA-GRS) with blob versioning, container delete retention (30 days), and immutable storage capabilities.
- **Global Traffic Manager**:
  - Global DNS failover with `Priority` routing method and automated HTTPS health probes every 30 seconds.

## Inputs

| Name | Description | Type | Default | Required |
| :--- | :--- | :--- | :--- | :---: |
| `resource_group_name` | Resource Group name for DR resources | `string` | n/a | yes |
| `primary_location` | Primary production region | `string` | `"eastus"` | no |
| `secondary_location` | Secondary DR paired region | `string` | `"centralus"` | no |
| `environment` | Deployment tier | `string` | n/a | yes |
| `dr_storage_account_name` | Globally unique name for GRS storage account | `string` | n/a | yes |
| `enable_traffic_manager` | Provision Traffic Manager failover profile | `bool` | `true` | no |
| `traffic_manager_dns_name` | DNS prefix for Traffic Manager FQDN | `string` | `"enterprise-dr"`| no |

## Outputs

| Name | Description |
| :--- | :--- |
| `dr_vault_id` | Resource ID of the DR Recovery Services Vault |
| `asr_policy_id` | Resource ID of the ASR replication policy |
| `dr_storage_account_id` | Resource ID of the RA-GRS Storage Account |
| `dr_storage_primary_blob_endpoint` | Primary blob storage URL |
| `dr_storage_secondary_blob_endpoint` | Secondary read-access blob storage URL |
| `traffic_manager_fqdn` | Global DNS FQDN for failover traffic |
