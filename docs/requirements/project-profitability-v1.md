# Project Profitability and Costing Requirements — v1

## 1. Purpose
YAD shall calculate project profitability separately from cash movement, so management can see both the project's economic performance and its available cash position.

## 2. Financial measures
For each project, reports shall distinguish:
- Cash receipts: money actually received
- Cash payments: money actually paid
- Recognized project income: income earned/recognized under the applicable accounting policy, whether collected or not
- Actual incurred costs: costs attributable to the project, whether paid or unpaid
- Committed costs: approved purchase orders, contracts, or other obligations not yet fully incurred
- Receivables: recognized amounts due from customers or other parties
- Payables: incurred amounts due to suppliers or other parties

Committed costs must be displayed separately from incurred costs and must not be added to actual expenses until they are incurred. Reports may show an additional forecast view that includes expected committed costs.

## 3. Profitability calculation
Subject to the accounting policy configured for YAD:
- Project gross result = recognized project income minus recognized project costs.
- Net project result = project gross result minus directly attributable project expenses and allocated overhead, where applicable.
- Unpaid recognized income remains part of project profitability and is also shown as a receivable.
- Incurred but unpaid costs remain part of project profitability and are also shown as a payable.
- Cash receipts and payments affect project cash position, not profitability a second time.

YAD shall label preliminary management estimates separately from finalized accounting figures imported or reconciled with Rahkar.

## 4. Committed cost and forecast view
For each project, the system shall capture commitments with:
- Supplier or counterparty
- Contract / purchase order reference
- Commitment date and expected due date
- Total approved commitment
- Amount already incurred
- Remaining commitment
- Status (draft, approved, partially fulfilled, fulfilled, cancelled)

The forecast view may calculate expected remaining project cost using approved commitments, while keeping these values separate from incurred costs.

## 5. Revenue and cost records
Income and cost records should support:
- Project reference
- Counterparty
- Description and category
- Document reference and attachment
- Recognition date and due date
- Gross amount, tax fields if applicable, and currency (IRR in first release)
- Amount paid/received and outstanding balance
- Status and approval/audit history

## 6. Overhead allocation
Company overhead shall remain separately visible. If management later chooses to allocate overhead to projects for net-result reporting, the allocation method must be explicitly configured, documented, and auditable. No overhead allocation method or partner profit-sharing ratio is assumed by default.

## 7. Reconciliation and controls
- Reports shall reconcile recognized income/cost balances with receivables/payables and cash movements.
- A single income or cost item must not be counted again when its receivable/payable is settled.
- Adjustments and reversals must preserve the original record and audit history.
- Users shall be able to compare budget, incurred cost, remaining commitment, recognized income, and cash position.
- Where data is incomplete, the system shall label the result as provisional and identify missing inputs.

## 8. First-release scope
The first release shall support manual entry and Excel import of income, incurred costs, commitments, receivables, payables, and payment/receipt settlements; project profitability and cash reports; and Excel export. The formal accounting treatment must be aligned with the company's accountant and Rahkar configuration before production use.
