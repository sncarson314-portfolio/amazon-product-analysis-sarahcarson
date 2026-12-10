-- Amazon Product Performance & Customer Review Analysis
-- Project: Exploratory SQL Analysis
-- Database: amazon_analysis.db
-- Purpose: Analyze product categories, pricing, discounts, and ratings

--Question 1: How many products, categories, and customer reivews are represented within the database?
SELECT
	COUNT(*) AS total_records,
	COUNT(DISTINCT product_id) AS unique_products,
	COUNT(DISTINCT category) AS unique_categories,
	COUNT(DISTINCT review_id) AS unique_reviews
FROM amazon_products_clean;

--Question 2: Which categories contain the most products?
SELECT
	category,
	COUNT(DISTINCT product_id) AS total_products
FROM amazon_products_clean apc 
GROUP BY apc.category 
ORDER BY total_products DESC
LIMIT 10;

--Question 3: which categories have the highest average ratings?
SELECT
	category,
	COUNT(DISTINCT product_id) AS total_products,
	ROUND(AVG(rating), 2) AS average_rating
FROM amazon_products_clean apc 
WHERE rating IS NOT NULL
GROUP BY apc.category 
HAVING COUNT(DISTINCT product_id) >= 5
ORDER BY average_rating DESC
LIMIT 10;

-- Question 4: Which products have the most customer ratings?
SELECT 
	product_name,
	category,
	rating,
	rating_count
FROM amazon_products_clean apc 
WHERE rating_count IS NOT NULL
ORDER BY rating_count DESC 
LIMIT 10;

--Question 5: Which products have the largest discounts by category?
SELECT 
	category,
	COUNT(DISTINCT product_id) AS total_products,
	ROUND(AVG(discount_percentage), 2) AS average_discount
FROM amazon_products_clean
WHERE discount_percentage IS NOT NULL
GROUP BY category
HAVING COUNT(DISTINCT product_id) >= 5
ORDER BY average_discount DESC
LIMIT 10;

--Question 6: Do higher discounts correspond with higher ratings?
SELECT
	CASE
		WHEN discount_percentage < 25 THEN 'Low Discount'
		WHEN discount_percentage < 50 THEN 'Moderate Discount'
		WHEN discount_percentage < 75 THEN 'High Discount'
		ELSE 'Very High Discount'
	END AS discount_group,
	COUNT (DISTINCT product_id) AS total_products,
	ROUND(AVG(rating), 2) AS average_rating
FROM amazon_products_clean apc 
WHERE discount_percentage IS NOT NULL AND rating IS NOT NULL
GROUP BY discount_group
ORDER BY average_rating DESC;
	