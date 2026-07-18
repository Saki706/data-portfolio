import pandas as pd
import numpy as np
df=pd.read_csv("sales_raw_dirty.csv")
df=df.drop_duplicates("order_id",keep="first")
df["region"]=df.region.replace({"South China":"华南","华 南":"华南","":"未知"})
df["category"]=df.category.replace({"瑜伽裤 ":"瑜伽裤","sport top":"运动上衣","":"未分类"})
df.loc[df.unit_price<=0,"unit_price"]=np.nan
df["unit_price"]=df.groupby("category")["unit_price"].transform(lambda s:s.fillna(s.median()))
df["customer_id"]=df.customer_id.fillna(-1).astype(int)
df["sales_amount"]=(df.quantity*df.unit_price).round(2)
df.to_csv("sales_cleaned_rebuilt.csv",index=False,encoding="utf-8-sig")
print(df.head())
