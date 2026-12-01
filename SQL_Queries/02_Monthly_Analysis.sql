-- Monthly sales analysis
SELECT
    strftime('%Y-%m', order_date) AS sales_month,
    SUM(quantity * unit_price) AS monthly_revenue,
    COUNT(*) AS total_orders
FROM sales
GROUP BY sales_month
ORDER BY sales_month;