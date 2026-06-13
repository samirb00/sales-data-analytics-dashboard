-- 03_monthly_sales_trends.sql
-- Monthly sales and profit trend.
-- Postgres syntax shown. For SQLite, replace DATE_TRUNC with strftime('%Y-%m', order_date).

SELECT
    DATE_TRUNC('month', o.order_date) AS month,
    ROUND(SUM(oi.sales), 2) AS monthly_sales,
    ROUND(SUM(oi.profit), 2) AS monthly_profit,
    SUM(oi.quantity) AS monthly_quantity,
    COUNT(DISTINCT o.order_id) AS monthly_orders
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY month;
