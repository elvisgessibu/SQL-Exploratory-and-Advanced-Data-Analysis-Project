/*
=================================================
Data Segmentation 
=================================================
*/

--Segment products into cost ranges and count and determine how many fall into each segment

WITH product_segment AS (
SELECT
	product_key,
	product_name,
	cost,
	CASE
		WHEN cost < 100 THEN 'Below 100'
		WHEN cost BETWEEN 100 AND 500 THEN '100 - 500'
		WHEN cost BETWEEN 500 AND 1000 THEN '500 - 1000'
		ELSE 'Above Average'
	END cost_range
FROM gold.dim_products)

SELECT
cost_range,
COUNT(product_key) AS total_products
FROM product_segment
GROUP BY cost_range 
ORDER BY total_products DESC;

/*
Group Customers into three segment based on their spending behavior:
 - VIP: Customers with at least 12 monhts of history and spending
   more than 5,000
 - Regular: Customers with at least 12 months of history but spending
   5,000 or less
 - New: Customers with a lifespan of less than 12 customers
   And find the total number of customers for each group
*/

WITH customer_spending AS (
SELECT 
c.customer_key,
SUM(sales_amount) total_spending,
MIN(order_date) first_order,
MAX(order_date) last_order,
DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) lifespan
FROM gold.fact_sales f
LEFT JOIN gold.dim_customers c
ON f.customer_key = c.customer_key
GROUP BY c.customer_key
)

SELECT
customer_segment,
COUNT(customer_key) total_customers
FROM(
	SELECT
		customer_key,
		CASE	
			WHEN lifespan >= 12 AND total_spending > 5000 THEN 'VIP'
			WHEN lifespan >= 12 AND total_spending < 5000 THEN 'Regular'
			WHEN lifespan < 12 AND total_spending < 5000 THEN 'New'
		END customer_segment
	FROM customer_spending)T
GROUP BY customer_segment
ORDER BY total_customers DESC;
