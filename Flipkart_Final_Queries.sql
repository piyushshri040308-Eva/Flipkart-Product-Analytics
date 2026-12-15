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