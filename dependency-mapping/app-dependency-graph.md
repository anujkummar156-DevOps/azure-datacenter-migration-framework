# Application Dependency Mapping Standard

Zero-surprise wave grouping requires mapping all **north-south** and **east-west** socket dependencies before scheduling cutover.

```mermaid
graph TD
    Users["External Users"] --> AppGW["Azure Application Gateway WAF v2"]
    AppGW --> Web["Web Tier (Port 443)"]
    Web --> API["Core API Tier (Port 8443)"]
    API --> SQL["Core SQL Cluster (Port 1433)"]
    API --> Redis["Session Cache (Port 6380)"]
    API --> AD["Active Directory / Kerberos (Port 88, 389, 636)"]
```

## Mandatory Pre-Wave Checks
- Capture 14 days of TCP connection telemetry via Azure Migrate Dependency Analysis (Agentless / MMA / AMA).
- Flag cross-wave chatty dependencies (< 5ms latency sensitive) and co-locate them in the same migration wave.
- Document all hardcoded IP references for DNS migration prior to cutover.
