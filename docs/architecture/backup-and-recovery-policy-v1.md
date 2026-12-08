# Backup and Recovery Policy v1

## Status
Approved baseline policy for YAD. This is a documented requirement; backup jobs are not yet configured or running.

## Schedule
- Database backups every 4 hours.
- One full backup every night.
- Retain daily backup points for 30 days.
- Retain monthly backup points for 12 months.

## Security and storage
- Encrypt backups before transfer to off-server storage.
- Store backups in an independent infrastructure/provider from production.
- Restrict backup access separately from ordinary application access.
- Keep encryption keys and recovery credentials outside the Git repository and separate from the backup files.
- Use secure transport and record backup job outcomes.

## Verification and recovery
- Test restoration at least monthly in an isolated environment.
- Record restore test date, backup source, result, duration, and any corrective action.
- Alert designated administrators on backup failure, missed schedule, or insufficient storage.
- Define and approve recovery point objective (RPO) and recovery time objective (RTO) before production launch.

## Important limitations
- RAID 1 protects against a single local disk failure but is not a backup.
- A successful backup job does not prove that data can be restored; restoration tests are mandatory.
- Final implementation must account for database consistency, uploaded documents, configuration, retention rules, provider terms, and applicable legal/data-location requirements.

## Implementation gate
Before launch, configure and test automated backups, encryption, access controls, retention, alerting, and a complete restore procedure. No backup service is claimed to be active by this document.
