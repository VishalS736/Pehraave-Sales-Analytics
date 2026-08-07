-- INNER JOIN

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.product_name,
    o.sales
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

-- LEFT JOIN

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

-- CASE

SELECT
    order_id,
    sales,
    CASE
        WHEN sales >= 5000 THEN 'High'
        WHEN sales >= 2000 THEN 'Medium'
        ELSE 'Low'
    END AS sales_category
FROM orders;

-- Subquery

SELECT *
FROM orders
WHERE sales >
(
    SELECT AVG(sales)
    FROM orders
);

-- Common Table Expression (CTE)

WITH Sales_CTE AS
(
    SELECT
        product_category,
        SUM(sales) AS total_sales
    FROM orders
    GROUP BY product_category
)

SELECT *
FROM Sales_CTE;

-- ROW_NUMBER()

SELECT
    product_name,
    sales,
    ROW_NUMBER() OVER(ORDER BY sales DESC) AS row_num
FROM orders;

-- RANK()

SELECT
    product_name,
    sales,
    RANK() OVER(ORDER BY sales DESC) AS sales_rank
FROM orders;

-- DENSE_RANK()

SELECT
    product_name,
    sales,
    DENSE_RANK() OVER(ORDER BY sales DESC) AS sales_rank
FROM orders;

-- Running Total

SELECT
    order_date,
    sales,
    SUM(sales) OVER(ORDER BY order_date) AS running_sales
FROM orders;

-- Partition By

SELECT
    product_category,
    product_name,
    sales,
    RANK() OVER(
        PARTITION BY product_category
        ORDER BY sales DESC
    ) AS category_rank
FROM orders;