# Sales and Invoicing Requirements — v1

## 1. Purpose
YAD shall support sales quotations, orders, invoices, delivery and collection tracking, linked to customers, projects, inventory and financial records. Formal accounting remains in Rahkar according to the agreed integration strategy.

## 2. Sales documents
Support:
- Sales quotation / pro forma
- Sales order
- Delivery note
- Sales invoice
- Credit note / return document
Each document shall have a unique number, issue date, status, customer, line items, quantities, units, unit prices, discounts, taxes and charges where applicable, total amount, payment terms, due dates, notes and attachments.

## 3. Workflow
- Authorized users create quotations and sales orders.
- Quotations may be revised while preserving version history.
- Conversion from quotation to order and from order to invoice must preserve links and source data.
- Material changes to an approved order must be logged and routed for the required approval.
- Dispatch and delivery should be linked to inventory issue records where stock is involved.
- An invoice must not be treated as proof that cash has been received.
- Cancellation and correction must preserve the original document and audit trail.

## 4. Pricing and project allocation
- Support item/service pricing, customer-specific pricing, discounts and additional charges.
- Support project association and allocation of revenue to the relevant project.
- Where one sale relates to multiple projects, support explicit line-level or allocation-level splits with totals validated.
- Keep project revenue allocation separate from ownership shares or profit-sharing arrangements.
- Preserve price validity dates and historical prices.

## 5. Receivables and collections
For each invoice, track:
- Gross invoice amount and paid amount
- Outstanding balance
- Due date and overdue days
- Partial and full receipts
- Receipt method and linked bank/cash transaction
- Payment references and supporting evidence
- Credit notes, returns and approved adjustments

Collections must be recorded as actual receipts only when funds are received. A sales invoice or order must not automatically increase cash balances. Duplicate receipt prevention and reconciliation are required.

## 6. Inventory and delivery
- Reserve stock for confirmed orders where configured.
- Prevent dispatch beyond available stock by default.
- Record partial and complete deliveries, returns and delivery discrepancies.
- Link goods issue and return movements to the sales document and customer.
- Service-only sales may proceed without inventory movements.

## 7. Reporting
Provide sales by customer, item, project and period; quotation-to-order conversion; invoiced, collected and outstanding amounts; overdue receivables and aging; sales returns and credit notes; gross margin where reliable cost data is available. Reports must distinguish order value, recognized revenue, invoiced value and cash collected.

## 8. Roles, approval and audit
Access shall follow company roles. Employees may prepare sales documents within assigned permissions. Finance Manager reviews financial terms and receivables. Approval rules for discounts, credit limits and exceptional terms must be configurable and documented before implementation. Every change, approval, issue, cancellation and collection record must be auditable.

## 9. First-release scope
Include customer-linked quotations, sales orders, invoices, delivery notes, partial receipts, receivables and overdue alerts, inventory linkage, project revenue allocation, reports, Excel import/export and audit history. E-invoicing authority integrations, customer portal, electronic signatures and automated tax submission are later-phase capabilities subject to applicable law and official interfaces.
