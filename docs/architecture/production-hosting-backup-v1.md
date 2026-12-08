# Production Hosting and Backup Decision v1

## Status
Approved as the target deployment approach. Provider and server specifications remain to be selected.

## Decision
Host the primary YAD production environment in a reputable data center in Iran. Maintain a separate, encrypted backup copy in an independent location, with separate access credentials and failure domains.

## Target environment
- Ubuntu Server LTS, as selected in the server-platform decision.
- Dedicated production server or isolated dedicated environment with documented resource limits.
- Separate development, test/staging, and production environments.
- PostgreSQL database; application services exposed only through the required HTTPS reverse-proxy/API entry points.
- Restrictive firewall rules; administrative access limited to authorized operators and secured management channels.
- TLS for external connections; secrets and encryption keys kept outside the Git repository.
- Monitoring for availability, disk capacity, database health, failed logins, and backup jobs.

## Backup and recovery requirements
1. Back up the PostgreSQL database and required uploaded documents.
2. Encrypt backups before transfer and storage.
3. Keep backup storage separate from the primary server and use separate credentials/permissions.
4. Define retention periods, backup frequency, recovery point objective (RPO), and recovery time objective (RTO) before production launch.
5. Automate backup success/failure alerts.
6. Perform and document periodic restore tests; a backup is not considered reliable until restoration has been tested.
7. Protect encryption keys separately and restrict access to named authorized administrators.
8. Do not rely on GitHub as a backup for production financial data or uploaded business documents.

## Operational safeguards
- No production credentials, database passwords, private keys, or backup keys in source control.
- Apply security updates under a controlled maintenance process.
- Log administrative access and production changes.
- Require a tested recovery procedure before onboarding live financial transactions.
- Review applicable legal, contractual, and data-location requirements before selecting the backup location or provider.

## Scope note
This is an approved architecture direction, not a server purchase, deployment, or live backup configuration. Data-center provider, server sizing, backup location, RPO/RTO, and operating costs must be evaluated and approved separately.
