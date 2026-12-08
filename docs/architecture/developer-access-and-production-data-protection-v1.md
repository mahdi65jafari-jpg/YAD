# YAD Developer Access and Production Data Protection Policy v1

## Status
Approved security requirement. This document records the policy; production accounts, permissions, and infrastructure controls have not yet been configured.

## Core rule
Developers must not have routine access to live financial data or unrestricted production database access. Access is granted only when necessary, for a specific approved task, and for a limited period.

## Environment separation
- Development and test environments must use synthetic or safely anonymized data.
- Development and staging credentials, databases, file storage, and secrets must be separate from production.
- Staging must not connect to production databases, storage, or live integrations.
- Production secrets must never be stored in source code, GitHub issues, pull requests, or developer devices.

## Production access
- The CEO/project owner authorizes any exceptional production access.
- Access must specify the person, purpose, scope, and expiry time.
- Use an individually assigned account, MFA, least-privilege permissions, and secure approved access methods.
- Prefer supervised, read-only access or sanitized diagnostic exports where these meet the task.
- Direct database changes by developers are prohibited unless separately approved, documented, backed up, and performed through a controlled change procedure.
- Revoke temporary access immediately when the task ends or authorization expires.

## Financial data and confidentiality
- Developers must not copy customer, supplier, employee, bank, payment, contract, or other confidential production data to personal devices or external services.
- Any approved diagnostic extract must be minimized, masked where possible, encrypted, access-controlled, and deleted when no longer needed.
- Production data must not be used to train or prompt external AI services unless the company has explicitly approved the service, data handling, and legal basis.

## Audit and monitoring
- Log production access, authentication events, data exports, privileged actions, and permission changes.
- Alert the authorized administrators to unusual or unauthorized access.
- Review privileged accounts and access logs periodically and after personnel changes or security incidents.
- Disable access promptly when a developer leaves the project or no longer needs access.

## Implementation requirements
Before production launch, configure separate identities and environments, MFA, role-based access, privileged-access approval, secure secret management, audit logging, export controls, and an access-revocation procedure. Verify the controls in the actual hosting and GitHub platforms; this policy document alone does not enforce them.
