# Bank Data Entry Requirements v1

## Status
Approved requirement for the YAD foundation branch. This records the intended data-entry methods; no bank connection or import workflow has been implemented.

## Decision
Support three methods for bringing bank and cash activity into YAD:

1. Manual transaction entry by authorized finance users.
2. Controlled Excel file import.
3. Potential future direct bank integration, only where technically available, legally permitted, and supported by the relevant bank.

## 1. Manual entry
- Authorized finance users can record receipts, payments, and account-to-account transfers.
- Each entry includes transaction date, account, amount in IRR, direction/type, counterparty where known, description, reference number where available, and supporting documents where applicable.
- Project allocations may split a single transaction across multiple projects and general company overhead.
- The system validates that allocation totals equal the transaction amount before the transaction can be finalized.
- Payment requests remain subject to CEO final approval before execution; recording a bank movement is not itself payment approval.

## 2. Excel import
- Provide a documented import template with required columns, accepted date and amount formats, and examples.
- Validate file structure, account mapping, dates, amounts, duplicate candidates, and required fields before importing.
- Show a preview and validation report before the user confirms import.
- Reject invalid rows with clear reasons while preserving a downloadable or viewable error report.
- Use duplicate detection based on available bank references and transaction attributes; flag uncertain matches for review rather than silently discarding them.
- Record who imported the file, when, the source filename, and the import batch identifier.
- Imported records remain traceable to their source batch and are subject to the same allocation, approval, and audit rules as manually entered records.

## 3. Future direct bank integration
- Treat direct integration as a later phase, not a launch dependency.
- Proceed only when the bank provides an authorized API or other approved integration method and the company has the required permissions.
- Never collect or store internet-banking passwords or bypass bank security controls.
- Use least-privilege credentials, secure secret storage, encrypted transport, monitoring, and revocation procedures.
- Reconcile imported bank activity against YAD records and flag unmatched or duplicate transactions for human review.
- Do not claim real-time connectivity unless the bank integration actually supports it.

## Reconciliation and controls
- Maintain a distinction between imported bank statement lines and finalized YAD financial transactions where review is required.
- Provide matching and reconciliation workflows by account and statement period.
- Preserve original source data and an audit trail; corrections must not erase the import history.
- Internal transfers between company accounts must not be counted as revenue or expense.
- Bank account balances and transaction histories must show their last updated/reconciled timestamp.
- Access to import, reconciliation, and account data is controlled by backend role permissions.

## Scope
The first release includes manual entry and controlled Excel import. Direct bank integration is deferred pending feasibility, authorization, and bank support.
