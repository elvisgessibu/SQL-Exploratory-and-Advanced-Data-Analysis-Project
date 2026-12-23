/*
=====================================================
Date Exploration
=====================================================
Extracting the youngest, oldest age of customers as well as their age gap.
Extracting the earliest and latest orders made by customers in the business.
=====================================================
*/
-- Explore the youngest and oldest age
-- Birthdate
SELECT
	MIN(birthdate) AS oldest_bdate,
	DATEDIFF(YEAR, MIN(birthdate), GETDATE()) as oldest_age,
	MAX(birthdate) AS youngest_bdate,
	DATEDIFF(YEAR, MAX(birthdate), GETDATE()) as youngest_age,
	DATEDIFF(YEAR, MIN(birthdate), MAX(birthdate)) as Age_diff
FROM gold.dim_customers;

-- Explore the earliest and latest date
-- Order Date
SELECT
	MIN(order_date) AS earliest_date, 
	MAX(order_date) AS latest_date,
	DATEDIFF(YEAR, MIN(order_date), MAX(order_date)) date_diff
FROM gold.fact_sales;
