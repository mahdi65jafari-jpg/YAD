# Supplier and Customer Management Requirements — v1

## 1. Purpose
YAD shall maintain a central register of suppliers, customers, contractors and other business counterparties, with a consolidated view of their commercial and financial history.

## 2. Counterparty records
Each counterparty record shall support:
- Unique internal code
- Legal / business name and display name
- Counterparty type: supplier, customer, contractor, service provider, or other
- Ability to assign more than one type to the same party
- National/company registration identifiers where applicable
- Address, city and country
- Main phone, email and website
- Contact persons, their roles and contact details
- Notes, tags and active/inactive status
- Creation and last-update timestamps

## 3. Commercial terms
Where applicable, record:
- Standard payment terms and agreed credit period
- Preferred payment method
- Contract references and validity dates
- Delivery terms and delivery locations
- Currency and pricing basis
- Guarantees, warranties and other agreed conditions

## 4. Financial profile
The counterparty profile shall show, based on YAD records and reconciled accounting data:
- Total purchases and sales
- Paid and received amounts
- Outstanding payables and receivables
- Overdue balances and aging
- Upcoming due dates
- Linked invoices, contracts and transactions
- Statement of account for a selected period

Balances must be traceable to underlying records. Opening balances and imported balances must be identified by source and effective date. YAD must distinguish operational records from formal accounting balances maintained in Rahkar until reconciliation rules are agreed.

## 5. Quotations and price comparison
- Store supplier quotations with date, item/service, specification, quantity, unit, unit price, currency, taxes, delivery cost, delivery time, validity and payment terms.
- Preserve historical quotations; do not overwrite older offers.
- Compare offers on a normalized basis where sufficient data exists, including delivery and other landed costs.
- Link a quotation to the relevant project, purchase request, order or supplier.
- Show the quotation date and validity so users do not mistake expired prices for current offers.

## 6. Performance history
Allow authorized users to record and review objective performance indicators such as delivery timeliness, quality issues, fulfillment rate, responsiveness and dispute history. Support notes and supporting documents. Any rating must show its basis and should not be presented as an independently verified fact.

## 7. Search, reports and access
Users with permission can search and filter by name, type, project, contact details, status, outstanding balance and overdue status. Export of permitted records to Excel shall be supported.
Sensitive information, including bank details and legal identifiers, shall be restricted by role. Changes to counterparty details and financial terms must be recorded in the audit log.

## 8. First-release scope
The first release shall include the counterparty register, multiple counterparty types, contacts, commercial terms, financial summaries, transaction/document links, quotation history, search and Excel export, role-based access and audit history. Automated supplier scoring, external credit checks and integrations with external supplier databases are later-phase features.
