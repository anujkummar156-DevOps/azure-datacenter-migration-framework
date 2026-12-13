# Migration Wave Execution Plan

## Wave Sequencing Principles
- **No Big-Bang Cutovers**: Decompose data center workloads into bounded application groups.
- **Test Migrations First**: Every production wave requires a successful isolated test failover into an isolated bubble VNet at least 7 days prior to cutover.
- **Freeze Window**: Application code freeze starts T-48h before cutover; schema changes freeze T-72h.

## Wave Schedule
- **Wave 0 (Foundation)**: Landing Zone, AD DS replica DCs, Private DNS, ExpressRoute BGP validation.
- **Wave 1 (Pilot)**: Low-risk internal tooling and Dev/QA workloads (validate ASR replication throughput).
- **Wave 2 (Business Apps)**: Customer-facing web & microservices behind Application Gateway WAF.
- **Wave 3 (Core Stateful)**: ERP, Core SQL Server Always On / Azure SQL MI, and batch integration engines.
