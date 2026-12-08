# YAD Operational Chart of Accounts — Four-Level Draft (v1)

## Status and purpose
Approved design direction: a four-level hierarchy (Group, General Ledger, Subsidiary, Detail). This is an operational chart for YAD's cash, liquidity, project, payable/receivable, and management workflows. Rahkar remains the formal accounting system.

This is a draft structure for CEO and accountant review. It does not authorize loading opening balances or changing Rahkar's chart of accounts.

## 1. Coding hierarchy
| Level | Name | Purpose | Example |
|---|---|---|---|
| 1 | Group | Broad financial class | 1 — Assets |
| 2 | General Ledger | Main account | 11 — Current assets |
| 3 | Subsidiary | More specific account | 1101 — Cash |
| 4 | Detail | Specific operational account | 11010001 — Main office cash |

Proposed code widths: 1 digit / 2 digits / 4 digits / 8 digits. Codes are examples and may be adjusted after mapping to Rahkar.

## 2. Proposed account groups and sample hierarchy

### Group 1 — Assets
- 11 — Current assets
  - 1101 — Cash
    - 11010001 — Main office cash
    - 11010002 — Petty cash (only if separately controlled)
  - 1102 — Bank accounts
    - 11020001 — Bank account 1 (identify bank and account in the account master)
    - 11020002 — Bank account 2
  - 1103 — Checks and cash-in-transit
    - 11030001 — Checks received pending collection
    - 11030002 — Cash in transit
  - 1104 — Receivables
    - 11040001 — Trade receivables
    - 11040002 — Other receivables
    - 11040003 — Employee advances
  - 1105 — Inventory and goods (MVP may track balances only if needed)
    - 11050001 — Goods held for sale / project use
  - 1106 — Prepayments and deposits
    - 11060001 — Supplier advances
    - 11060002 — Rent and service deposits
- 12 — Non-current assets
  - 1201 — Property and equipment
    - 12010001 — Office equipment
    - 12010002 — Vehicles and other equipment
  - 1202 — Long-term deposits and investments
    - 12020001 — Long-term deposits

### Group 2 — Liabilities
- 21 — Current liabilities
  - 2101 — Trade payables
    - 21010001 — Supplier payables
    - 21010002 — Contractor and service-provider payables
  - 2102 — Other payables
    - 21020001 — Employee payables
    - 21020002 — Other accrued payables
  - 2103 — Taxes and statutory obligations
    - 21030001 — Tax and statutory payables
  - 2104 — Short-term borrowings
    - 21040001 — Short-term loans and facilities
- 22 — Non-current liabilities
  - 2201 — Long-term borrowings
    - 22010001 — Long-term loans

### Group 3 — Equity
- 31 — Capital
  - 3101 — Registered / contributed capital
    - 31010001 — Contributed capital
  - 3102 — Retained results and reserves
    - 31020001 — Accumulated results
    - 31020002 — Current-period result (management reference; formal treatment follows Rahkar/accountant)

### Group 4 — Income
- 41 — Operating income
  - 4101 — Sales and service income
    - 41010001 — Goods sales
    - 41010002 — Service income
  - 4102 — Project income
    - 41020001 — Project-related operating income
- 42 — Other income
  - 4201 — Financial and other income
    - 42010001 — Interest and other permitted financial income
    - 42010002 — Other income

### Group 5 — Expenses
- 51 — Direct costs
  - 5101 — Purchase and direct project costs
    - 51010001 — Goods purchases
    - 51010002 — Freight and customs costs
    - 51010003 — Direct contractor costs
    - 51010004 — Other direct project costs
- 52 — Operating expenses
  - 5201 — Payroll and staff costs
    - 52010001 — Salaries and benefits
  - 5202 — Office and administration
    - 52020001 — Rent
    - 52020002 — Utilities and communications
    - 52020003 — Office supplies and services
  - 5203 — Sales and distribution
    - 52030001 — Marketing and distribution costs
  - 5204 — Financial and banking costs
    - 52040001 — Bank fees and charges
  - 5205 — Depreciation and other expenses
    - 52050001 — Depreciation
    - 52050002 — Other operating expenses

## 3. Dimensions kept separate from the account hierarchy
The following are separate dimensions/master records, not extra account-code levels:
- Bank account identity and bank details.
- Project code and project identity.
- Counterparty (supplier, customer, contractor, employee, partner).
- Transaction type, document, cost center, and approval workflow.

A single shared bank account may contain transactions for multiple projects. Each transaction is allocated through transaction allocations to one or more projects and/or company overhead. Do not create a separate ledger account for every project merely to track its cash movement.

## 4. Rules for shared accounts and allocations
- Each real cashbox or bank account has its own detail-level account record and operational bank-account metadata.
- Every transaction records the actual source/destination account.
- Project allocation is recorded separately from the bank/cash account.
- Allocation lines must sum exactly to the transaction amount before final posting.
- Company overhead is an explicit allocation target, not an assumed project.
- Internal transfers between company accounts are transfer transactions, not income or expense.
- A transfer must have linked outgoing and incoming legs and must not be double-counted in cash-flow totals.
- Receivable/payable balances are tracked by counterparty subledger records; do not create a new chart account for every supplier or customer unless the accountant requires it.

## 5. Opening balances and reconciliation
- No opening balances are to be loaded until the CEO and accountant approve the final chart and source documents.
- Opening balances must be dated, sourced, reviewed, and reconciled to bank statements, cash counts, and Rahkar reports as applicable.
- Record opening balances as a controlled opening-balance event with audit history, not as ordinary income or expense.
- Differences must be documented and resolved or explicitly approved before go-live.

## 6. Decisions still requiring review
- Confirm whether the five proposed groups and sample accounts cover YAD's actual operations.
- Confirm exact account names and mapping to the existing Rahkar chart with the accountant.
- Confirm whether inventory and fixed-asset subledgers belong in MVP or are deferred.
- Confirm which bank/cash accounts exist and their approved opening-balance dates.
- Confirm treatment of partner/current accounts and project-specific funding with the accountant; do not infer ownership or profit shares from allocations.
- Confirm tax/statutory accounts and reporting requirements.

## 7. Control principle
The YAD operational chart supports management reporting and liquidity control. It must not be presented as a replacement for statutory bookkeeping, tax accounting, or Rahkar's formal ledger without an explicit migration and accountant-approved reconciliation plan.
