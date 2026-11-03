# 📊 Centralized Observability & Monitoring Module

## Overview
This module provisions an enterprise observability pipeline providing centralized log aggregation, application performance monitoring (APM), and automated alerting.

### Architecture Highlights
- **Central Log Analytics Workspace**:
  - `PerGB2018` pricing model.
  - 90-day retention window complying with enterprise audit requirements.
  - 10 GB/day daily ingestion cap to prevent unexpected cloud expenditure.
- **Application Insights**:
  - Workspace-based mode linked to the central Log Analytics Workspace.
  - Distributed tracing, dependency mapping, and live metrics.
- **CloudOps Action Group**:
  - Configured with Common Alert Schema for standardized webhook and email delivery.

## Inputs

| Name | Description | Type | Default | Required |
| :--- | :--- | :--- | :--- | :---: |
| `resource_group_name` | Resource Group name | `string` | n/a | yes |
| `location` | Azure region | `string` | n/a | yes |
| `environment` | Deployment tier | `string` | n/a | yes |
| `retention_in_days` | Log retention period in days | `number` | `90` | no |
| `daily_quota_gb` | Daily ingestion quota limit in GB | `number` | `10` | no |
| `action_group_email` | Alert notification email | `string` | `"cloudops@..."` | no |

## Outputs

| Name | Description |
| :--- | :--- |
| `log_analytics_workspace_id` | Resource ID of Log Analytics Workspace |
| `log_analytics_workspace_name` | Name of Log Analytics Workspace |
| `log_analytics_workspace_customer_id` | Workspace GUID for agent configurations |
| `application_insights_id` | Resource ID of Application Insights |
| `action_group_id` | Resource ID of CloudOps Action Group |
