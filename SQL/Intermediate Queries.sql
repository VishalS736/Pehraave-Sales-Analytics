-- COUNT()

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM orders;

-- SUM()

SELECT SUM(sales) AS total_sales
FROM orders;

SELECT SUM(profit) AS total_profit
FROM orders;

SELECT SUM(quantity) AS total_quantity_sold
FROM orders;

-- AVG()

SELECT AVG(sales) AS average_sales
FROM orders;

SELECT AVG(profit) AS average_profit
FROM orders;

SELECT AVG(customer_rating) AS average_rating
FROM orders;

-- AVG()

SELECT AVG(sales) AS average_sales
FROM orders;

SELECT AVG(profit) AS average_profit
FROM orders;

SELECT AVG(customer_rating) AS average_rating
FROM orders;

-- MAX()

SELECT MAX(sales) AS highest_sale
FROM orders;

SELECT MAX(profit) AS highest_profit
FROM orders;

SELECT MAX(customer_rating) AS highest_rating
FROM orders;

-- GROUP BY

SELECT
    product_category,
    SUM(sales) AS total_sales
FROM orders
GROUP BY product_category;

SELECT
    payment_method,
    COUNT(*) AS total_orders
FROM orders
GROUP BY payment_method;

SELECT
    customer_type,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_type;

-- HAVING

SELECT
    product_category,
    SUM(sales) AS total_sales
FROM orders
GROUP BY product_category
HAVING SUM(sales) > 100000;

SELECT
    payment_method,
    COUNT(*) AS total_orders
FROM orders
GROUP BY payment_method
HAVING COUNT(*) > 100;