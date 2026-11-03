<div align="center">

# ⚡ AZURE ENTERPRISE CLOUD PLATFORM & LANDING ZONE
### *Production-Grade Terraform Architecture with 3D Zero-Trust Multi-Region Infrastructure*

[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.5.0-844FBA?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Azure](https://img.shields.io/badge/Azure-Cloud_Adoption_Framework-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://azure.microsoft.com/)
[![Zero Trust](https://img.shields.io/badge/Security-Zero_Trust_Baseline-critical?style=for-the-badge&logo=shield&logoColor=white)](https://learn.microsoft.com/en-us/security/zero-trust/)
[![Compliance](https://img.shields.io/badge/Compliance-CIS_Benchmark_v2-2ea44f?style=for-the-badge&logo=checkmarx&logoColor=white)](https://www.cisecurity.org/)
[![License](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](LICENSE)

<br/>

<p align="center">
  <b>Designed &amp; Architected by <a href="https://github.com/shubhamarora4000-cloud">Shubham Arora</a></b>
</p>

---

### 🌐 3D ISOMETRIC ENTERPRISE CLOUD ARCHITECTURE
<p align="center">
  <img src="assets/architecture-3d.svg" alt="Azure Enterprise 3D Isometric Architecture Diagram" width="100%"/>
</p>

</div>

---

## 📌 Executive Architecture Summary

This repository delivers an **Enterprise-Scale Azure Landing Zone** engineered strictly following the **Microsoft Cloud Adoption Framework (CAF)** and the **Azure Well-Architected Framework**. It provisions an end-to-end mission-critical cloud platform orchestrated with reusable modular Terraform code.

### 🏛️ 7 Core Enterprise Pillars Implemented

```
                               ┌────────────────────────────────────────────────────────┐
                               │       ENTERPRISE AZURE LANDING ZONE ORCHESTRATOR       │
                               └───────────────────────────┬────────────────────────────┘
                                                           │
        ┌───────────────────┬───────────────────┬──────────┴────────┬───────────────────┬───────────────────┐
        ▼                   ▼                   ▼                   ▼                   ▼                   ▼
 ┌──────────────┐    ┌──────────────┐    ┌──────────────┐    ┌──────────────┐    ┌──────────────┐    ┌──────────────┐
 │  NETWORKING  │    │   SECURITY   │    │  DISASTER    │    │  MONITORING  │    │  POLICIES &  │    │  GOVERNANCE  │
 │  HUB & SPOKE │    │  ZERO-TRUST  │    │   RECOVERY   │    │ OBSERVABILITY│    │  COMPLIANCE  │    │   & BACKUP   │
 └──────────────┘    └──────────────┘    └──────────────┘    └──────────────┘    └──────────────┘    └──────────────┘
```

| Pillar | Focus Area | Technologies & Services Deployed |
| :--- | :--- | :--- |
| **1. Networking** | Perimeter Defense & Segmentation | Hub & Spoke VNet, Azure Firewall Standard/Premium (IDPS), Azure Bastion, NSGs, UDRs, Private DNS |
| **2. Security** | Zero-Trust & SIEM | Key Vault (RBAC + Purge Protection), CMK 4096-bit Encryption, Defender for Cloud, Sentinel |
| **3. Disaster Recovery** | Business Continuity (BCDR) | Azure Site Recovery (ASR 15m RPO), RA-GRS Storage, Azure Traffic Manager multi-region failover |
| **4. Monitoring** | Real-time Observability | Central Log Analytics (90d retention), Application Insights, CloudOps Action Groups, Metric Alerts |
| **5. Policies & Compliance** | Automated Governance Guards | CIS Benchmark v2.0, NIST SP 800-53, Deny Public IPs, Enforce TLS 1.2+, Mandatory Tagging |
| **6. Governance & FinOps** | Resource Integrity & Budgets | Management Group Hierarchy (CAF), Resource Locks (`CanNotDelete`), Monthly Tiered Budgets |
| **7. Backup & Retention** | Data Resilience | Recovery Services Vault, Grandfather-Father-Son (GFS) VM Backup, File Share Backup Policy |

---

## 💎 Deep Dive: The 7 Enterprise Pillars

<details open>
<summary><b>1. 🌐 Networking & Perimeter Defense (Hub &amp; Spoke)</b></summary>
<br/>

- **Hub Virtual Network (`10.100.0.0/16`)**:
  - `AzureFirewallSubnet` (`10.100.1.0/26`): Houses Azure Firewall with dedicated public IP and Availability Zones `1, 2, 3`.
  - `AzureBastionSubnet` (`10.100.2.0/26`): Azure Bastion Host for secure RDP/SSH tunnel without public IP exposure.
  - `GatewaySubnet` (`10.100.3.0/27`): Reserved for VPN Gateway or ExpressRoute circuit failover.
  - `snet-shared-services` (`10.100.4.0/24`): Shared domain controllers, monitoring sidecars, and deployment agents.
- **Spoke Workload Virtual Network (`10.101.0.0/16`)**:
  - `snet-workload-app` (`10.101.1.0/24`): Application and compute tier.
  - `snet-workload-db` (`10.101.2.0/24`): Database tier with isolated network ACLs.
  - `snet-private-endpoints` (`10.101.3.0/24`): Dedicated subnet for PaaS private endpoints.
- **Traffic Routing & Security**:
  - **Bi-directional VNet Peering** linking Hub and Spoke with forwarded traffic allowed.
  - **User-Defined Routes (UDRs)** forcing all spoke outbound traffic (`0.0.0.0/0`) through Azure Firewall's private IP.
  - **Zero-Trust NSGs** restricting ingress strictly to internal tiers and completely blocking direct internet ingress.
  - **Private DNS Zones** (`privatelink.vaultcore.azure.net`) linked to both VNets for private resolution.
</details>

<details open>
<summary><b>2. 🛡️ Zero-Trust Security, CMK &amp; SIEM/SOAR</b></summary>
<br/>

- **Azure Key Vault**:
  - Role-Based Access Control (Azure RBAC) authorization enabled.
  - Soft-delete enabled with a 90-day retention window.
  - Purge protection strictly enforced to protect against ransomware tampering.
  - Network ACLs default to `Deny` with bypass allowed only for trusted Azure services.
- **Envelope Encryption**:
  - 4096-bit RSA Customer-Managed Key (CMK) generated for storage and disk encryption sets.
- **Managed Identities**:
  - User-Assigned Managed Identity (`uami-workload-prod`) assigned least-privilege `Key Vault Secrets User` role.
- **Microsoft Defender for Cloud**:
  - Standard enterprise tier enabled across Virtual Machines, Storage Accounts, and Key Vaults.
  - Automated security contacts configured for high-severity alert notifications.
- **Microsoft Sentinel**:
  - SIEM/SOAR solution onboarded onto the central Log Analytics Workspace.
</details>

<details open>
<summary><b>3. ⚡ Disaster Recovery &amp; Business Continuity (BCDR)</b></summary>
<br/>

- **Multi-Region Architecture**:
  - Primary Region: `East US`
  - Secondary Paired DR Region: `Central US`
- **Azure Site Recovery (ASR)**:
  - Geo-Redundant Recovery Services Vault deployed in the secondary region.
  - Primary and secondary replication fabrics and protection containers mapped automatically.
  - Enterprise Replication Policy configured with **15-minute crash-consistent snapshot frequency** and 24-hour recovery point retention.
- **Geo-Redundant Storage (RA-GRS)**:
  - Primary and secondary read-access blob endpoints with blob versioning and 30-day soft-delete protection.
- **Azure Traffic Manager**:
  - Global DNS failover with `Priority` routing method and automated 30s HTTPS health probing.
</details>

<details open>
<summary><b>4. 📊 Centralized Observability &amp; Monitoring Pipeline</b></summary>
<br/>

- **Log Analytics Workspace**:
  - Configured with 90-day retention and a 10 GB/day ingestion quota cap to eliminate surprise bills.
- **Application Insights**:
  - Workspace-based Application Insights instance providing distributed tracing, dependency maps, and live metrics.
- **Azure Monitor Action Group**:
  - Configured with Common Alert Schema for instantaneous alert delivery to CloudOps teams via email and webhook.
</details>

<details open>
<summary><b>5. 📜 Enterprise Policies &amp; Compliance Enforcement</b></summary>
<br/>

- **CIS Microsoft Azure Foundations Benchmark Compliance**:
  - Custom policy definition and assignment denying direct public IP allocation on Virtual Machine network interfaces.
  - Custom policy definition enforcing minimum TLS 1.2+ across all storage and endpoints.
- **Resource Tagging Enforcement**:
  - Mandatory tag policies ensuring every resource group and resource contains `Environment`, `Owner`, `Project`, `CostCenter`, and `ManagedBy`.
</details>

<details open>
<summary><b>6. 🏛️ Cloud Governance, FinOps &amp; Resource Locks</b></summary>
<br/>

- **Management Group Hierarchy**:
  - Modular enterprise hierarchy separating `Platform` (Management, Connectivity, Identity) from `Landing Zones` (Workloads).
- **Resource Locks**:
  - Optional `CanNotDelete` management lock protecting critical production infrastructure from accidental deletion.
- **FinOps Spending Budget**:
  - Azure Consumption Budget with tiered automated escalation notifications at **50%**, **75%**, **90%**, and **100% (Forecasted)** thresholds.
</details>

<details open>
<summary><b>7. 💾 Backup &amp; Data Resilience (GFS Schema)</b></summary>
<br/>

- **Recovery Services Vault**:
  - Storage replication set to `GeoRedundant` with Cross-Region Restore (CRR) enabled.
- **Grandfather-Father-Son (GFS) Backup Policy**:
  - **Daily Backups**: Executed at 23:00 UTC with 30-day retention.
  - **Weekly Retention**: 12 weeks of Sunday backups.
  - **Monthly Retention**: 12 months of first-Sunday backups.
  - **Yearly Retention**: 5 years of annual archive backups.
  - **Instant Restore**: 5-day snapshot retention.
  - **Azure File Share Policy**: Daily 22:00 UTC snapshot with 30-day retention.
</details>

---

## 📂 Repository Directory Layout

```
.
├── assets/
│   └── architecture-3d.svg             # 3D Isometric visual architecture diagram
├── modules/
│   ├── networking/                     # Hub & Spoke, Firewall, Bastion, UDR, NSG
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── security/                       # Key Vault, CMK, Managed Identity, Defender, Sentinel
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── disaster_recovery/              # ASR, Replication Policy, RA-GRS, Traffic Manager
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── monitoring/                     # Log Analytics, App Insights, Action Groups
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── policies_compliance/            # Azure Policy definitions & CIS compliance
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── governance/                     # FinOps Budgets, Management Groups, Resource Locks
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── backup/                         # Recovery Services Vault, GFS VM Backup Policies
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── .github/
│   └── workflows/
│       ├── terraform-ci.yml            # CI workflow for linting, formatting & validation
│       └── security-scan.yml           # DevSecOps Trivy CIS & vulnerability scan
├── versions.tf                         # Provider constraints & backend definition
├── variables.tf                        # Root input variables & feature toggles
├── main.tf                             # Master orchestrator joining all 7 modules
├── outputs.tf                          # Enterprise summary outputs
├── terraform.tfvars.example            # Sample environment parameters
└── README.md                           # Documentation & 3D presentation
```

---

## 🚀 Quickstart Deployment Guide

### 1. Prerequisites
- **Terraform CLI** `>= 1.5.0` installed ([Install Guide](https://developer.hashicorp.com/terraform/install))
- **Azure CLI** `>= 2.50.0` installed ([Install Guide](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli))
- Active Azure Subscription with `Owner` or `Contributor` role

### 2. Authenticate to Azure
```bash
az login
az account set --subscription "<YOUR_SUBSCRIPTION_ID>"
```

### 3. Initialize & Validate
```bash
# Clone the repository
git clone https://github.com/shubhamarora4000-cloud/terraform-azure-labs.git
cd terraform-azure-labs

# Initialize Terraform modules and providers
terraform init

# Validate configuration syntax
terraform validate
```

### 4. Review the Deployment Plan
```bash
terraform plan -out=tfplan
```

### 5. Provision the Infrastructure
```bash
terraform apply tfplan
```

---

## 🛡️ DevSecOps & CI/CD Pipeline

This repository includes automated GitHub Actions workflows:

1. **`terraform-ci.yml`**:
   - `terraform fmt -check`: Guarantees standard HashiCorp formatting.
   - `terraform init -backend=false`: Installs plugins in ephemeral runner.
   - `terraform validate`: Verifies configuration consistency and schema validity.
2. **`security-scan.yml`**:
   - Runs **Aqua Security Trivy** to audit all Terraform code against CIS Azure Benchmarks.
   - Publishes SARIF reports directly into GitHub's Security code-scanning alerts tab.

---

## 👤 Author & Architecture Inquiries

<table align="center">
  <tr>
    <td align="center">
      <img src="https://avatars.githubusercontent.com/u/154772183?v=4" width="120px;" style="border-radius:50%;" alt="Shubham Arora"/><br />
      <b>Shubham Arora</b><br />
      <sub>Cloud Solutions Architect &amp; DevOps Specialist</sub><br />
      <a href="https://github.com/shubhamarora4000-cloud">GitHub Profile</a> •
      <a href="mailto:shubhamarora4000@gmail.com">Contact Email</a>
    </td>
  </tr>
</table>

---

<div align="center">
  <sub>Built with ❤️ for Cloud Excellence • Licensed under the MIT License</sub>
</div>
