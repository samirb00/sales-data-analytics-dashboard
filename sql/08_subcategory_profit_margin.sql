-- 08_subcategory_profit_margin.sql
-- Profitability by product sub-category.

SELECT
    p.category,
    p.sub_category,
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit,
    SUM(oi.quantity) AS total_quantity,
    ROUND(AVG(oi.discount), 3) AS avg_discount,
    ROUND(SUM(oi.profit) / NULLIF(SUM(oi.sales), 0) * 100, 2) AS profit_margin_pct
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.category, p.sub_category
ORDER BY profit_margin_pct DESC;
