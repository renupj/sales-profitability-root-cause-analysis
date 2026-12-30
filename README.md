# Sales & Profitability Root-Cause Analysis

## Business problem
A company can grow sales while its profit weakens. This project investigates where discounts, product costs and shipping/operating costs may be reducing contribution profit, and prioritises practical management checks.

## Project scope
- 5,200 simulated order-line transactions across 2025
- Four regions, three categories, three sales channels and 15 products
- Python/Pandas data validation and profitability analysis
- MySQL queries for monthly, category, regional, product and discount diagnostics
- Excel workbook with transaction data and summary tables
- Written findings and a test-and-measurement plan

## Key result snapshot (from the generated synthetic data)
- Net sales: $2,815,075.84
- Simplified contribution profit: $323,710.93
- Overall margin: 11.5%
- Negative-profit order lines: 1,878

These figures are generated from synthetic data and are not real company results.

## Tools and skills demonstrated
**Tools:** Python, Pandas, Jupyter/Google Colab, MySQL 8+, Excel

**Skills:** Data cleaning and validation, exploratory data analysis (EDA), KPI calculation, profit and margin analysis, discount analysis, regional/category/product segmentation, SQL aggregation and filtering, root-cause investigation, business recommendations and measurement design.

## Repository structure
- `data/` — simulated CSV and data dictionary
- `notebooks/` — Google Colab/Jupyter notebook and Python script
- `sql/` — MySQL analysis queries and table definition
- `excel/` — Excel workbook with transaction data and summaries
- `reports/` — findings and recommendations

## Run in Google Colab
1. Download `data/sales_transactions_simulated.csv` from this repository.
2. Open `notebooks/sales_profitability_analysis.ipynb` in Google Colab.
3. Upload the CSV using the Files panel.
4. Ensure `DATA_PATH` is `/content/sales_transactions_simulated.csv`.
5. Click Runtime → Run all.
6. Download the executed notebook (`.ipynb`) and replace the repository notebook if you want to preserve outputs.

## SQL
Use MySQL 8+. Create the table using `sql/sales_profitability_analysis.sql`, then import the CSV into the table. The SQL file contains queries for overall performance, monthly trends, category and region margins, loss-making products/order lines, discount bands and channels.

## Business limitations
The dataset is fully simulated with a fixed random seed. Costs and prices are illustrative. `profit` is calculated as net sales minus cost of goods sold, shipping and operating costs; it is a simplified contribution estimate, not audited net profit. The data does not contain taxes, returns, fixed overhead, inventory write-offs or campaign exposure. Descriptive comparisons do not prove causality.

## Suggested resume wording
**Sales & Profitability Root-Cause Analysis (Simulated Case Study) | Python, SQL, Excel**
- Analysed 5,200 simulated order-line transactions to evaluate sales, discounts, costs and contribution margins across products, categories and regions.
- Used Python/Pandas and MySQL to identify negative-profit transactions and prioritise low-margin segments for investigation.
- Proposed testable pricing, discount and shipping-cost review actions with profit-focused KPIs and measurement guardrails.
