-- ============================================================
-- SQL in 30 Days | Day 10: HAVING vs WHERE | Exercises (with solutions)
-- Database: PostgreSQL (database: sqlcourse). Tables: customers, products,
-- orders, order_items.
-- How to run: in pgAdmin open Query Tool, click inside ONE query, select it
-- and press F5. Queries that fail on purpose are commented out; remove the
-- leading "-- " to try them.
-- ============================================================

-- ============================================================
-- Exercise 1 (Easy): Busy cities
-- ============================================================
-- From customers, list every city that has at least 2 customers. Show city and customer_count.
-- Check: Every row shows customer_count of 2 or more. You get no more rows than the plain GROUP BY city query from Step 1.

SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city
HAVING COUNT(*) >= 2
ORDER BY city;


-- ============================================================
-- Exercise 2 (Easy): Repeat customers
-- ============================================================
-- From orders, find the customers who placed at least 2 orders. Show customer_id and order_count, most orders first.
-- Check: Customers 7 and 8 are not in the result. The order_count values add up to at most 8 (there are 8 orders).

SELECT customer_id, COUNT(*) AS order_count
FROM orders
GROUP BY customer_id
HAVING COUNT(*) >= 2
ORDER BY order_count DESC, customer_id;


-- ============================================================
-- Exercise 3 (Easy-Medium): Premium categories
-- ============================================================
-- From products, show each category whose average price is above 500. Show category and avg_price (rounded to 2 decimals).
-- Check: Every avg_price in your result is above 500. There are at most as many rows as there are categories.

SELECT category, ROUND(AVG(price), 2) AS avg_price
FROM products
GROUP BY category
HAVING AVG(price) > 500
ORDER BY avg_price DESC;


-- ============================================================
-- Exercise 4 (Medium): Best sellers
-- ============================================================
-- From order_items, find the products with a total of at least 3 units sold. Show product_id and units_sold, highest first.
-- Check: Every units_sold is 3 or more. At most 8 rows come back (there are 8 products).

SELECT product_id, SUM(quantity) AS units_sold
FROM order_items
GROUP BY product_id
HAVING SUM(quantity) >= 3
ORDER BY units_sold DESC, product_id;


-- ============================================================
-- Exercise 5 (Medium): WHERE first, then HAVING
-- ============================================================
-- From order_items, ignore lines with unit_price below 100. For each product_id, count the remaining lines (line_count) and add up the units (units). Keep only products with at least 2 such lines.
-- Check: Every line_count is 2 or more. The line_count values add up to at most 12 (there are 12 order lines).

SELECT product_id,
       COUNT(*)      AS line_count,
       SUM(quantity) AS units
FROM order_items
WHERE unit_price >= 100
GROUP BY product_id
HAVING COUNT(*) >= 2
ORDER BY line_count DESC, product_id;


-- ============================================================
-- Exercise 6 (Medium-Hard): Missing emails by city
-- ============================================================
-- Find the cities that contain at least one customer with a NULL email. Show city and missing_emails (how many customers in that city have no email).
-- Check: Customer 7's city is in the result. Every missing_emails value is 1 or more.

SELECT city,
       COUNT(*) - COUNT(email) AS missing_emails
FROM customers
GROUP BY city
HAVING COUNT(*) - COUNT(email) >= 1
ORDER BY city;


-- ============================================================
-- Exercise 7 (Hard): Order history summary
-- ============================================================
-- From orders, for each customer with at least 2 orders show customer_id, order_count, first_order (earliest order_date) and last_order (latest order_date). Put the most recent last_order first.
-- Check: Customers 7 and 8 are absent. In every row first_order is on or before last_order.

SELECT customer_id,
       COUNT(*)        AS order_count,
       MIN(order_date) AS first_order,
       MAX(order_date) AS last_order
FROM orders
GROUP BY customer_id
HAVING COUNT(*) >= 2
ORDER BY last_order DESC, customer_id;


-- ============================================================
-- Stretch goal: Busy signup years
-- ============================================================
-- Which years had at least 2 customer signups? Show signup_year and signups, most signups first. (Hint: EXTRACT(YEAR FROM signup_date); in SQLite use strftime('%Y', signup_date).)
-- Check: Every signups value is 2 or more, and the signups values add up to at most 8.

SELECT EXTRACT(YEAR FROM signup_date) AS signup_year,
       COUNT(*) AS signups
FROM customers
GROUP BY EXTRACT(YEAR FROM signup_date)
HAVING COUNT(*) >= 2
ORDER BY signups DESC, signup_year;

-- SQLite version (use this instead if you chose the SQLite path):
-- SELECT strftime('%Y', signup_date) AS signup_year,
--        COUNT(*) AS signups
-- FROM customers
-- GROUP BY strftime('%Y', signup_date)
-- HAVING COUNT(*) >= 2
-- ORDER BY signups DESC, signup_year;
