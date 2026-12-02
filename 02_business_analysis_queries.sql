-- BUSINESS SALES & CUSTOMER DATA ANALYSIS
-- File 2: Analysis queries
USE business_sales_db;

-- 1. Display all customers
SELECT * FROM customers;

-- 2. Display products costing more than 5000
SELECT product_name, price
FROM products
WHERE price > 5000;

-- 3. Display products from highest to lowest price
SELECT product_name, price
FROM products
ORDER BY price DESC;

-- 4. Count customers in each city
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC;

-- 5. Find average, minimum, and maximum product price
SELECT
    AVG(price) AS average_price,
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price
FROM products;

-- 6. Calculate total sales for every order
-- Sales = product price multiplied by quantity
SELECT
    o.order_id,
    o.order_date,
    SUM(p.price * oi.quantity) AS order_total
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY o.order_id, o.order_date
ORDER BY order_total DESC;

-- 7. Display customer names and their orders (JOIN)
SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    o.order_status
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
ORDER BY o.order_date;

-- 8. Find total revenue by product category
SELECT
    p.category,
    SUM(p.price * oi.quantity) AS category_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY category_revenue DESC;

-- 9. Find the top 5 customers by delivered sales
SELECT
    c.customer_name,
    SUM(p.price * oi.quantity) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 5;

-- 10. Count orders by status
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;

-- 11. Monthly delivered sales
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    SUM(p.price * oi.quantity) AS monthly_sales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

-- 12. Find customers who have not placed any orders
SELECT c.customer_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- 13. Create a reusable view for delivered sales
CREATE OR REPLACE VIEW delivered_sales AS
SELECT
    o.order_id,
    o.order_date,
    c.customer_name,
    p.product_name,
    p.category,
    oi.quantity,
    p.price,
    (p.price * oi.quantity) AS line_total
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered';

-- View delivered sales details
SELECT * FROM delivered_sales;
