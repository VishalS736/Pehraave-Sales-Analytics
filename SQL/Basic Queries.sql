/*====================================================
  Project : Pehraave Sales Analysis
====================================================*/

-- SELECT queries

SELECT *
FROM customers;

SELECT *
FROM orders;

SELECT
    first_name,
    last_name,
    city
FROM customers;

SELECT
    product_name,
    sales
FROM orders;

-- DISTINCT

SELECT DISTINCT customer_type
FROM customers;

SELECT DISTINCT product_category
FROM orders;

-- WHERE

SELECT *
FROM customers
WHERE age > 30;

SELECT *
FROM orders
WHERE sales > 5000;

-- ORDER BY

SELECT *
FROM customers
ORDER BY first_name;

SELECT *
FROM customers
ORDER BY age DESC;

SELECT
    product_name,
    sales
FROM orders
ORDER BY sales DESC;

SELECT
    product_name,
    profit
FROM orders
ORDER BY profit DESC;

-- LIMIT

SELECT *
FROM customers
LIMIT 10;

SELECT *
FROM orders
LIMIT 20;

SELECT
    product_name,
    sales
FROM orders
ORDER BY sales DESC
LIMIT 10;

-- WHERE with AND

SELECT *
FROM customers
WHERE age > 30
AND customer_type = 'VIP';

SELECT *
FROM orders
WHERE sales > 5000
AND profit > 1000;

-- WHERE with OR

SELECT *
FROM customers
WHERE city = 'Delhi'
OR city = 'Mumbai';

SELECT *
FROM orders
WHERE payment_method = 'UPI'
OR payment_method = 'Credit Card';

-- LIKE

SELECT *
FROM customers
WHERE first_name LIKE 'A%';

SELECT *
FROM customers
WHERE last_name LIKE '%SINGH';

SELECT *
FROM orders
WHERE product_name LIKE '%Shirt%';

-- BETWEEN

SELECT *
FROM customers
WHERE age BETWEEN 20 AND 30;

SELECT *
FROM orders
WHERE sales BETWEEN 1000 AND 5000;

SELECT *
FROM orders
WHERE order_date BETWEEN '2024-01-01' AND '2024-12-31';

-- IN

SELECT *
FROM customers
WHERE customer_type IN ('VIP', 'Regular');

SELECT *
FROM orders
WHERE payment_method IN ('UPI', 'Credit Card');

-- IS NULL

SELECT *
FROM customers
WHERE age IS NULL;

SELECT *
FROM orders
WHERE customer_rating IS NULL;

-- NOT

SELECT *
FROM customers
WHERE NOT customer_type = 'NEW';

SELECT *
FROM orders
WHERE NOT order_status = 'Delivered';
