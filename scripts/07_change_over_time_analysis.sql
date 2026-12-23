/*
================================================
Change Over time
================================================
Identifying trends in the business data
================================================
*/
SELECT
	DATETRUNC(MONTH, order_date) as order_date,
	SUM(sales_amount) AS total_sales,
	COUNT(DISTINCT customer_key) AS total_customers,
	SUM(quantity) AS total_quantity
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(MONTH, order_date)
ORDER BY order_date;
