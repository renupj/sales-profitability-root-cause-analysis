# Recommendations and Measurement Plan

| Business action | Hypothesis | KPI | Guardrail / design |
|---|---|---|---|
| Discount approval for low-margin orders | Some deep discounts reduce contribution without enough incremental volume | Contribution profit per order; net sales | Randomized holdout or matched test; do not infer causality from this dataset |
| Freight review for bulky products | Shipping allocation may explain weak margins in some furniture orders | Shipping cost as % of net sales; contribution margin | Validate carrier invoices and dimensional-weight rules |
| Product pricing review | Selected products may be priced below a sustainable level | Unit contribution; conversion rate | Test price changes in small cohorts; monitor conversion and returns |
| Regional performance review | Regional margin gaps may reflect mix, discounting or logistics | Margin by region and category | Compare like-for-like product mix before setting targets |
| Negative-profit exception queue | Repeatedly loss-making order patterns can be corrected operationally | Count and value of negative-profit orders | Validate source costs and data quality before escalation |

## Suggested 30-day plan
1. **Week 1 — Validate:** reconcile sample order costs, shipping allocation, discount rules and product master prices with finance/operations.
2. **Week 2 — Diagnose:** review the top negative-profit combinations by product, region and channel; interview sales and fulfilment owners.
3. **Week 3 — Pilot:** test a discount approval rule or freight review in a limited, comparable cohort with a control group.
4. **Week 4 — Decide:** compare contribution profit, conversion, order volume and customer impact; scale only if the test supports it.

## Data needed for a stronger business decision
Actual supplier invoices, shipping invoices, return/refund data, taxes, payment fees, inventory write-offs, campaign exposure, customer/order identifiers and a reliable accounting definition of profit.
