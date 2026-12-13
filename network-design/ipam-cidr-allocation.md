# IPAM & Non-Overlapping CIDR Allocation

| Segment | CIDR Block | Purpose |
| :--- | :--- | :--- |
| **On-Premises DC** | `172.16.0.0/12` | Legacy corporate & data center subnets |
| **Azure Hub VNet** | `10.100.0.0/16` | Firewall, GatewaySubnet, Bastion, Shared DNS |
| **Prod Workload Spoke** | `10.110.0.0/16` | Migrated Tier-0 / Tier-1 workloads |
| **Non-Prod Spoke** | `10.120.0.0/16` | Pilot / Dev / UAT migration waves |
| **DR Region Hub** | `10.200.0.0/16` | Geo-redundant failover hub |
