# 🏛️ Cloud Governance & FinOps Module

## Overview
This module provisions enterprise governance frameworks, Cloud Adoption Framework (CAF) Management Group hierarchies, resource protection locks, and automated FinOps budget controls.

### Architecture Highlights
- **Management Groups Hierarchy**:
  - `Enterprise-Root` separating `Platform` (Management, Connectivity, Identity) from `Landing-Zones` (Workloads).
- **Resource Protection Locks**:
  - `CanNotDelete` lock on critical resource groups to eliminate accidental deletion of production data.
- **FinOps Spending Budget**:
  - Monthly budget limit with tiered escalation alert thresholds at **50%**, **75%**, **90%**, and **100% (Forecasted)**.

## Inputs

| Name | Description | Type | Default | Required |
| :--- | :--- | :--- | :--- | :---: |
| `resource_group_name` | Resource Group name | `string` | n/a | yes |
| `resource_group_id` | Resource Group resource ID | `string` | n/a | yes |
| `environment` | Deployment tier | `string` | n/a | yes |
| `monthly_budget_amount` | Monthly spending limit in USD | `number` | `1000` | no |
| `budget_notification_emails` | List of notification emails | `list(string)` | `[...]` | no |
| `enable_resource_locks` | Apply CanNotDelete lock | `bool` | `false` | no |

## Outputs

| Name | Description |
| :--- | :--- |
| `budget_id` | Resource ID of the Consumption Budget |
| `resource_lock_id` | Resource ID of the Management Lock if enabled |
