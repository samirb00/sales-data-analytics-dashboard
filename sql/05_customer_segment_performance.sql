-- 05_customer_segment_performance.sql
-- Compares sales and profitability by customer segment.

SELECT
    c.segment,
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit,
    COUNT(DISTINCT c.customer_id) AS unique_customers,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.sales) / NULLIF(COUNT(DISTINCT c.customer_id), 0), 2) AS sales_per_customer,
    ROUND(SUM(oi.profit) / NULLIF(SUM(oi.sales), 0) * 100, 2) AS profit_margin_pct
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.segment
ORDER BY total_sales DESC;
