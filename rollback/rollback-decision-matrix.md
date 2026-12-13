# Rollback Decision Matrix

## Immediate Rollback Triggers (Abort before T+90m)
- Data corruption or row-count mismatch on Tier-0 databases.
- Authentication / Kerberos / Entra ID token failure affecting >5% of users.
- P95 API latency > 3x baseline after DNS cutover due to missing hybrid route.
- Critical dependency unreachable across Azure Firewall / NSG after emergency rule check.

## Rollback Execution Steps
1. **Freeze Azure Writes**: Stop Azure application pools immediately to prevent split-brain data divergence.
2. **Revert DNS / Traffic Manager**: Point A/CNAME records back to on-premises VIPs (TTL 60s).
3. **Power On Source VMs**: Boot preserved on-premises source VMs (kept untouched for 14 days post-cutover).
4. **Reconcile Delta**: If partial writes occurred in Azure, export delta logs before traffic restoration.
5. **Post-Incident Review**: Document root cause and reschedule wave after remediation.
