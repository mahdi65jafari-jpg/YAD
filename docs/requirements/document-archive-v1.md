# Document and Contract Archive Requirements — v1

## 1. Purpose
YAD shall provide a centralized, searchable digital archive for company and project documents, linked to the relevant project, transaction, counterparty, and approval where applicable.

## 2. Document categories
The first release shall support:
- Contracts and amendments
- Purchase orders and sales orders
- Supplier and customer invoices
- Payment receipts and bank statements
- Delivery notes and goods-received records
- Guarantees, warranties, and insurance documents
- Official letters and correspondence
- Permits, licenses, and project approvals
- Other supporting files

## 3. Document metadata
Each archived document shall support:
- Unique document number or system ID
- Title and document category
- Related project (optional for company-wide documents)
- Related transaction, contract, or counterparty (where applicable)
- Document date and registration date
- Issuer / recipient / counterparty
- Amount and currency when relevant
- Due date, expiry date, or renewal date when relevant
- Tags, notes, and searchable description
- Uploaded by and upload timestamp

## 4. File handling and versions
- Support common business formats including PDF, XLSX, DOCX, JPG, and PNG.
- Preserve the original uploaded file.
- Support version history for revised contracts and documents.
- Do not silently overwrite an earlier version.
- Record upload, replacement, download, and archival actions in the audit log.
- Use controlled storage with access permissions and backup policies.

## 5. Search and retrieval
Users with permission shall be able to search by document number, title, category, project, counterparty, date range, amount, due date, expiry date, and tags.
The first release shall support filters and Excel export of document metadata. Full-text OCR and content search may be added in a later phase.

## 6. Alerts and reminders
The system shall support configurable reminders for:
- Contract and guarantee expiry
- Invoice due dates
- Payment milestones
- License and permit renewal dates
- Other user-defined deadlines

Reminders shall be visible in the dashboard and linked to the underlying document.

## 7. Access control and approvals
- Access shall follow company roles and project permissions.
- Sensitive contracts and financial documents may have more restrictive permissions.
- Uploading a document does not itself approve a payment or contract.
- Payment approvals remain subject to the separate workflow requiring final CEO approval.
- Document access and changes shall be auditable.

## 8. First-release scope
The first release shall support secure upload, metadata entry, project and transaction linking, categories, filters/search, version preservation, due-date/expiry reminders, and audit history. OCR, automated extraction, electronic signatures, and external document sharing are later-phase capabilities.
