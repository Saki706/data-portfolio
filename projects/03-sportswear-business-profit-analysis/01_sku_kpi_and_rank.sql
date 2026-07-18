
WITH sku_kpi AS (
 SELECT p.sku_id,p.category,
        SUM(o.gmv) AS gmv,
        SUM(o.gross_profit) AS gross_profit,
        SUM(o.orders) AS orders,
        SUM(o.returns) AS returns,
        SUM(o.clicks) AS clicks,
        SUM(o.ad_spend) AS ad_spend
 FROM products p JOIN monthly_operations o ON p.sku_id=o.sku_id
 GROUP BY p.sku_id,p.category
)
SELECT *,
 ROUND(1.0*orders/clicks,4) AS cvr,
 ROUND(1.0*returns/orders,4) AS return_rate,
 ROUND(1.0*gross_profit/gmv,4) AS gross_margin,
 ROUND(1.0*gmv/ad_spend,2) AS roas,
 DENSE_RANK() OVER(PARTITION BY category ORDER BY gmv DESC) AS category_gmv_rank
FROM sku_kpi
ORDER BY category,category_gmv_rank;
