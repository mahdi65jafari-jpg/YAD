# Rahkar Integration Strategy v1

## Status
Approved architecture decision for the YAD foundation branch. This records the integration approach; no live integration has been implemented or tested.

## Decision
YAD and Rahkar will have complementary responsibilities:

- **YAD** is the operational management layer for company liquidity, cash-flow forecasting, payment requests and approvals, project cash allocations, receivables/payables monitoring, document workflows, and management reporting.
- **Rahkar** remains the company's accounting software and accounting record system.

The first release will exchange data through controlled, documented Excel templates and import/export workflows. Direct integration may be evaluated later after reviewing Rahkar's official technical documentation and available supported interfaces.

## First-release data exchange
- Define and version controlled templates for relevant master data and financial records.
- Validate file structure, account mappings, dates, amounts, counterparties, references, and duplicate candidates before import.
- Provide preview and validation reports before committing imported data.
- Preserve source filename, import batch, user, timestamp, and row-level processing outcomes.
- Provide export files from YAD in an agreed format for authorized entry or import into Rahkar.
- Require finance-team review and reconciliation between YAD and Rahkar; do not assume that a successful file export means Rahkar has accepted or posted the data.
- Keep a clear record of which system originated each record and its synchronization/reconciliation status.

## System-of-record boundaries
- Rahkar remains authoritative for formal accounting entries and accounting reports unless the company later approves a documented change.
- YAD is authoritative for its own operational workflows, CEO payment approvals, project cash allocations, cash forecasts, and management dashboards.
- A YAD payment approval is an internal authorization; it is not proof that a bank payment was executed or that an accounting voucher was posted.
- Actual bank movement, YAD operational records, and Rahkar accounting vouchers must be distinguishable and reconcilable.

## Future direct integration
Direct integration is deferred until:
1. Official Rahkar API, database, or integration documentation is obtained and reviewed.
2. The vendor-supported and contractually permitted integration method is confirmed.
3. Data ownership, identifiers, mappings, and synchronization direction are documented.
4. Backup, rollback, error handling, duplicate prevention, access controls, and audit requirements are tested.
5. A non-production test environment is available and the finance team approves reconciliation results.

YAD must not write directly to Rahkar's production database or reverse-engineer unsupported database behavior. Any future direct integration must use an officially supported interface or a separately approved, safely tested method.

## Reconciliation controls
- Reconcile totals and record counts by account and accounting period.
- Flag missing, duplicated, rejected, or mismatched records for review.
- Preserve original files and import/export batch history according to the retention policy.
- Never silently overwrite posted records; corrections must be traceable.
- Restrict exports and imports to authorized users and log each operation.

## Scope
The first release uses controlled Excel exchange. Direct API or database integration is a later feasibility project and is not included in the current implementation commitment.
