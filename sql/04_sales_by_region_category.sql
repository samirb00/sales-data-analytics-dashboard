-- 04_sales_by_region_category.sql
-- Sales and profit by region and product category.

SELECT
    c.region,
    p.category,
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit,
    SUM(oi.quantity) AS total_quantity,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.profit) / NULLIF(SUM(oi.sales), 0) * 100, 2) AS profit_margin_pct
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY c.region, p.category
ORDER BY total_sales DESC;
