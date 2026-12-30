-- Sales & Profitability Root-Cause Lab | MySQL 8+
-- Dataset is synthetic. Import data/sales_transactions_simulated.csv into this table.
CREATE TABLE sales_transactions (
  order_id VARCHAR(20) PRIMARY KEY,
  order_date DATE,
  region VARCHAR(20),
  sales_channel VARCHAR(30),
  category VARCHAR(40),
  product VARCHAR(80),
  units_sold INT,
  unit_selling_price DECIMAL(12,2),
  gross_sales DECIMAL(14,2),
  discount_amount DECIMAL(14,2),
  net_sales DECIMAL(14,2),
  unit_cost DECIMAL(12,2),
  cost_of_goods_sold DECIMAL(14,2),
  shipping_cost DECIMAL(14,2),
  operating_cost DECIMAL(14,2),
  profit DECIMAL(14,2),
  profit_margin_pct DECIMAL(8,2)
);

-- 1. Overall performance and reconciliation
SELECT COUNT(*) AS order_lines, SUM(gross_sales) AS gross_sales,
       SUM(discount_amount) AS discounts, SUM(net_sales) AS net_sales,
       SUM(profit) AS contribution_profit,
       ROUND(100 * SUM(profit) / NULLIF(SUM(net_sales),0),2) AS margin_pct
FROM sales_transactions;

-- 2. Monthly sales and profit trend
SELECT DATE_FORMAT(order_date,'%Y-%m') AS month,
       SUM(net_sales) AS net_sales, SUM(profit) AS profit,
       ROUND(100*SUM(profit)/NULLIF(SUM(net_sales),0),2) AS margin_pct
FROM sales_transactions GROUP BY month ORDER BY month;

-- 3. Category-level profitability
SELECT category, COUNT(*) AS order_lines, SUM(net_sales) AS net_sales,
       SUM(profit) AS profit,
       ROUND(100*SUM(profit)/NULLIF(SUM(net_sales),0),2) AS margin_pct
FROM sales_transactions GROUP BY category ORDER BY margin_pct;

-- 4. Region x category: compare like-for-like mix
SELECT region, category, SUM(net_sales) AS net_sales, SUM(profit) AS profit,
       ROUND(100*SUM(profit)/NULLIF(SUM(net_sales),0),2) AS margin_pct,
       ROUND(SUM(discount_amount)/NULLIF(SUM(gross_sales),0)*100,2) AS discount_pct
FROM sales_transactions GROUP BY region, category
ORDER BY margin_pct;

-- 5. Products with negative total contribution
SELECT product, SUM(units_sold) AS units, SUM(net_sales) AS net_sales,
       SUM(profit) AS profit
FROM sales_transactions GROUP BY product HAVING SUM(profit) < 0
ORDER BY profit;

-- 6. Negative-profit order-line investigation
SELECT order_id, order_date, region, sales_channel, category, product,
       net_sales, discount_amount, shipping_cost, operating_cost, profit
FROM sales_transactions WHERE profit < 0 ORDER BY profit LIMIT 100;

-- 7. Discount bands: diagnostic, not causal evidence
SELECT CASE WHEN discount_amount/gross_sales < .05 THEN '0-5%'
            WHEN discount_amount/gross_sales < .15 THEN '5-15%'
            WHEN discount_amount/gross_sales < .25 THEN '15-25%'
            ELSE '25%+' END AS discount_band,
       COUNT(*) AS order_lines, SUM(net_sales) AS net_sales,
       SUM(profit) AS profit,
       ROUND(100*SUM(profit)/NULLIF(SUM(net_sales),0),2) AS margin_pct
FROM sales_transactions GROUP BY discount_band
ORDER BY discount_band;

-- 8. Channel performance
SELECT sales_channel, COUNT(*) AS order_lines, SUM(net_sales) AS net_sales,
       SUM(profit) AS profit,
       ROUND(100*SUM(profit)/NULLIF(SUM(net_sales),0),2) AS margin_pct
FROM sales_transactions GROUP BY sales_channel ORDER BY profit DESC;
