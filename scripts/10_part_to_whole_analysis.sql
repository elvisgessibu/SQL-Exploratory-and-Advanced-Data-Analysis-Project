/*
=================================================
Part to Whole Analysis
=================================================
Analyzing Individual Performance to overall performance
*/
-- Which product category contribute the most to overall sales
SELECT 
	category,
	total_sales,
	SUM(total_sales) OVER() overall_sales,
	CAST(ROUND(CAST(total_sales AS FLOAT)/  SUM(total_sales) OVER() * 100, 2) AS VARCHAR) + '%' AS perc_of_total
FROM(
SELECT
	p.category,
	SUM(f.sales_amount) total_sales
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p
ON f.product_key = p.product_key
GROUP BY p.category
)T;
