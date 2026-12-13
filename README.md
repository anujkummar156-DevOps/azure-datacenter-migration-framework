<div align="center">

![Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![Azure Migrate](https://img.shields.io/badge/Azure_Migrate-Wave_Based-00BCF2?style=for-the-badge&logo=microsoftazure&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-1.9+-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![PowerShell](https://img.shields.io/badge/PowerShell-Automation-5391FE?style=for-the-badge&logo=powershell&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-10B981?style=for-the-badge)

# Enterprise On-Premises Data Center to Azure Migration Framework

**Wave-driven Cloud Adoption Framework (CAF) migration blueprint covering discovery, dependency mapping, Azure Landing Zone provisioning, network cutover, rollback governance, and post-migration SRE validation.**

</div>

---

## Architecture & Migration Lifecycle

```mermaid
flowchart LR
    A["1. Discovery (RVTools / Azure Migrate)"] --> B["2. Dependency Mapping (Service Map)"]
    B --> C["3. Readiness & TCO Assessment"]
    C --> D["4. Azure Landing Zone (Terraform)"]
    D --> E["5. Hub-Spoke & ExpressRoute Design"]
    E --> F["6. Migration Waves (Pilot ->Prod)"]
    F --> G["7. Cutover & DNS Switch"]
    G --> H["8. Post-Migration Validation"]
    G -. "Rollback Triggered" .-> R["9. Controlled Failback & Recovery"]
```

---

## Repository Structure

```text
azure-datacenter-migration-framework/
├── README.md
├── .gitignore
├── discovery/
│   ├── server-inventory-schema.json
│   └── collect-onprem-inventory.ps1
├── assessment/
│   ├── azure-readiness-rubric.md
│   └── sku-rightsizing-matrix.csv.example
├── dependency-mapping/
│   ├── app-dependency-graph.md
│   └── port-dependency-audit.kql
├── azure-landing-zone/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── terraform.tfvars.example
├── network-design/
│   ├── hybrid-connectivity.tf
│   └── ipam-cidr-allocation.md
├── migration-waves/
│   └── wave-execution-plan.md
├── cutover/
│   └── cutover-runbook.md
├── rollback/
│   └── rollback-decision-matrix.md
└── post-migration-validation/
    └── validate-migrated-workloads.ps1
```

---

## Migration Wave Strategy

| Wave | Target Workload Tier | Strategy (6R) | Target Window | Validation Gate |
| :--- | :--- | :--- | :--- | :--- |
| **Wave 0** | Shared Services, Identity, DNS | Rehost + Landing Zone | Week 1-2 | ExpressRoute BGP & AD sync healthy |
| **Wave 1** | Non-Prod / Dev / UAT Apps | Rehost / Replatform | Week 3-4 | Zero P1 defects over 72h soak |
| **Wave 2** | Stateless Web & API Tier | Replatform (App Service / AKS) | Week 5-6 | Synthetic probes & WAF 200 OK |
| **Wave 3** | Stateful DB & Core ERP | Rehost + Azure SQL MI | Week 7-8 | RPO < 5 min, checksum parity 100% |

---

## Quick Start

```bash
# 1. Initialize Azure Landing Zone Terraform foundation
cd azure-landing-zone
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan -out=lz.tfplan

# 2. Run on-premises discovery & dependency export (dry-run / inventory mode)
pwsh ../discovery/collect-onprem-inventory.ps1 -Environment "DC-East-01"

# 3. Validate post-cutover workload health
pwsh ../post-migration-validation/validate-migrated-workloads.ps1 -ResourceGroup "rg-prod-migrated-01"
```
