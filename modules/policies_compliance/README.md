# 📜 Enterprise Policies & Compliance Module

## Overview
This module provisions automated Azure Policy guardrails ensuring all provisioned cloud resources comply with the CIS Microsoft Azure Foundations Benchmark and enterprise Zero-Trust rules.

### Guardrails Enforced
- **Zero-Trust Network Perimeter (`deny-public-ip-nic`)**:
  - Automatically audits/denies creation of direct public IP attachments on Virtual Machine network interfaces.
- **Data in Transit Encryption (`enforce-tls12-min`)**:
  - Audits/enforces minimum TLS 1.2 on storage accounts and API endpoints.

## Inputs

| Name | Description | Type | Default | Required |
| :--- | :--- | :--- | :--- | :---: |
| `scope_id` | Resource Group or Subscription ID scope for assignments | `string` | n/a | yes |
| `environment` | Deployment tier | `string` | n/a | yes |
| `allowed_locations` | Approved Azure regions | `list(string)` | `[...]` | no |
| `mandatory_tags` | Required tags | `list(string)` | `[...]` | no |

## Outputs

| Name | Description |
| :--- | :--- |
| `deny_public_ip_policy_id` | Resource ID of the public IP deny policy definition |
| `enforce_tls12_policy_id` | Resource ID of the TLS 1.2 policy definition |
| `deny_public_ip_assignment_id` | Resource ID of the policy assignment |
