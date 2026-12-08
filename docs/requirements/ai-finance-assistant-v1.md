# AI Finance Assistant Requirements — v1

## 1. Purpose
YAD shall include an AI-assisted finance and management layer that helps authorized users understand operational data, identify risks and prepare management reports. The assistant is decision support only and must not autonomously execute financial actions.

## 2. Daily CEO report
Prepare a configurable daily summary including:
- Opening and closing cash/bank balances and movements
- Receipts and payments for the reporting period
- Pending purchase and payment approvals
- Upcoming payables and receivables
- Overdue debts and collection priorities
- 90-day liquidity forecast and projected shortfalls
- Project cash position, budget consumption and profitability indicators
- Inventory alerts and significant sales/purchase activity
- Unusual transactions, missing documents and reconciliation exceptions

Each figure must be traceable to source records, with reporting date, data freshness and any missing-data warning clearly shown.

## 3. Natural-language questions
Authorized users may ask questions in Persian, such as:
- What is the company's available cash today?
- Which payments require CEO approval?
- What obligations fall due in the next 30 days?
- Which projects are over budget?
- Which customers have overdue balances?
- Compare actual project cost with approved budget.
Answers must be based on permission-filtered YAD records and cite or link the underlying records where possible.

## 4. Forecasting and risk alerts
The assistant may:
- Summarize the 90-day cash-flow forecast
- Identify potential liquidity gaps and explain the contributing due items
- Flag unusual changes in expenses, prices, balances or transaction patterns
- Highlight overdue receivables, supplier concentration and inventory risks
- Detect missing or inconsistent transaction allocations and supporting documents

Forecasts and anomaly flags must be labeled as estimates or alerts, explain assumptions and avoid presenting predictions as certain facts.

## 5. Project and business analysis
Provide project-level summaries of:
- Budget versus actual costs and commitments
- Recognized revenue, invoiced revenue and collections
- Realized cash receipts and payments
- Outstanding payables and receivables
- Estimated and actual profitability, with data-quality caveats
- Inventory consumed and project allocation

Do not infer ownership shares or profit-sharing ratios from cash or cost allocations.

## 6. Permissions and data protection
- The assistant must enforce the same role-based access controls as the underlying YAD application.
- Employees must not access CEO-only financial information through AI prompts.
- Sensitive personal, banking and contract information must be protected.
- AI access and relevant queries/actions must be logged according to policy.
- Data sent to any external AI service must follow an explicit, approved data-processing and security policy. Prefer a deployment architecture that minimizes disclosure of confidential company data.

## 7. Human approval and action boundaries
- AI may explain, summarize, classify, compare and recommend review actions.
- AI must not create or release a payment, approve a purchase, alter bank balances, post accounting entries, delete records or change user permissions autonomously.
- Any proposed change must be shown to an authorized human for confirmation.
- Mandatory CEO approval for every purchase and every payment remains in force and cannot be bypassed by AI.

## 8. Reliability and transparency
- Show source records, calculation basis, reporting period and last update where applicable.
- Distinguish actuals, commitments, estimates and forecasts.
- Flag incomplete imports, unreconciled balances and missing source data.
- Never fabricate missing financial values.
- Maintain a review mechanism for incorrect answers and model outputs.

## 9. First-release scope
Initial release should include daily CEO report generation, permission-aware natural-language queries over approved financial data, 90-day forecast explanation, overdue alerts and basic anomaly flags. Predictive models, automated document extraction and advanced scenario simulation may follow after data quality and controls are established.
