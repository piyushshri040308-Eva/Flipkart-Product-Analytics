USE flipkart_db;

SHOW TABLES;

SELECT COUNT(*) AS total_products
FROM flipkart_db.flipkart_other_products;

USE flipkart_db;

SELECT COUNT(*) AS total_products
FROM flipkart_final_products;

SELECT
    COUNT(*) AS total_products,
    ROUND(AVG(discount_price), 2) AS average_price,
    ROUND(AVG(rating), 2) AS average_rating,
    ROUND(AVG(discount_percentage), 2) AS average_discount
FROM flipkart_final_products;

-- Category Wise Products
SELECT category, COUNT(*) AS total_products
FROM flipkart_final_products
GROUP BY category
ORDER BY total_products DESC;

-- Top 10 Brands
SELECT brand, COUNT(*) AS total_products
FROM flipkart_final_products
GROUP BY brand
ORDER BY total_products DESC
LIMIT 10;

-- Category Wise Average Discount
SELECT category,
ROUND(AVG(discount_percentage), 2) AS average_discount
FROM flipkart_final_products
GROUP BY category;

-- Stock Status Distribution
SELECT stock_status, COUNT(*) AS total_products
FROM flipkart_final_products
GROUP BY stock_status;

-- Price Analysis
SELECT MIN(discount_price) AS minimum_price,
MAX(discount_price) AS maximum_price,
ROUND(AVG(discount_price), 2) AS average_price
FROM flipkart_final_products;

-- Highly Rated Products
SELECT *
FROM flipkart_final_products
WHERE rating >= 4.0;

-- Categories Having More Than 100 Products
SELECT category, COUNT(*) AS total_products
FROM flipkart_final_products
GROUP BY category
HAVING COUNT(*) > 100;

-- Products Above Average Price
SELECT *
FROM flipkart_final_products
WHERE discount_price > (
    SELECT AVG(discount_price)
    FROM flipkart_final_products
);

-- Category Comparison Using JOIN
SELECT p.category, COUNT(*) AS total_products,
c.average_rating
FROM flipkart_final_products p
JOIN (
    SELECT category,
    ROUND(AVG(rating), 2) AS average_rating
    FROM flipkart_final_products
    GROUP BY category
) c ON p.category = c.category
GROUP BY p.category, c.average_rating;

-- Combine Categories Using UNION
SELECT category FROM flipkart_final_products
UNION
SELECT category FROM flipkart_other_products;