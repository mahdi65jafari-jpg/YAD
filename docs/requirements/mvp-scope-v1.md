# YAD MVP Scope (v1)

## Status
Approved initial release scope. This document defines the first usable release and separates it from later enhancements. It is a scope decision, not evidence that the software has been implemented.

## 1. Product surfaces
- Web application for desktop and mobile browsers.
- Independent iOS and Android applications, sharing the same backend and authorization rules.
- Persian user interface with right-to-left layout.
- One shared YAD backend and PostgreSQL database; mobile clients access data only through authenticated APIs.

## 2. MVP modules

### 2.1 CEO dashboard
- Consolidated cash and bank balances.
- Cash inflows and outflows for selected periods.
- 90-day cash-flow forecast based on entered and scheduled transactions.
- Pending payment approvals.
- Due debts and receivables.
- Project-level cash position.
- Clear distinction between cash position and accounting profit.

### 2.2 Accounts and cash transactions
- Register company cash and bank accounts.
- Record receipts, payments, and transfers between company accounts.
- Support IRR (Rial) as the initial operational currency.
- Manual transaction entry and controlled Excel import.
- Reconcile imported and manually entered records.
- Internal transfers are not treated as income or expense.
- Posted transactions are not physically deleted; corrections use reversal/adjustment records with audit history.

### 2.3 Project management and allocation
- Create and manage projects with code, name, manager, dates, and status.
- Allocate a single transaction across one or more projects and/or company overhead.
- Require allocation totals to equal the transaction amount before final posting.
- Show receipts, payments, cash position, and basic profitability indicators by project.
- Do not infer project ownership shares or profit-sharing percentages from cash allocations.

### 2.4 Payment requests and approvals
- Employees and finance staff can prepare payment requests according to role permissions.
- Finance Manager reviews and prepares requests.
- CEO has final approval or rejection authority for every payment, regardless of amount.
- No payment is marked as approved or executed solely by an AI assistant.
- Preserve approval history and the exact transaction/request version approved.
- Require an online authenticated session for approval; no offline approval.

### 2.5 Debts and receivables
- Record payable and receivable items, counterparties, amounts, due dates, and status.
- Link relevant items to projects and supporting documents where applicable.
- Provide due-date alerts and outstanding-balance summaries.

### 2.6 Users, roles, and audit
- Three initial roles: CEO, Finance Manager, Employee.
- Individual user accounts; no shared accounts.
- Enforce authorization on the backend.
- Record important financial, approval, user, import, and security events in an append-only audit trail.
- Apply the approved authentication, session, encryption, and access-security policies.

### 2.7 Documents
- Attach and retrieve supporting documents for payment requests, transactions, debts, and projects.
- Store document metadata and access history.
- Apply role-based access controls.

### 2.8 Excel exchange
- Import bank/transaction data using controlled templates with preview, validation, duplicate checks, and error reporting.
- Export permitted operational reports.
- Excel exchange does not replace the authoritative YAD database.

## 3. Initial integration boundary
- Rahkar remains the formal accounting system.
- MVP uses controlled Excel exchange and/or manual entry with Rahkar.
- No direct writes to the Rahkar production database.
- Official API integration may be considered later only after documentation and safe testing.

## 4. Explicitly deferred beyond MVP
- AI finance assistant and automated narrative CEO reports.
- Advanced supplier/customer CRM and quotation comparison.
- Full purchasing, procurement, and purchase-order workflow beyond the payment-request needs.
- Full inventory and warehouse operations.
- Full sales, invoicing, and delivery workflow.
- Direct bank connectivity and automatic bank feeds.
- Automated Rahkar API integration.
- Advanced analytics, forecasting models, and complex budgeting.
- Advanced mobile offline features; sensitive financial actions remain online-only.

## 5. MVP acceptance principles
- A user can sign in and see only data permitted by their role.
- CEO can review and decide on every payment request.
- Transactions can be entered, allocated, imported, searched, and reconciled with an audit trail.
- A transaction can be allocated across multiple projects and overhead without being counted multiple times.
- Internal account transfers do not distort income/expense or project profitability.
- Dashboard balances and 90-day forecast can be traced to underlying records and assumptions.
- Debts and receivables show due dates and outstanding status.
- Documents are access-controlled and linked to relevant records.
- Critical workflows are tested on web, iOS, and Android before production launch.

## 6. Dependencies and open decisions
- Final operational chart of accounts and opening balances.
- Detailed 90-day forecast rules and treatment of uncertain/estimated cash flows.
- Exact Excel import templates and reconciliation rules.
- Document storage capacity, retention, and backup sizing.
- User roster and initial role assignments.
- Rahkar export formats and accountant-approved mapping.
- Detailed MVP delivery milestones and acceptance test cases.
