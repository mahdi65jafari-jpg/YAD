# Inventory and Warehouse Management Requirements — v1

## 1. Purpose
YAD shall provide basic inventory control in the first release, linked to approved purchases, suppliers, projects and financial transactions. Inventory quantities and values must be traceable.

## 2. Warehouses and locations
- Support one or more warehouses and storage locations.
- Each warehouse shall have a unique code, name, address/location and responsible person.
- Support stock transfers between warehouses with dispatch and receipt confirmation.
- Record warehouse access by role.

## 3. Item master
Each stock item shall support:
- Unique item code / SKU
- Name and detailed description
- Category and item type
- Technical specifications, brand and model where relevant
- Unit of measure and permitted alternate units with conversion rules
- Barcode / QR code where available
- Minimum and maximum stock levels and reorder point
- Default warehouse / storage location
- Active / inactive status

## 4. Inventory movements
Record and track:
- Goods receipt against an approved purchase order
- Partial and complete receipts
- Goods issue / dispatch
- Return to supplier and customer return
- Transfer between warehouses
- Project issue / consumption
- Stock adjustment, damage, loss and write-off

Each movement must have a unique reference, date/time, item, quantity, unit, source and destination where relevant, related project/order/party, supporting document, creator and approver. Corrections must use traceable reversal or adjustment records; posted movements must not be silently deleted.

## 5. Receiving and issuing controls
- A goods receipt must be linked to an approved purchase order where applicable.
- Record ordered quantity, received quantity, rejected quantity, inspection result and remaining quantity.
- Differences in quantity, specification or quality must be flagged for review.
- Stock issues require an authorized request and confirmation by the responsible warehouse user.
- Project issues must be allocated to the relevant project and reflected in project cost records.
- Inventory movements must not automatically authorize a payment; payment approval remains a separate mandatory CEO workflow.

## 6. Stock visibility and alerts
Provide real-time on-hand, reserved, available and in-transit quantities by item and warehouse. Support stock cards and movement history, low-stock and reorder alerts, negative-stock prevention by default, expiry/batch alerts where relevant, and inventory valuation reports.

## 7. Costing and valuation
The first release should support weighted average cost as the default inventory valuation method, subject to confirmation with the company's accountant and consistency with Rahkar accounting policies. Preserve landed-cost components where provided, including purchase price, freight, customs and directly attributable charges. Do not silently mix units or currencies. Inventory valuation and project consumption must be traceable to source receipts and approved allocation rules.

## 8. Stock counts and reconciliation
Support scheduled or ad-hoc physical counts, count sheets, variance reports, review and approval of adjustments, and reconciliation between physical stock and system records. Every adjustment must include a reason and audit record.

## 9. Reports
The first release shall include:
- Stock balance by item and warehouse
- Item stock card and movement history
- Goods received and issued
- Stock reserved and available
- Low-stock / reorder report
- Inventory valuation
- Project material consumption
- Stock count variances

## 10. Roles, audit and security
Warehouse users may record permitted receipts and issues. Finance Manager may review valuation and financial links. CEO has full visibility and approval authority for configured adjustments and purchase/payment workflows. All critical movements, edits, approvals and adjustments must be logged. Access to sensitive commercial data follows role permissions.

## 11. First-release scope
Include item and warehouse registers, receipts, issues, transfers, returns, project consumption, stock cards, basic valuation, stock counts, alerts, reports, role controls and audit history. Advanced barcode hardware integration, batch/serial tracking, manufacturing/BOM, multi-currency valuation and automated procurement planning may be added in later phases.
