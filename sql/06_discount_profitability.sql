-- 06_discount_profitability.sql
-- Shows how different discount levels affect sales and profitability.

SELECT
    CASE
        WHEN oi.discount = 0 THEN 'No Discount'
        WHEN oi.discount > 0 AND oi.discount <= 0.10 THEN 'Low Discount'
        WHEN oi.discount > 0.10 AND oi.discount <= 0.30 THEN 'Medium Discount'
        ELSE 'High Discount'
    END AS discount_tier,
    ROUND(AVG(oi.discount), 3) AS avg_discount,
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit,
    SUM(oi.quantity) AS total_quantity,
    ROUND(SUM(oi.profit) / NULLIF(SUM(oi.sales), 0) * 100, 2) AS profit_margin_pct
FROM order_items oi
GROUP BY
    CASE
        WHEN oi.discount = 0 THEN 'No Discount'
        WHEN oi.discount > 0 AND oi.discount <= 0.10 THEN 'Low Discount'
        WHEN oi.discount > 0.10 AND oi.discount <= 0.30 THEN 'Medium Discount'
        ELSE 'High Discount'
    END
ORDER BY avg_discount;
