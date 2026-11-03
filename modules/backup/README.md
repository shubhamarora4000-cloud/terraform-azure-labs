# 💾 Enterprise Backup & Data Resilience Module

## Overview
This module provisions a resilient Azure Recovery Services Vault with Cross-Region Restore (CRR) and a Grandfather-Father-Son (GFS) backup lifecycle policy.

### Retention Schedule (GFS)
- **Daily Operational Backups**: Taken at 23:00 UTC with 30-day retention.
- **Weekly Retention**: 12 weeks of Sunday backups.
- **Monthly Retention**: 12 months of first-Sunday backups.
- **Yearly Archive**: 5 years of annual archive backups.
- **Instant Restore**: 5-day snapshot retention for instant operational rollback.
- **File Share Backups**: Daily 22:00 UTC snapshot policy.

## Inputs

| Name | Description | Type | Default | Required |
| :--- | :--- | :--- | :--- | :---: |
| `resource_group_name` | Resource Group name | `string` | n/a | yes |
| `location` | Azure region | `string` | n/a | yes |
| `environment` | Deployment tier | `string` | n/a | yes |
| `vault_name` | Custom vault name override | `string` | `""` | no |
| `timezone` | Backup schedule timezone | `string` | `"UTC"` | no |

## Outputs

| Name | Description |
| :--- | :--- |
| `backup_vault_id` | Resource ID of the Recovery Services Vault |
| `backup_vault_name` | Name of the Recovery Services Vault |
| `vm_backup_policy_id` | Resource ID of the GFS VM backup policy |
| `fileshare_backup_policy_id` | Resource ID of the File Share backup policy |
