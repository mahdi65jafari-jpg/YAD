# YAD Implementation Roadmap (v1)

## Status
Approved implementation sequence for the YAD MVP. This is a delivery plan only; it does not mean coding, deployment, or production setup has begun.

## Delivery principles
- Work on branch `foundation/project-structure`; do not merge to `main` without explicit CEO approval.
- Deliver in small, reviewable increments with documented decisions and acceptance tests.
- Keep development, test/staging, and production isolated.
- Use synthetic or anonymized data in development and testing.
- Preserve the approved security, audit, backup, access-control, and CEO payment-approval policies.
- Do not connect directly to or write into the Rahkar production database.
- No production launch until security, backup restoration, reconciliation, and user-acceptance checks pass.

## Phase 1 — Finalize data foundation and accounting structure
### Work
- Finalize company and project account structure, account types, and account codes.
- Define opening balances and the controlled process for loading them.
- Finalize database entities, relationships, constraints, and indexes.
- Specify transaction lifecycle, multi-project allocation, company overhead, reversals, and internal transfers.
- Define debt/receivable records, due dates, and document metadata.
- Map operational records to Rahkar exports without replacing Rahkar's formal accounting role.
### Exit criteria
- CEO-approved chart of accounts and opening-balance template.
- Reviewed database schema and data dictionary.
- Approved transaction and allocation rules with examples.
- Test cases cover transfers, reversals, split allocations, and reconciliation.

## Phase 2 — Build backend foundation and identity
### Work
- Create Django and Django REST Framework project structure.
- Configure PostgreSQL migrations and environment-specific settings.
- Implement individual user accounts, roles, authentication, sessions, and MFA policy.
- Implement backend authorization and append-only audit events.
- Add automated tests, API documentation, dependency checks, and secret scanning.
### Exit criteria
- Authentication and role tests pass.
- Unauthorized access tests fail safely.
- Audit events are recorded for critical actions.
- No production secrets or real financial data are present in source control.

## Phase 3 — Build core finance workflows and web dashboard
### Work
- Implement cash/bank accounts, receipts, payments, and internal transfers.
- Implement multi-project allocations and company overhead.
- Implement payment requests, finance review, and mandatory CEO final approval.
- Implement debts, receivables, due-date tracking, and document attachments.
- Build CEO dashboard, 90-day cash forecast, project cash summaries, and operational reports.
- Implement controlled Excel import/export and reconciliation.
### Exit criteria
- Financial totals reconcile to source transactions and allocations.
- Internal transfers do not inflate income or expenses.
- No payment can bypass CEO approval.
- Forecast values expose their underlying records and assumptions.
- Web workflows pass role-based acceptance tests.

## Phase 4 — Build independent iOS and Android applications
### Work
- Build React Native + TypeScript apps for iOS and Android.
- Connect only through authenticated Django APIs.
- Implement Persian RTL interface, secure sign-in, biometric convenience unlock, and device/session management.
- Implement CEO dashboard, payment review/approval, project and debt summaries, and document access.
- Add safe push notifications without sensitive financial payloads.
### Exit criteria
- Critical workflows work on supported iOS and Android devices.
- Backend permissions are enforced consistently across web and mobile.
- Payment approvals require an online authenticated session.
- Device revocation and logout clear permitted local sensitive cache.
- Mobile security acceptance tests pass.

## Phase 5 — Security validation, user acceptance, and controlled launch
### Work
- Deploy isolated staging and production environments using approved infrastructure policies.
- Validate encrypted backups and complete restore tests.
- Run security review, vulnerability/dependency checks, access-control tests, and audit review.
- Test data import, opening balances, account reconciliation, and Rahkar mapping with approved sample data.
- Conduct CEO, Finance Manager, and Employee acceptance testing.
- Train users, document operational procedures, and prepare incident/rollback plans.
- Launch in a controlled manner after explicit authorization.
### Exit criteria
- CEO signs off on acceptance tests and opening balances.
- Backup restore and disaster recovery evidence is recorded.
- Critical security findings are resolved or formally accepted with documented mitigation.
- Monitoring, alerting, support ownership, and rollback procedure are ready.
- Production release is explicitly approved.

## Cross-phase controls
- Every phase has a named owner, deliverables, test evidence, and approval gate before proceeding.
- Changes to scope, security controls, or financial rules require documented review.
- Production access remains restricted and time-limited under the approved access policy.
- AI features, advanced CRM, inventory, full sales/invoicing, direct bank feeds, and automated Rahkar API integration remain outside MVP unless separately approved.

## Immediate next action
Begin Phase 1 by preparing the detailed operational chart of accounts and opening-balance template for CEO review. No balances should be loaded until the account structure and source records are approved.
