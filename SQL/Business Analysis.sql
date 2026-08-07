-- Total Revenue

SELECT ROUND(SUM(sales),2) AS total_revenue
FROM orders;

-- Total Profit

SELECT ROUND(SUM(profit),2) AS total_profit
FROM orders;

-- Total Orders

SELECT COUNT(order_id) AS total_orders
FROM orders;

-- Total Customers

SELECT COUNT(customer_id) AS total_customers
FROM customers;

-- Average Order Value

SELECT ROUND(AVG(sales),2) AS average_order_value
FROM orders;

-- Top 10 Selling Products

SELECT
    product_name,
    SUM(quantity) AS total_quantity
FROM orders
GROUP BY product_name
ORDER BY total_quantity DESC
LIMIT 10;

-- Top 10 Products by Revenue

SELECT
    product_name,
    ROUND(SUM(sales),2) AS revenue
FROM orders
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 10;

-- Top 10 Customers by Revenue

SELECT
    c.customer_id,
    CONCAT(c.first_name,' ',c.last_name) AS customer_name,
    ROUND(SUM(o.sales),2) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, customer_name
ORDER BY total_spent DESC
LIMIT 10;

-- Sales by Category

SELECT
    product_category,
    ROUND(SUM(sales),2) AS revenue
FROM orders
GROUP BY product_category
ORDER BY revenue DESC;

-- Profit by Category

SELECT
    product_category,
    ROUND(SUM(profit),2) AS profit
FROM orders
GROUP BY product_category
ORDER BY profit DESC;

-- Orders by Payment Method

SELECT
    payment_method,
    COUNT(*) AS total_orders
FROM orders
GROUP BY payment_method
ORDER BY total_orders DESC;

-- Revenue by Order Source

SELECT
    order_source,
    ROUND(SUM(sales),2) AS revenue
FROM orders
GROUP BY order_source
ORDER BY revenue DESC;

-- Revenue by State

SELECT
    shipping_state,
    ROUND(SUM(sales),2) AS revenue
FROM orders
GROUP BY shipping_state
ORDER BY revenue DESC;

-- Monthly Sales Trend

SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    ROUND(SUM(sales),2) AS revenue
FROM orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;

-- Monthly Profit Trend

SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    ROUND(SUM(profit),2) AS profit
FROM orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;

-- Highest Rated Products

SELECT
    product_name,
    ROUND(AVG(customer_rating),2) AS average_rating
FROM orders
GROUP BY product_name
ORDER BY average_rating DESC
LIMIT 10;

-- Customer Type Analysis

SELECT
    customer_type,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_type;

-- Profit Margin by Category

SELECT
    product_category,
    ROUND((SUM(profit)/SUM(sales))*100,2) AS profit_margin
FROM orders
GROUP BY product_category
ORDER BY profit_margin DESC;

-- Average Shipping Cost by State

SELECT
    shipping_state,
    ROUND(AVG(shipping_cost),2) AS avg_shipping_cost
FROM orders
GROUP BY shipping_state
ORDER BY avg_shipping_cost DESC;

-- Repeat Customers

SELECT
    customer_id,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > 1
ORDER BY total_orders DESC;
