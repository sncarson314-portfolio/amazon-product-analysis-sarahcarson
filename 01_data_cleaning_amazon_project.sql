SELECT COUNT(*)
FROM amazon_products_raw;

SELECT *
FROM amazon_products_raw
LIMIT 10;

PRAGMA table_info(amazon_products_raw);

--investigating duplicates as a whole
SELECT product_id, product_name, COUNT(*) AS number_of_records
FROM amazon_products_raw
GROUP BY product_id, product_name
HAVING COUNT(*) > 1
ORDER BY number_of_records DESC;

--investigating a single instance of a duplicate
SELECT *
FROM amazon_products_raw
WHERE product_id = 'B01GGKYKQM';

--counting missing values
SELECT 
	COUNT(*) AS total_records,
	SUM(CASE WHEN rating_count IS NULL OR rating_count = '' THEN 1 ELSE 0 END) AS missing_rating_count,
	SUM(CASE WHEN rating IS NULL OR rating = '' THEN 1 ELSE 0 END) AS missing_rating,
	SUM(CASE WHEN product_name IS NULL OR product_name = '' THEN 1 ELSE 0 END) AS missing_product_name
FROM amazon_products_raw;

--see if any rows are exactly the same
SELECT 
	product_id,
	product_name,
	category,
	discounted_price,
	actual_price,
	discount_percentage,
	rating,
	rating_count,
	about_product,
	user_id,
	user_name,
	review_id,
	review_title,
	review_content,
	img_link,
	product_link,
	COUNT(*) AS duplicate_count
FROM amazon_products_raw
GROUP BY 
	product_id,
	product_name,
	category,
	discounted_price,
	actual_price,
	discount_percentage,
	rating,
	rating_count,
	about_product,
	user_id,
	user_name,
	review_id,
	review_title,
	review_content,
	img_link,
	product_link
HAVING COUNT(*) > 1;

-- investigating what changes with different things to group by omitted -> result is 19 duplicate products
SELECT 
	product_id,
	product_name,
	category,
	discounted_price,
	actual_price,
	discount_percentage,
	rating,
	rating_count,
	about_product,
	user_id,
	user_name,
	review_id,
	review_title,
	review_content,
	img_link,
	product_link,
	COUNT(*) AS duplicate_count
FROM amazon_products_raw
GROUP BY 
	product_id,
	product_name,
	category,
	discounted_price,
	actual_price,
	discount_percentage,
	rating,
	rating_count,
	about_product,
	user_id,
	user_name,
	review_id,
	review_title,
	review_content,
	img_link
HAVING COUNT(*) > 1;

--more investigation --> w/o every other possibility result = 0
SELECT 
	product_id,
	product_name,
	category,
	discounted_price,
	actual_price,
	discount_percentage,
	rating,
	rating_count,
	about_product,
	user_id,
	user_name,
	review_id,
	review_title,
	review_content
	img_link,
	product_link,
	COUNT(*) AS duplicate_count
FROM amazon_products_raw
GROUP BY 
	product_id,
	product_name,
	category,
	discounted_price,
	actual_price,
	discount_percentage,
	rating,
	rating_count,
	about_product,
	user_id,
	user_name,
	review_id,
	review_title,
	review_content,
	--img_link,
	product_link
HAVING COUNT(*) > 1;

--investigating 19 duplicate id's w/o product_link
SELECT 
	product_id,
	product_name,
	product_link,
	COUNT(*) as record_count
FROM amazon_products_raw AS apr
WHERE product_id IN (
	SELECT apr.product_id
	FROM amazon_products_raw AS apr
	GROUP BY
		product_id,
		product_name,
		category,
		discounted_price,
		actual_price,
		discount_percentage,
		rating,
		rating_count,
		about_product,
		user_id,
		user_name,
		review_id,
		review_title,
		review_content,
		img_link 
	HAVING COUNT(*) > 1
)
GROUP BY product_id, product_name, product_link
ORDER BY product_id;

--ensuring everything else is exactly the same and it is just the url ref
SELECT 
	product_id,
	COUNT(*) AS total_records,
	COUNT(DISTINCT discounted_price) AS unique_discounted_prices,
	COUNT(DISTINCT actual_price) AS unique_actual_prices,
	COUNT(DISTINCT rating) AS unique_ratings,
	COUNT(DISTINCT rating_count) AS unique_rating_counts,
	COUNT(DISTINCT discount_percentage) AS unique_discounts
FROM amazon_products_raw 
GROUP BY product_id 
HAVING COUNT(*) > 1
ORDER BY total_records DESC;

-- investigating the 4 products with differences in fields from prev query
SELECT 
	product_id,
	product_name,
	discounted_price,
	actual_price,
	discount_percentage,
	rating,
	rating_count
FROM amazon_products_raw 
WHERE product_id IN (
	'B096MSW6CT',
    'B0B5LVS732',
    'B0B5B6PQCT',
    'B09MT84WV5'
)
ORDER BY product_id;

--two missing rating counts
SELECT *
FROM amazon_products_raw 
WHERE rating_count IS NULL OR rating_count = '';

--investigate rating column
SELECT DISTINCT rating
FROM amazon_products_raw
ORDER BY rating;

--finding the record with the invalid rating of | -> B08L12N5H1
SELECT 
	product_id, 
	product_name,
	rating,
	rating_count
FROM amazon_products_raw apr 
WHERE rating = '|';

-- making clean table
CREATE TABLE amazon_products_clean AS
SELECT
    product_id,
    product_name,
    category,
    CAST(
        REPLACE(REPLACE(REPLACE(TRIM(discounted_price), '₹', ''), ',', ''), ' ', '')
        AS REAL
    ) AS discounted_price,
    CAST(
        REPLACE(REPLACE(REPLACE(TRIM(actual_price), '₹', ''), ',', ''), ' ', '')
        AS REAL
    ) AS actual_price,
    CAST(
        REPLACE(TRIM(discount_percentage), '%', '')
        AS REAL
    ) AS discount_percentage,  
    CAST (
    	CASE
        	WHEN TRIM(rating) = '|' OR TRIM(rating) = ''
        	THEN NULL
        	ELSE TRIM(rating)
    	END
    AS REAL) AS rating,
    CAST(
        NULLIF(REPLACE(TRIM(rating_count), ',', ''), '')
        AS INTEGER
    ) AS rating_count,
    about_product,
    user_id,
    user_name,
    review_id,
    review_title,
    review_content,
    img_link,
    product_link
FROM amazon_products_raw;

SELECT COUNT(*)
FROM amazon_products_clean;

PRAGMA table_info(amazon_products_clean);

--check for missing/invalid values in new table
SELECT 
	SUM(CASE WHEN rating IS NULL THEN 1 ELSE 0 END) AS missing_ratings,
	SUM(CASE WHEN rating_count IS NULL THEN 1 ELSE 0 END) AS missing_rating_counts,
	SUM(CASE WHEN discounted_price IS NULL THEN 1 ELSE 0 END) AS missing_discounted_prices,
	SUM(CASE WHEN actual_price IS NULL THEN 1 ELSE 0 END) AS missing_actual_prices
FROM amazon_products_clean;

--preview new values
SELECT product_id, discounted_price, actual_price, discount_percentage, rating, rating_count
FROM amazon_products_clean
LIMIT 10;

--ensuring no negatives --> returns 0!
SELECT *
FROM amazon_products_clean
WHERE discounted_price < 0
	OR actual_price < 0
	OR discount_percentage < 0
	OR discount_percentage > 100
	OR rating < 0
	OR rating > 5;

--validation check --> returns nothing
SELECT * 
FROM amazon_products_clean
WHERE discounted_price < 0 
	OR actual_price < 0
	OR discount_percentage < 0
	OR discount_percentage > 100
	OR rating < 0
	OR rating > 5;
