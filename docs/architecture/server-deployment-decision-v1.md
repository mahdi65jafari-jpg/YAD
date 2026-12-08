# Server Deployment Decision v1

## Status
Approved as the target deployment approach for YAD. This is an architecture decision only; no server has been purchased, provisioned, or configured.

## Approved approach
- Run the production YAD system on a dedicated server hosted in an Iranian data center.
- Keep encrypted backups in a separate, independent location/provider from the production server.
- Maintain scheduled backups and periodically test restoration.
- Separate production and test environments.
- Restrict administrative access, require strong authentication and MFA, use firewall rules, HTTPS, security updates, monitoring, and audit logging.
- Store secrets and encryption keys outside the source repository and protect access to them.
- Define backup frequency, retention, recovery objectives, provider, server capacity, and exact data-center location before procurement.

## Architecture boundaries
- The production application uses the approved Django REST backend, React/TypeScript web frontend, React Native mobile apps, and PostgreSQL database.
- Mobile and web clients communicate with the backend over authenticated HTTPS APIs; they do not connect directly to PostgreSQL.
- Backups must be encrypted before leaving the production environment. Backup access must be separately restricted and tested.
- Rahkar remains the formal accounting system; YAD integration follows the approved controlled exchange strategy.

## Procurement gate
Before buying or provisioning infrastructure, compare Iranian data-center providers for availability, network quality, support, physical security, backup options, data-center resilience, contract terms, and total cost. Confirm legal, operational, and cross-border backup constraints before selecting any external backup location.

## Explicit non-decisions
This document does not select a provider, server specification, operating system image, backup vendor, exact backup geography, budget, or recovery-time target. Those require separate review and approval.
