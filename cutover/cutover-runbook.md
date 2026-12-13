# Production Cutover Runbook

| Phase | Timeline | Action | Owner | Exit Criteria |
| :--- | :--- | :--- | :--- | :--- |
| **Pre-Flight** | T-24h | Verify replication RPO < 5 min; lower DNS TTL to 60s | Migration Lead | Green health in Azure Migrate |
| **Quiesce** | T-00:30 | Put source apps into maintenance mode; flush DB buffers | App & DBA Lead | Zero active write transactions |
| **Final Delta** | T-00:15 | Trigger final delta sync and shut down source VMs cleanly | Infra Engineer | Source VMs powered off |
| **Cutover** | T+00:00 | Execute Azure Migrate planned failover; attach static/private IPs | Cloud Architect | Target VMs booted in Prod Spoke |
| **DNS & WAF** | T+00:20 | Update Private DNS & Azure Front Door/AppGW backends | Network Lead | End-to-end TLS 200 OK |
| **Go / No-Go** | T+01:30 | Business sign-off on smoke tests & transaction parity | CAB / App Owner | Formal Go sign-off |
