# Purchase Request and Approval Workflow Requirements — v1

## 1. Purpose
YAD shall manage purchase requests through a controlled workflow. Every purchase, regardless of amount, must receive the CEO's explicit final approval before YAD treats it as authorized for ordering or commitment.

## 2. Purchase request creation
An authorized employee or manager may create a purchase request containing:
- Unique request number and creation date
- Requesting employee and department / project
- Business purpose and justification
- Item or service description, technical specification, quantity and unit
- Required delivery date and delivery location
- Proposed supplier, if known
- Quotations and comparison details, where available
- Estimated total cost, currency, taxes, freight and other charges
- Proposed project allocation or company overhead classification
- Related budget line, project and supporting documents
- Priority and requested-by date

A request may be saved as a draft before submission.

## 3. Review and workflow
The standard workflow shall be:
1. Employee / authorized requester submits the purchase request.
2. Finance Manager reviews completeness, budget availability, supplier details, quotation comparison, project allocation and cash-flow impact.
3. Finance Manager may return the request for correction or add a recommendation; this review is not final authorization.
4. CEO reviews the full request and explicitly approves or rejects it, or returns it for revision.
5. Only after CEO approval may the request proceed to purchase order / supplier commitment, subject to the approved scope and conditions.

## 4. Mandatory CEO approval
- CEO approval is mandatory for every purchase, with no minimum amount threshold or automatic amount-based exemption.
- No employee, Finance Manager or other role may override or substitute for the CEO's final approval.
- A purchase request, quotation, budget allocation or Finance Manager review alone does not constitute authorization to buy.
- The system must prevent a purchase order or purchase commitment from being marked authorized unless the required CEO approval is recorded.
- Any change to supplier, quantity, specification, price, currency, delivery terms, project allocation or other material condition after approval must be resubmitted for CEO approval.
- The approval record must identify the CEO account, decision, timestamp, approved amount and conditions, and retain the audit history.
- Rejection and return-for-revision decisions must include a reason.

## 5. Budget and liquidity checks
Before presenting a request for CEO decision, YAD should show:
- Approved project budget and available balance
- Existing commitments and realized costs
- Expected payment schedule and due dates
- Current cash position and 90-day forecast impact
- Project / overhead allocation
- Any budget overrun or cash shortfall warning

A warning must not silently approve or reject a request. The CEO must see the relevant information before deciding.

## 6. Purchase orders and receipt
After approval, the system may generate a purchase order linked to the approved request and supplier. The order must preserve approved terms. Record partial or full delivery, quantity received, quality issues, supplier invoice and supporting documents. Differences from the approved request must be flagged and routed for review and, where material, renewed CEO approval.

## 7. Separation from payment approval
Purchase authorization and payment authorization are separate controls:
- CEO approval of a purchase request authorizes the specified purchase commitment only.
- Each payment remains subject to the separate payment workflow and mandatory final CEO approval.
- A purchase approval must never automatically release a payment.

## 8. Statuses and audit
Support statuses such as Draft, Submitted, Under Finance Review, Returned, Awaiting CEO Decision, CEO Approved, CEO Rejected, Ordered, Partially Received, Received, Cancelled and Closed.
Record all submissions, reviews, comments, decisions, edits, re-submissions and status changes in the audit log. Posted financial transactions must not be deleted to hide a purchase history.

## 9. First-release scope
The first release shall include request creation, supporting attachments, finance review, mandatory CEO decision for every purchase, status tracking, budget and cash-flow visibility, approved purchase order generation or export, delivery tracking and audit history. Supplier portal automation and electronic signatures may be added later.
