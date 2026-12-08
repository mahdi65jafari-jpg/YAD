# Roles and Access Control Decision v1

## Status
Approved design decision for the YAD foundation branch. This document records the initial role model; it does not mean authentication or authorization has been implemented.

## Decision
The first release will use three application roles:

1. **CEO**
2. **Finance Manager**
3. **Employee**

Access is granted by role and, where needed, further limited by company, project, record ownership, and assigned scope. The backend is the authoritative enforcement point.

## Role responsibilities

### CEO
- Full access to company-wide financial dashboards and reports.
- Final approval or rejection authority for every payment before execution.
- View payment requests, supporting documents, approval history, cash forecasts, debts, receivables, and project allocations.
- Manage users and role assignments, subject to secure administrative controls.
- Review audit logs and exceptional actions.

### Finance Manager
- Create and manage permitted financial records, including receipts, payment requests, allocations, due dates, and supporting documents.
- Prepare payment requests and submit them to the CEO for final approval.
- View and reconcile accounts and project cash movements within assigned scope.
- Import and export authorized financial data.
- Cannot give final approval to a payment or bypass CEO approval.

### Employee
- Create requests and submit permitted documents or transaction information.
- View only records and project information explicitly authorized for their role and assignment.
- Track the status of their own requests where permitted.
- Cannot approve payments, change approval rules, administer users, or access unrestricted company-wide financial data.

## Payment approval workflow
1. A payment request is created with amount, account, payee, purpose, project allocation, and supporting documents as applicable.
2. The request is submitted for CEO review.
3. Only the CEO can approve or reject the payment.
4. Approval, rejection, and subsequent status changes are recorded with actor and timestamp.
5. A payment must not be marked approved or eligible for execution merely because a frontend control was manipulated; the backend validates the actor's permission and workflow state.

## Security and audit requirements
- Enforce authorization on every protected backend API and data operation.
- Apply least-privilege access and deny access by default.
- Separate authentication (who the user is) from authorization (what the user may do).
- Record security-relevant events, approvals, rejections, role changes, and financial record changes in an auditable log.
- Do not allow direct deletion of posted financial transactions; corrections use controlled reversal or correction workflows with audit history.
- Protect sessions and credentials; never store plaintext passwords.
- Review access periodically and revoke access promptly when a user's responsibilities end.

## Scope and future extension
This is the initial three-role model. More granular permissions may be added later without weakening CEO final payment approval. Any new role or exception to payment approval requires an explicit business decision.
