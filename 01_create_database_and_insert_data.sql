-- BUSINESS SALES & CUSTOMER DATA ANALYSIS
-- Database: MySQL 8+
-- File 1: Create database, tables, and insert sample data

CREATE DATABASE IF NOT EXISTS business_sales_db;
USE business_sales_db;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1, 'Arun Kumar', 'Coimbatore', 'arun@example.com'),
(2, 'Priya S', 'Chennai', 'priya@example.com'),
(3, 'Rahul M', 'Bengaluru', 'rahul@example.com'),
(4, 'Divya R', 'Coimbatore', 'divya@example.com'),
(5, 'Karthik P', 'Madurai', 'karthik@example.com'),
(6, 'Meena K', 'Chennai', 'meena@example.com');

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000.00),
(102, 'Mouse', 'Accessories', 700.00),
(103, 'Keyboard', 'Accessories', 1200.00),
(104, 'Headphones', 'Electronics', 2500.00),
(105, 'Office Chair', 'Furniture', 6500.00),
(106, 'Desk', 'Furniture', 9000.00);

INSERT INTO orders VALUES
(1001, 1, '2026-01-05', 'Delivered'),
(1002, 2, '2026-01-08', 'Delivered'),
(1003, 3, '2026-01-12', 'Shipped'),
(1004, 1, '2026-02-02', 'Delivered'),
(1005, 4, '2026-02-10', 'Delivered'),
(1006, 5, '2026-02-15', 'Pending'),
(1007, 2, '2026-03-01', 'Delivered'),
(1008, 6, '2026-03-05', 'Shipped'),
(1009, 3, '2026-03-12', 'Delivered'),
(1010, 4, '2026-03-18', 'Delivered');

INSERT INTO order_items VALUES
(1, 1001, 101, 1),
(2, 1001, 102, 2),
(3, 1002, 104, 1),
(4, 1002, 103, 2),
(5, 1003, 105, 1),
(6, 1004, 101, 1),
(7, 1004, 104, 2),
(8, 1005, 106, 1),
(9, 1005, 103, 1),
(10, 1006, 102, 3),
(11, 1007, 105, 2),
(12, 1007, 102, 1),
(13, 1008, 104, 2),
(14, 1009, 101, 1),
(15, 1009, 103, 1),
(16, 1010, 106, 1),
(17, 1010, 104, 1);

-- Check inserted records
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
