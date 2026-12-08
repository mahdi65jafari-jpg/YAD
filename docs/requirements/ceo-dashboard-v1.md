# CEO Dashboard Requirements v1

## Status
Approved initial dashboard scope for the YAD foundation branch. This document records requirements only; the dashboard has not yet been implemented.

## Purpose
Provide the CEO with a consolidated, current view of company liquidity, pending decisions, obligations, and project-level cash movements.

## Dashboard sections

### 1. Cash and bank balances
- Show balances for all registered company bank accounts and cash accounts.
- Show a consolidated total and allow drill-down by account.
- Display the as-of date/time and indicate balances that have not yet been reconciled.
- Support project-level views without treating a shared bank account as belonging to only one project.

### 2. Cash inflows and outflows
- Summarize receipts and payments for selectable periods.
- Distinguish actual cash movement from accounting profit and from internal transfers between company accounts.
- Allow filtering by account, project, transaction category, and date range.

### 3. 90-day liquidity forecast
- Present a rolling daily or weekly forecast for the next 90 days.
- Include opening available cash, expected receipts, planned payments, and projected closing cash.
- Clearly distinguish confirmed items from estimates and assumptions.
- Highlight projected shortfalls and the dates on which they may occur.
- Allow drill-down to the underlying receivables, payables, and planned transactions.

### 4. Payments awaiting CEO decision
- Show payment requests awaiting final CEO approval.
- Display amount, payee, requested payment date, purpose, project allocation, requester, and supporting-document availability.
- Provide access to the full request and its audit/approval history.
- Only the CEO can approve or reject; all decisions are enforced and recorded by the backend.

### 5. Debts and receivables
- Show overdue and upcoming payables and receivables.
- Group by due-date range and counterparty.
- Display amount, due date, status, and related project where applicable.
- Provide alerts for overdue and approaching due dates.

### 6. Project cash position
- Show cash inflows and outflows allocated to each project.
- Support one shared bank account with transaction-level allocation across multiple projects and company overhead.
- Separate project cash flow from project profitability.
- Do not infer project ownership shares or profit-sharing percentages from cash allocations.

### 7. Daily CEO report
- Provide a concise daily summary of opening/closing cash position, receipts, payments, pending approvals, overdue obligations, forecast risks, and material project movements.
- Identify the reporting period and data freshness.
- Explain material changes with links to underlying records; do not generate unsupported conclusions.

## Common controls and data quality
- Apply role-based access on the backend; the CEO dashboard is not a substitute for API authorization.
- Show timestamps, reporting currency (IRR), and clear status labels.
- Support filters and drill-downs without exposing records outside the user's permissions.
- Flag missing allocations, unreconciled balances, incomplete records, and stale data.
- Preserve auditability for all underlying financial records.
- Internal transfers between company accounts are excluded from revenue and expense totals.

## Initial release priorities
1. Cash and bank balances.
2. Pending CEO payment approvals.
3. Receivables and payables with due-date alerts.
4. 90-day liquidity forecast.
5. Project cash position.
6. Daily CEO report.

## Open design details
Exact dashboard layout, chart types, alert thresholds, refresh frequency, and the forecast methodology will be specified during UX and functional design. The forecast must clearly label assumptions and must not present estimates as confirmed cash.
