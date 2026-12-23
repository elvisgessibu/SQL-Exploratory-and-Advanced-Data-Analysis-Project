/*
=================================================
Data Segmentation 
=================================================
Segment products into cost ranges and count and determine 
how many fall into each segment
=================================================
*/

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
