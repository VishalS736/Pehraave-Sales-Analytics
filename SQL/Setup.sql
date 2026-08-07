CREATE DATABASE Pehraave;
USE Pehraave;

-- Create Customers Table

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100),
    signup_date DATE,
    customer_type VARCHAR(50),
    instagram_customer VARCHAR(10)
);

-- Create Orders Table

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    ship_date DATE,
    delivery_date DATE,
    customer_id INT,
    product_category VARCHAR(100),
    product_name VARCHAR(255),
    size VARCHAR(20),
    color VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10,2),
    discount_percent DECIMAL(5,2),
    sales DECIMAL(12,2),
    cost DECIMAL(12,2),
    profit DECIMAL(12,2),
    payment_method VARCHAR(50),
    order_source VARCHAR(50),
    shipping_city VARCHAR(100),
    shipping_state VARCHAR(100),
    shipping_country VARCHAR(100),
    shipping_cost DECIMAL(10,2),
    order_status VARCHAR(50),
    customer_rating DECIMAL(3,2),
    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);
