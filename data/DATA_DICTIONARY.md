# Data Dictionary
All 5,200 rows are synthetic order-line records generated for portfolio practice. Currency is illustrative USD.

- `order_id`: unique synthetic order-line ID
- `order_date`: transaction date in 2025
- `region`: North, South, East or West
- `sales_channel`: Online, Retail Store or B2B
- `category`, `product`: product grouping and name
- `units_sold`: quantity sold
- `unit_selling_price`: selling price per unit before discount
- `gross_sales`: units × unit selling price
- `discount_amount`: reduction from gross sales
- `net_sales`: gross sales − discount
- `unit_cost`: illustrative product cost per unit
- `cost_of_goods_sold`: units × unit cost
- `shipping_cost`: illustrative allocated shipping cost
- `operating_cost`: illustrative variable operating cost
- `profit`: net sales − cost of goods sold − shipping cost − operating cost
- `profit_margin_pct`: profit ÷ net sales × 100

Limitations: no taxes, returns, fixed overhead, financing costs or audited accounting data. Treat `profit` as a simplified contribution estimate, not statutory net profit.
