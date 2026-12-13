# Azure Readiness & 6R Assessment Rubric

## Readiness Criteria
1. **OS & Kernel Compatibility**: Supported Windows Server (2016+) or Linux distro (Ubuntu 20.04+, RHEL 8+, SLES 15+) with Azure VM Agent support.
2. **Boot & Disk Type**: UEFI/BIOS verified, dynamic VHDX converted to fixed VHD / Managed Disks, no >4TB single OS disk.
3. **Performance Right-Sizing**: Size target Azure VM SKU using P95 CPU & Memory utilization over 30 days (not raw peak allocation).
4. **Compliance & Licensing**: Evaluate Azure Hybrid Benefit (AHB) for Windows/SQL and Reserved Instances (1-yr / 3-yr) for steady-state Tier-0/1 workloads.

## 6R Decision Matrix
| Pattern | When to Apply | Target Azure Service |
| :--- | :--- | :--- |
| **Rehost** | Tight cutover timeline, COTS/legacy apps | Azure Virtual Machines (ASR / Azure Migrate) |
| **Replatform** | Minimal code changes, managed runtime gains | Azure App Service, AKS, Azure SQL MI |
| **Refactor** | High-growth cloud-native roadmap | Azure Container Apps, Functions, Cosmos DB |
| **Retire** | Decommissioned or duplicate apps (>15% typical) | Archive cold data to Blob Archive |
| **Retain** | Mainframe / hardware-locked workloads | Hybrid connectivity via ExpressRoute |
