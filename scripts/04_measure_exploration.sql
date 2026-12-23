/*
====================================
Measure Exploration
====================================
Extract the big numbers in the database for business analysis
====================================
*/
-- Find the Total Sales
SELECT SUM(sales_amount) AS total_sales FROM gold.fact_sales;

-- Find the number of items sold
SELECT SUM(quantity) AS total_items_sold FROM gold.fact_sales;

-- Find the average selling price
SELECT AVG(price) AS avg_price FROM gold.fact_sales;

-- Find the Total number of orders
SELECT COUNT(order_number) AS total_orders FROM gold.fact_sales;
SELECT COUNT(DISTINCT(order_number)) AS total_orders FROM gold.fact_sales;

-- Find the Total number of Products
SELECT COUNT(product_key) AS total_product FROM gold.dim_products;

-- Find the total number of customers
SELECT COUNT(customer_key) AS total_customers FROM gold.dim_customers;

-- Find the total number of customers that has placed an order
SELECT COUNT(DISTINCT(customer_key)) AS total_customers_for_ordering FROM gold.fact_sales;
