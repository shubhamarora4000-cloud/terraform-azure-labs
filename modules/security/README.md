# 🛡️ Enterprise Security, CMK & SIEM Module

## Overview
This module provisions a hardened Zero-Trust security foundation including Azure Key Vault with RBAC authorization, customer-managed envelope encryption (CMK), Microsoft Defender for Cloud plans, and Microsoft Sentinel SIEM integration.

### Architecture Highlights
- **Azure Key Vault**:
  - Purge protection and 90-day soft-delete retention strictly enforced against ransomware.
  - Azure RBAC authorization enabled.
  - Default network ACL action `Deny`, allowing bypass only for trusted Microsoft services.
- **Customer-Managed Key (CMK)**:
  - 4096-bit RSA encryption key for envelope disk encryption and storage immutability.
- **User-Assigned Managed Identity**:
  - Bound to least-privilege role (`Key Vault Secrets User`).
- **Microsoft Defender for Cloud**:
  - Standard enterprise tier enabled across Virtual Machines, Storage Accounts, and Key Vaults.
- **Microsoft Sentinel**:
  - SIEM/SOAR security analytics solution onboarded onto central Log Analytics.

## Inputs

| Name | Description | Type | Default | Required |
| :--- | :--- | :--- | :--- | :---: |
| `resource_group_name` | Resource Group name for security resources | `string` | n/a | yes |
| `location` | Azure region | `string` | n/a | yes |
| `environment` | Deployment tier | `string` | n/a | yes |
| `key_vault_name` | Globally unique Key Vault name | `string` | n/a | yes |
| `log_analytics_workspace_id` | Workspace ID for Sentinel onboarding | `string` | `""` | no |
| `enable_defender` | Enable Microsoft Defender for Cloud | `bool` | `true` | no |
| `enable_sentinel` | Enable Microsoft Sentinel solution | `bool` | `true` | no |
| `allowed_subnet_ids` | Subnet IDs allowed in Key Vault network ACLs | `list(string)` | `[]` | no |
| `security_contact_email` | Alert notification email for Defender | `string` | `"security-ops@..."` | no |

## Outputs

| Name | Description |
| :--- | :--- |
| `key_vault_id` | Resource ID of the Key Vault |
| `key_vault_uri` | Key Vault Vault URI endpoint |
| `cmk_key_id` | Resource ID of the Customer-Managed Key |
| `workload_identity_id` | Resource ID of User Assigned Managed Identity |
| `workload_identity_principal_id` | Principal ID for RBAC role assignments |
