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