# YAD Bolt Ecommerce Pricing Requirements v1

## Decision
The YAD Bolt online store will publicly display both retail and wholesale prices for products. Customers should not need to sign in or request a quote merely to see the standard published prices.

## Confirmed product and user-provided prices
The user confirmed that the following prices apply specifically to **M10×90 anchor bolts**, per individual piece:
- Wholesale: **1,150,000 IRR per piece** (115,000 toman), applicable to orders of **2,000 pieces or more**.
- Retail: **1,250,000 IRR per piece** (125,000 toman).

These are user-provided price inputs, not independently verified cost-based prices. Do not apply these prices to other sizes or SKUs. Before publishing, confirm whether the prices include applicable taxes or other charges.

## Scope
- Product pages display the retail unit price and wholesale price tiers.
- For SKU M10×90, the wholesale price of 1,150,000 IRR per piece applies when the eligible order quantity reaches at least 2,000 pieces; below that threshold, the retail price of 1,250,000 IRR per piece applies unless another approved tier is configured.
- The applicable price is recalculated from the quantity selected in the cart or order.
- The store clearly labels the unit of sale (each, pack, box, or carton) and the quantity included in each sales unit.
- Prices, stock status, and minimum order quantities are maintained per SKU/size/specification.
- Authorized staff can update prices and effective dates without changing source code.
- Price changes are recorded in an audit history with user and timestamp.
- The checkout/order summary shows the applied tier, unit price, quantity, discount if applicable, and line total.
- Shipping, delivery, taxes, and other charges are shown separately when applicable; they must not be silently embedded or misrepresented.
- If a customer qualifies for a negotiated price, the system may support a separately approved customer-specific price in a later release. The public retail and wholesale prices remain visible.

## Wholesale price presentation
- Show a clear quantity-price table on the M10×90 product page.
- Show the minimum quantity required for the wholesale price: 2,000 pieces.
- Apply the correct tier consistently in cart, checkout, quotation, and order records.
- Do not imply that a wholesale price applies below its stated minimum quantity.

## Administrative controls
- Product and price management is restricted by role.
- Price edits require an audit trail.
- CEO/authorized approval workflow for purchase and payment remains governed by the core YAD system; this pricing document does not alter it.
- Storefront prices must be based on approved product price records, not manually typed into page content.

## Out of scope for this decision
- Final payment gateway, tax treatment, shipping carrier integrations, and customer-specific negotiated pricing rules remain to be specified.
- This document records requirements and user-provided price inputs only; it does not mean the storefront has been implemented or prices have been published.
