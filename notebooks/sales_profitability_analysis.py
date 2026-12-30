from pathlib import Path
import pandas as pd

DATA_PATH = Path("../data/sales_transactions_simulated.csv")
df = pd.read_csv(DATA_PATH, parse_dates=["order_date"])

# Validate core business rules
assert df["order_id"].is_unique
assert (df["units_sold"] > 0).all()
assert (df["gross_sales"] >= df["net_sales"]).all()
assert (df["net_sales"] >= 0).all()

print("Overall performance")
print(df[["gross_sales","discount_amount","net_sales","profit"]].sum())
print("Overall margin %:", round(df["profit"].sum()/df["net_sales"].sum()*100, 2))

for dimension in ["category","region","sales_channel","product"]:
    summary = df.groupby(dimension).agg(
        order_lines=("order_id","count"),
        net_sales=("net_sales","sum"),
        profit=("profit","sum"),
        discounts=("discount_amount","sum")
    )
    summary["margin_pct"] = summary["profit"] / summary["net_sales"] * 100
    print(f"\n{dimension.upper()} SUMMARY")
    print(summary.sort_values("margin_pct"))

print("\nNegative-profit order lines:", int((df["profit"] < 0).sum()))
print(df.loc[df["profit"] < 0, ["order_id","region","category","product","discount_amount","shipping_cost","profit"]].head(20))
