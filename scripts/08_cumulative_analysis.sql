/*
================================================
Cumulative Analysis
================================================
Aggregating the data progressively over time
-- Calculate the total sales per month
-- and the running total of sales over time
*/

SELECT
order_date,
total_sales,
avg_price,
SUM(total_sales) OVER (ORDER BY order_date)as running_total,
AVG(avg_price) OVER (ORDER BY order_date) as moving_avg
FROM(
SELECT
	DATETRUNC(year, order_date) as order_date,
	SUM(sales_amount) AS total_sales,
	AVG(price) as avg_price
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(year, order_date))T;
