# Business Findings — Sales & Profitability Root-Cause Lab

## Executive summary
This case study analyses **5,200 simulated order-line transactions** across four regions, three product categories and three sales channels during 2025. The business question is: **where is revenue being converted into weak or negative profit, and what should management investigate first?**

- Gross sales: $3,234,217.47
- Discounts granted: $419,141.43 (13.0% of gross sales)
- Net sales after discounts: $2,815,075.84
- Estimated contribution after listed product, shipping and operating costs: $323,710.93
- Overall profit margin on net sales: 11.5%
- Loss-making order lines: 1,878 (36.1% of all rows)

## Evidence-led findings
1. **Category margin differences:** Furniture has the lowest category margin at 8.1%. This is a priority for cost and pricing review, not proof that the category should be discontinued.
2. **Regional margin differences:** West has the lowest regional margin at 9.9%. Compare its discounting, product mix and delivery costs before changing regional targets.
3. **Product-level concern:** Pens has the lowest total profit ($-4,169.81) among the products in this dataset. Review volume, discount depth and unit economics together; total profit alone does not show whether the product is intrinsically unprofitable.
4. **Discount exposure:** discounts represent 13.0% of gross sales. Discount amounts are a measurable reduction in revenue, but not all discounts are avoidable or recoverable. Evaluate incremental sales and margin using a controlled test.
5. **Negative-profit transactions:** 1,878 rows show negative profit under the supplied cost assumptions. These should be triaged by product, region, channel and discount rate.

## What this analysis does not prove
The data is synthetic and the cost values are illustrative. The profit field is a simplified contribution estimate: net sales minus product cost, shipping cost and operating cost. It is not audited accounting profit. There is no inventory, returns, tax, fixed overhead, customer acquisition cost, competitor pricing or campaign attribution data. Findings are diagnostic hypotheses, not claims about a real company.

## Recommended management actions
- Set a minimum contribution-margin review threshold by category; require approval for exceptions rather than applying one blanket discount cap.
- Audit negative-profit order lines and check whether cost inputs, freight allocation and selling prices are accurate.
- Review the lowest-margin region's product mix and discount patterns before changing its sales targets.
- Run a randomized discount experiment with a holdout group; measure incremental net sales and contribution profit, not revenue alone.
- Review product-level pricing and supplier costs for products with low or negative contribution.
