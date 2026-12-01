-- 1. View all sales data
SELECT * FROM sales;

-- 2. Total revenue
SELECT SUM(quantity * unit_price) AS total_revenue
FROM sales;

-- 3. Total number of orders
SELECT COUNT(*) AS total_orders
FROM sales;

-- 4. Revenue by product
SELECT
    product_name,
    SUM(quantity * unit_price) AS revenue
FROM sales
GROUP BY product_name
ORDER BY revenue DESC;

-- 5. Revenue by category
SELECT
    category,
    SUM(quantity * unit_price) AS revenue
FROM sales
GROUP BY category
ORDER BY revenue DESC;