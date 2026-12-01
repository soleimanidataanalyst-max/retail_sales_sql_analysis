-- Category performance analysis
SELECT
    category,
    SUM(quantity) AS total_quantity,
    SUM(quantity * unit_price) AS total_revenue,
    COUNT(*) AS number_of_orders
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;