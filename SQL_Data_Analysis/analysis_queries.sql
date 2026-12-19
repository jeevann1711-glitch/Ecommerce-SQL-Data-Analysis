-- Project: E-Commerce Sales and Customer Analytics
- SQL for Data Analysis


-- SECTION 1: BASIC SQL

-- Query 1: Display all customers (SELECT)
SELECT * FROM customers;

-- Query 2: Filter products above INR 1000 (WHERE)
SELECT product_name, category, price
FROM products
WHERE price > 1000;

-- Query 3: Display the 10 most expensive products (ORDER BY)
SELECT product_name, price
FROM products
ORDER BY price DESC
LIMIT 10;

-- Query 4: Calculate the total number of customers (COUNT)
SELECT COUNT(*) AS total_customers
FROM customers;

-- Query 5: Count products in each category (GROUP BY)
SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category;

-- Query 6: Analyze average, minimum and maximum product prices
SELECT category,
       ROUND(AVG(price), 2) AS average_price,
       MIN(price) AS minimum_price,
       MAX(price) AS maximum_price
FROM products
GROUP BY category;

-- SECTION 2: SQL JOINS

-- Query 7: Combine orders with customer details (INNER JOIN)
SELECT o.order_id, c.customer_name,
       c.city, o.order_date, o.order_status
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id;

-- Query 8: Identify customers without any orders (LEFT JOIN)
SELECT c.customer_id, c.customer_name, c.city
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Query 9: Identify products never ordered (RIGHT JOIN)
SELECT p.product_id, p.product_name
FROM order_items i
RIGHT JOIN products p
ON i.product_id = p.product_id
WHERE i.item_id IS NULL;

-- SECTION 3: BUSINESS ANALYSIS

-- Query 10: Calculate total revenue from delivered orders (SUM)
SELECT SUM(i.quantity * i.unit_price) AS total_revenue
FROM order_items i
JOIN orders o
ON i.order_id = o.order_id
WHERE o.order_status = 'Delivered';

-- Query 11: Analyze monthly delivered sales revenue
SELECT SUBSTR(o.order_date, 1, 7) AS month,
       SUM(i.quantity * i.unit_price) AS revenue
FROM orders o
JOIN order_items i
ON o.order_id = i.order_id
WHERE o.order_status = 'Delivered'
GROUP BY SUBSTR(o.order_date, 1, 7)
ORDER BY month;

-- Query 12: Calculate revenue by product category
SELECT p.category,
       SUM(i.quantity * i.unit_price) AS revenue
FROM products p
JOIN order_items i ON p.product_id = i.product_id
JOIN orders o ON i.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY revenue DESC;

-- Query 13: Identify the top 5 products ranked by delivered revenue
SELECT p.product_name,
       SUM(i.quantity) AS units_sold,
       SUM(i.quantity * i.unit_price) AS revenue
FROM products p
JOIN order_items i ON p.product_id = i.product_id
JOIN orders o ON i.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC
LIMIT 5;

-- Query 14: Identify the top 5 customers by delivered-order spending
SELECT c.customer_name,
       SUM(i.quantity * i.unit_price) AS total_spending
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items i ON o.order_id = i.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC
LIMIT 5;

-- Query 15: Identify repeat customers with multiple delivered orders (HAVING)
SELECT c.customer_name,
       COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC;

-- SECTION 4: SUBQUERIES

-- Query 16: Identify products priced above the overall average
SELECT product_name, category, price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

-- Query 17: Identify customers with at least one delivered order
SELECT customer_name, city
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    WHERE order_status = 'Delivered'
);

-- SECTION 5: ADVANCED ANALYSIS AND VIEWS

-- Query 18: Calculate percentage distribution of order statuses
SELECT order_status,
       COUNT(*) AS total_orders,
       ROUND(100.0 * COUNT(*) /
       (SELECT COUNT(*) FROM orders), 2) AS percentage
FROM orders
GROUP BY order_status;

-- Query 19: Analyze successful payments by payment method
SELECT payment_method,
       COUNT(*) AS total_payments,
       SUM(amount) AS total_amount
FROM payments
WHERE payment_status = 'Paid'
GROUP BY payment_method
ORDER BY total_amount DESC;

-- Query 20: Create a reusable category sales view and display its output
CREATE VIEW IF NOT EXISTS category_sales AS
SELECT p.category,
       SUM(i.quantity * i.unit_price) AS revenue
FROM products p
JOIN order_items i ON p.product_id = i.product_id
JOIN orders o ON i.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category;

SELECT * FROM category_sales;

-- SECTION 6: QUERY OPTIMIZATION

-- Query 21: Inspect the execution plan before creating the date index
-- If repeating the experiment, first run: DROP INDEX IF EXISTS idx_orders_date;
EXPLAIN QUERY PLAN
SELECT *
FROM orders
WHERE order_date = '2026-10-15';

-- Query 22: Create an index on order_date to support date-based searches
CREATE INDEX IF NOT EXISTS idx_orders_date
ON orders(order_date);

-- Query 23: Inspect the same execution plan after creating the index
EXPLAIN QUERY PLAN
SELECT *
FROM orders
WHERE order_date = '2026-10-15';


