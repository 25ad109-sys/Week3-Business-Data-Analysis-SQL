# Business Sales & Customer Data Analysis Using SQL

## Project Overview
This project uses MySQL to analyze sample business sales and customer data. It helps identify sales trends, customer spending, product performance, and order status.

## Objectives
- Create relational database tables.
- Insert sample business data.
- Retrieve and filter records using SELECT and WHERE.
- Sort data using ORDER BY.
- Group records using GROUP BY.
- Apply COUNT, SUM, AVG, MIN, and MAX.
- Combine tables using INNER JOIN and LEFT JOIN.
- Generate useful business insights.

## Tools
- MySQL Server
- MySQL Workbench
- SQL
- GitHub

## Database Structure
Database: `business_sales_db`

| Table | Purpose |
|---|---|
| customers | Customer details |
| products | Product names, categories, and prices |
| orders | Order dates and statuses |
| order_items | Products and quantities in each order |

### Relationships
- One customer can place many orders.
- One order can contain many order items.
- Each order item refers to one product.

## Project Files
- `01_create_database_and_insert_data.sql` — creates the database, tables, relationships, and sample records.
- `02_business_analysis_queries.sql` — contains filtering, sorting, grouping, aggregate, JOIN, monthly sales, and view queries.

## How to Run
1. Open MySQL Workbench and connect to your MySQL server.
2. Open `01_create_database_and_insert_data.sql`.
3. Execute the complete script.
4. Open `02_business_analysis_queries.sql`.
5. Execute the queries one by one or run the complete script.
6. View the result grids in MySQL Workbench.

## Business Insights
The queries help a business:
1. Identify which product categories generate the most delivered revenue.
2. Find customers who spend the most.
3. Compare monthly delivered sales.
4. Monitor pending, shipped, and delivered orders.
5. Identify customers who have not placed orders.
6. Understand customer distribution by city.

**Note:** This project uses fictional sample data for learning. Revenue calculations include delivered orders only where stated. They do not include taxes, discounts, shipping charges, or refunds.

## Skills Demonstrated
MySQL, database design, primary keys, foreign keys, SELECT, WHERE, ORDER BY, GROUP BY, aggregate functions, INNER JOIN, LEFT JOIN, and views.
