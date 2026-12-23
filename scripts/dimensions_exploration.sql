/*
======================================================================
Dimensions Exploration
======================================================================
  Exploring the dimension country to know the various distinct countries in the 'dim_customers' Table
  Exploring these dimensions to have a better break down of the 'dim_products' Table
    - categories
    - subcategories
    - product_name
======================================================================
*/
-- Explore All Countries our customers come from.
SELECT DISTINCT
	country
FROM gold.dim_customers;

-- Explore All Categories, Subcategories and Product Names "The major divisions"
SELECT DISTINCT
	category,
	subcategory,
	product_name
FROM gold.dim_products
ORDER BY 1, 2, 3;
