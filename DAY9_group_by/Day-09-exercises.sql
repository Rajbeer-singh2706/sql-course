-- SQL in 30 Days | Day 9: GROUP BY | Exercises (with solutions)
-- Try each exercise yourself first. The solution is under each one.
-- Use the "Check" line to verify your own result without peeking.


-- Exercise 1 (Easy)
-- How many products are in each category? Show category and product_count.
-- Check: The product_count values add up to 8.
-- Solution: 



-- Exercise 2 (Easy)
-- What is the total quantity sold of each product? Use order_items.
-- Show product_id and units_sold.
-- Check: At most 8 rows, every product_id between 101 and 108.
-- SOLUTION: 



-- Exercise 3 (Easy)
-- How many orders has each customer placed? Show customer_id and
-- orders_placed, most orders first.
-- Check: Customers 7 and 8 do not appear. Counts add up to 8; first row has the largest count.
-- SOLUTION: 



-- Exercise 4 (Medium)
-- What is the total value of each order (quantity * unit_price, summed)?
-- Show order_id and order_total, biggest first.
-- Check: At most 8 rows; the first row has the largest order_total.
-- SOLUTION: 




-- Exercise 5 (Medium)
-- For each city, show how many customers live there (customers) and how
-- many of them have an email (with_email).
-- Check: customers adds up to 8, with_email adds up to 7. Exactly one city shows with_email one lower than customers (customer 7's city).
-- SOLUTION: 




-- Exercise 6 (Medium)
-- Looking only at order_items lines with quantity of 2 or more, how many
-- such lines does each product have? Name it big_lines, most first.
-- Check: big_lines adds up to at most 12; no product appears twice.
-- SOLUTION: 



-- Exercise 7 (Hard)
-- For each customer who has placed orders, show orders_placed,
-- first_order (earliest order_date) and last_order (latest).
-- Check: orders_placed adds up to 8; customers 7 and 8 are absent; in every row first_order is not later than last_order.
-- SOLUTION: 



-- Exercise 8 (Hard)
-- Debug this query. It should show how many orders each customer has in
-- each status. Find the error and fix it.
SELECT 
    customer_id, status, COUNT(*)
FROM orders
GROUP BY customer_id;

-- Check: After your fix, order_count adds up to 8.
-- SOLUTION: 



-- ------------------------------------------------------------
-- STRETCH GOAL
-- ------------------------------------------------------------
-- (1) Which city has the most customers? Return only that one row.
--     What goes wrong if two cities tie?
-- SOLUTION: 



-- (2) Customers per signup year (PostgreSQL).
--     If PostgreSQL complains about the type, use
--     EXTRACT(YEAR FROM CAST(signup_date AS DATE)) instead.
-- SOLUTION: 


-- SQLite version of (2):
-- SELECT strftime('%Y', signup_date) AS signup_year,
--        COUNT(*) AS customer_count
-- FROM customers
-- GROUP BY strftime('%Y', signup_date)
-- ORDER BY signup_year;

-- (3) The same customers-per-city query using column positions.
--     Why do many teams avoid GROUP BY 1 in real projects?
-- SOLUTION: 
