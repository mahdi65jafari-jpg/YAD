# Initial Server Capacity v1

## Status
Approved initial sizing assumption: fewer than 10 concurrent users in year one. This is a planning baseline, not a purchase order or verified provider configuration.

## Proposed starting specification
- CPU: 4 dedicated vCPU/cores minimum
- Memory: 16 GB ECC RAM where supported by the selected server platform
- Storage: 2 x 1 TB enterprise NVMe SSD, mirrored (RAID 1)
- Network: 1 Gbps port, subject to provider bandwidth and traffic policy
- OS: Ubuntu Server LTS
- Database: PostgreSQL

## Design requirements
- Confirm that CPU and RAM can be upgraded without replacing the whole server, or document the migration path if the provider cannot hot-upgrade.
- Use RAID 1 for local disk fault tolerance; RAID is not a backup.
- Maintain separate encrypted off-server backups and test restores.
- Monitor CPU, memory, disk capacity, I/O, network, application errors, and database health.
- Keep production and test environments separated. Do not place an unisolated test workload on production resources.
- Size storage after estimating document volume, database growth, retention, and backup requirements.

## Reassessment triggers
Review capacity when concurrent users grow beyond the initial assumption, resource utilization remains high, response times degrade, or storage/backup growth exceeds forecasts.

## Procurement caveat
Before purchase, compare provider-specific CPU guarantees, ECC availability, NVMe endurance, RAID implementation, bandwidth limits, backup options, SLA, support, upgrade options, and total cost. The final specification may change after workload and provider validation.
