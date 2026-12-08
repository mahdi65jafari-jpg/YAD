# Audit Trail and Activity Logging Policy v1

## Status
Approved policy. This document records implementation requirements only; it does not mean audit logging has been implemented or activated.

## Core principles
- Maintain a tamper-resistant, append-only audit trail for security-sensitive and financially significant events.
- Ordinary users, including the CEO, must not be able to edit or delete audit records through the application.
- Corrections to business records must be made through authorized compensating or reversal entries; the original event remains visible.
- Restrict audit-log administration and access to specifically authorized personnel. Any exceptional administrative access must itself be logged.
- Protect audit records from unauthorized access, alteration, deletion, and disclosure.

## Events to record
- Successful and failed authentication, logout, session expiry, account lockout, and session revocation.
- MFA enrollment, reset, recovery, and security-setting changes.
- Creation, modification, submission, approval, rejection, cancellation, and reversal of transactions.
- Payment requests, purchase requests, CEO decisions, and changes to approved payment details.
- Changes to users, roles, permissions, account status, and access grants.
- Creation, modification, archival, and access to sensitive contracts, invoices, and financial attachments where appropriate.
- Bank imports, reconciliation actions, data exports, and integration activity.
- Configuration changes, privileged administrative actions, and deployment/release events.

## Required audit fields
Each event should record, as applicable:
- Unique event identifier and event type.
- Actor user ID and role; identify system/service actors separately.
- Timestamp in UTC using synchronized server time.
- Target record type and identifier.
- Action outcome and reason or approval/rejection note where provided.
- Correlation/request identifier and source session.
- Relevant before/after values or a safe change summary, avoiding unnecessary sensitive data.
- For approvals, the exact version/hash or immutable reference of the approved business record and its material details.

## Integrity, privacy, and retention
- Store audit records separately from ordinary editable business data, with restricted write permissions.
- Use append-only controls and integrity verification (for example, cryptographic chaining or signed checkpoints) appropriate to the deployment.
- Encrypt audit data in transit and at rest; manage keys separately from application secrets.
- Never log passwords, MFA secrets, recovery codes, API keys, or full payment-card/bank credentials.
- Define retention periods with legal/accounting requirements before production launch; prevent premature deletion and document approved disposal.
- Include audit data in encrypted backups and test restoration and integrity verification.
- Alert on suspicious patterns, repeated failures, privileged changes, attempted log tampering, and audit pipeline failures.

## Access and review
- Provide read-only audit views and filtered search for authorized reviewers.
- Separate application administration from audit review where practical.
- Review privileged activity and high-risk financial events periodically.
- Export audit evidence only through authorized, logged processes.

## Implementation and verification
- Enforce audit creation on the backend so users cannot bypass it through the interface or API.
- Ensure audit events are durable and reliably recorded for critical financial actions; fail safely if required audit recording is unavailable.
- Test completeness, ordering, access restrictions, tamper detection, backup/restore, and alerting before production launch.
- This policy does not itself configure logging, storage, alerts, or retention jobs.
