import pandas as pd
products=pd.read_csv("products.csv")
ops=pd.read_csv("monthly_operations.csv")
df=ops.merge(products,on="sku_id")
df["cvr"]=df.orders/df.clicks
df["return_rate"]=df.returns/df.orders
df["gross_margin"]=df.gross_profit/df.gmv
df["roas"]=df.gmv/df.ad_spend
print(df.groupby("category").agg(gmv=("gmv","sum"),gross_profit=("gross_profit","sum"),orders=("orders","sum"),returns=("returns","sum"),ad_spend=("ad_spend","sum")))
