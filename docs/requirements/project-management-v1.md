# Project Management Requirements — v1

## 1. Purpose
YAD shall maintain a central registry of company projects and provide project-level visibility into budgets, receipts, payments, costs, cash position, and profitability.

## 2. Project master record
Each project shall have:
- Unique project code
- Project name and description
- Project manager (optional until assigned)
- Start date and planned end date
- Actual completion date (when applicable)
- Status (planned, active, paused, completed, cancelled)
- Approved budget and approval reference
- Notes and supporting documents

## 3. Project financial view
For each project, YAD shall report:
- Approved budget
- Actual costs and expenses
- Receipts and incoming cash
- Payments and outgoing cash
- Outstanding receivables and payables
- Current project cash position
- Project income, costs, and profit/loss where the required accounting data is available
- Budget variance (actual costs versus approved budget)

## 4. Shared accounts and transaction allocation
A company bank or cash account may be used by multiple projects. Each transaction shall therefore support allocation to:
- One project
- Multiple projects, using explicit allocation amounts
- Company overhead / unallocated corporate activity

The sum of allocations must equal the transaction amount before final posting. Allocation records must retain their project references and audit history.

An allocation is an operational accounting classification only. It must not be interpreted as a project's ownership percentage, partner share, or profit-distribution ratio.

## 5. Company overhead
Expenses that do not belong to a specific project shall be recorded separately as company overhead. Reports shall distinguish project costs from general company expenses.

## 6. Cash position versus profitability
YAD shall show cash position and project profitability as separate measures:
- Cash position reflects actual cash receipts and payments allocated to the project.
- Profitability reflects recognized project income and costs, including items that may not yet have been paid or received.

The dashboard must not treat cash balance as profit, or profit as available cash.

## 7. Controls and audit
- Project creation and changes to approved budgets shall be permission-controlled.
- Financial transactions shall follow the company payment approval workflow; every payment requires final CEO approval.
- Posted transactions shall not be physically deleted. Corrections must use reversal or adjustment records with an audit trail.
- Project reports shall support date filtering and export to Excel.

## 8. First-release scope
The first release shall support manual project setup, IRR-denominated budgets and transactions, transaction allocation across projects, company overhead, and project-level cash and financial summaries. More advanced project costing and automated integrations may be added in later releases.
