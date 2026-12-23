/*
---------------------------------------------------------------------------------
Product Report:
---------------------------------------------------------------------------------

Purpose:
	- This report consolidates key product metrics and behaviours

Highlights:
	1. Gather essential fields such as product name, category, subcategory, and cost.
	2. Segemnts products by revenue to identify High-Performers, Mid-Range or Low Performers
	3. Aggregate product-level metrics:
		- total_orders
		- total_sales
		- total quantity sold
		- total products
		- lifespan (in months)
	4. Calculates valuable KPIs:
		- recency (months since last order)
		- average order revenue (AOR)
		- average monthly revenue
---------------------------------------------------------------------------------
*/

CREATE VIEW gold.report_products AS
WITH base_query AS (
/*
---------------------------------------------------------------------------------
1. Base Query
---------------------------------------------------------------------------------
*/
SELECT
f.order_number,
f.product_key,
p.product_number,
p.product_name,
p.category,
p.subcategory,
p.cost,
f.order_date,
f.sales_amount,
f.quantity
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p
ON f.product_key = p.product_key
WHERE f.order_date IS NOT NULL)

, product_aggregation AS (
/*
---------------------------------------------------------------------------------
2. Products Aggregation
---------------------------------------------------------------------------------
*/
SELECT
product_key,
product_number,
product_name,
category,
subcategory,
COUNT(DISTINCT order_number) AS total_orders,
SUM(cost) AS total_costs,
SUM(sales_amount) AS total_revenue,
SUM(quantity) AS total_quantity,
MAX(order_date) last_order,
DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) AS lifespan
FROM base_query
GROUP BY
	product_key,
	product_number,
	product_name,
	category,
	subcategory)

/*
---------------------------------------------------------------------------------
3. Final Output
---------------------------------------------------------------------------------
*/
SELECT
product_key,
product_number,
product_name,
category,
subcategory,
CASE
	WHEN total_revenue > 1000000 THEN 'High Performers'
	WHEN total_revenue > 100000 THEN 'Mid Range'
	ELSE 'Low Performers'
END AS product_segment,
total_orders,
total_costs,
total_revenue,
total_quantity,
last_order,
lifespan,
DATEDIFF(month, last_order, GETDATE()) recency,
CASE
	WHEN total_orders = 0 THEN 0
	ELSE total_revenue / total_orders
END AS avg_order_revenue,
CASE
	WHEN lifespan = 0 THEN total_revenue
	ELSE total_revenue / lifespan
END AS avg_monthly_revenue
FROM product_aggregation;
