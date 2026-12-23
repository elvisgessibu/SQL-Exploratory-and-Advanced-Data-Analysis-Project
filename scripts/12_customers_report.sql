/*
---------------------------------------------------------------------------------
Customer Report:
---------------------------------------------------------------------------------

Purpose:
	- This report consolidates key customer metrics and behaviours

Highlights:
	1. Gather essential fields such as names, ages and transactionn details.
	2. Segemnts customers into categories (VIP, Regular, New) and age groups
	3. Aggregate customer-level metrics:
		- total_orders
		- total_sales
		- total quantity purchased
		- total products
		- lifespan (in months)
	4. Calculates valuable KPIs:
		- recency (months since last order)
		- average order value
		- average monthly spend
---------------------------------------------------------------------------------
*/


IF OBJECT_ID ('gold.report_customers', 'V') IS NOT NULL
	DROP VIEW gold.report_customers
GO 
CREATE VIEW gold.report_customers AS
WITH base_query AS (
/*
---------------------------------------------------------------------------------
1. Base Query
---------------------------------------------------------------------------------
*/
SELECT
c.customer_key,
c.customer_number,
CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
c.birthdate,
DATEDIFF(YEAR, c.birthdate, GETDATE()) AS age,
f.order_number,
f.product_key,
f.order_date,
f.sales_amount,
f.quantity
FROM gold.fact_sales f
LEFT JOIN gold.dim_customers c
ON f.customer_key = c.customer_key
WHERE f.order_date IS NOT NULL)

, customer_aggregation AS(
/*
---------------------------------------------------------------------------------
2. Customer Aggregation
---------------------------------------------------------------------------------
*/
SELECT
	customer_key,
	customer_number,
	customer_name,
	age,
	COUNT(DISTINCT order_number) AS total_orders,
	SUM(sales_amount) AS total_sales,
	SUM(quantity) AS total_quantity,
	COUNT(DISTINCT product_key) AS total_products,
	MAX(order_date) AS last_order,
	DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) AS lifespan
FROM base_query
GROUP BY
	customer_key,
	customer_number,
	customer_name,
	age)


/*
---------------------------------------------------------------------------------
3. Final Query
---------------------------------------------------------------------------------
*/

SELECT
	customer_key,
	customer_number,
	customer_name,
	age,
	CASE
		WHEN age BETWEEN 30 AND 39 THEN '30 - 39'
		WHEN age BETWEEN 40 AND 49 THEN '40 - 49'
		WHEN age BETWEEN 50 AND 59 THEN '50 - 59'
		WHEN age BETWEEN 60 AND 69 THEN '60 - 69'
		ELSE '70 and above'
	END AS age_segment,
	lifespan,
	CASE
		WHEN lifespan >= 12 AND total_sales > 5000 THEN 'VIP'
		WHEN lifespan >= 12 AND total_sales < 5000 THEN 'Regular'
		ELSE 'New'
	END AS customer_segment,
	total_orders,
	total_sales,
	total_quantity,
	total_products,
	last_order,
	DATEDIFF(month, last_order, GETDATE()) recency,
	CASE
		WHEN total_orders = 0 THEN 0
		ELSE total_sales/total_orders
	END AS avg_order_value,
	CASE
		WHEN lifespan = 0 THEN total_sales
		ELSE total_sales/lifespan
	END AS avg_monthly_spend
FROM customer_aggregation;
