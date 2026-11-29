-- SQL in 30 Days | Day 9: GROUP BY | Guided practice
-- Run each query on its own in pgAdmin: select it, then press F5.
-- Read the "Notice" comment before moving to the next step.
-- Queries that fail on purpose (Step 12) are commented out so they
-- do not stop a "run all". Remove the leading -- to try them.

-- ------------------------------------------------------------
-- Step 1: Warm-up, one aggregate over the whole table
-- ------------------------------------------------------------
SELECT 
  COUNT(*) AS total_orders
FROM orders;
-- Notice: One row, one number: 8. With no GROUP BY, all rows form a single pile.

-- ------------------------------------------------------------
-- Step 2: Customers per city
-- ------------------------------------------------------------
SELECT 
  city, COUNT(*) AS customer_count
FROM customers
GROUP BY city;
-- Notice: One row per distinct city. customer_count adds up to 8, because every customer lands in exactly one pile.

-- ------------------------------------------------------------
-- Step 3: Orders per status
-- ------------------------------------------------------------
SELECT 
  status, COUNT(*) AS order_count
FROM orders
GROUP BY status;
-- Notice: Same pattern, different column. Change the grouping column and the story changes. The counts add up to 8.

-- ------------------------------------------------------------
-- Step 4: Orders per customer
-- ------------------------------------------------------------
SELECT 
  customer_id, COUNT(*) AS orders_placed
FROM orders
GROUP BY customer_id;
-- Notice: Customers 7 and 8 are missing: 
-- GROUP BY only builds piles for values that exist in THIS table. The counts add up to 8.

-- ------------------------------------------------------------
-- Step 5: Revenue per order (an expression inside SUM)
-- ------------------------------------------------------------
SELECT order_id,
       SUM(quantity * unit_price) AS order_total
FROM order_items
GROUP BY order_id;
-- Notice: You can aggregate an expression, not just a column. At most 8 rows come back, 
-- one per order that has items.

-- ------------------------------------------------------------
-- Step 6: Several aggregates at once
-- ------------------------------------------------------------
SELECT category,
       COUNT(*) AS product_count,
       ROUND(CAST(AVG(price) AS NUMERIC), 2) AS avg_price
FROM products
GROUP BY category;
-- Notice: Any number of aggregates can share one GROUP BY. ROUND(CAST(... AS NUMERIC), 2) tidies the average. product_count adds up to 8.

-- ORder of Execution
--1		  2		     3 		        4		   5
-- FROM --> WHERE  -->  GROUP BY -->  SELECT --> ORDER BY  
-- ------------------------------------------------------------
-- Step 7: WHERE filters rows BEFORE grouping
-- ------------------------------------------------------------
SELECT 
  product_id, 
  SUM(quantity) AS units_sold
FROM order_items
WHERE quantity >= 2
GROUP BY product_id;
-- Notice: Only lines with quantity of 2 or more are grouped. 
-- WHERE removes rows first, then GROUP BY builds piles.

-- ------------------------------------------------------------
-- Step 8: Group by two columns
-- ------------------------------------------------------------
SELECT 
  customer_id, status, 
  COUNT(*) AS order_count
FROM orders
GROUP BY customer_id, status;
-- Notice: A pile is now a unique PAIR of customer_id and status. 
-- More grouping columns = smaller piles, more rows. 
-- Counts add up to 8.

-- ------------------------------------------------------------
-- Step 9: Sort the groups
-- ------------------------------------------------------------
SELECT 
   customer_id, 
   COUNT(*) AS orders_placed
FROM orders
GROUP BY customer_id
ORDER BY orders_placed DESC;
-- Notice: ORDER BY can use a SELECT alias or the aggregate itself. Without ORDER BY the order of groups is not guaranteed.

-- ------------------------------------------------------------
-- Step 10: COUNT(*) vs COUNT(column), with a NULL
-- ------------------------------------------------------------
SELECT COUNT(*) AS all_rows,
       COUNT(email) AS with_email
FROM customers;
-- Notice: 8 rows, but COUNT(email) is 7: customer 7's email is NULL. 
-- COUNT(column) skips NULLs, COUNT(*) never does.

-- ------------------------------------------------------------
-- Step 11: COUNT(DISTINCT ...) inside groups
-- ------------------------------------------------------------
SELECT status,
       COUNT(*) AS order_count,
       COUNT(DISTINCT customer_id) AS different_customers
FROM orders
GROUP BY status;
-- Notice: COUNT(*) counts orders; COUNT(DISTINCT customer_id) counts different people. The second can never be larger than the first.

-- ------------------------------------------------------------
-- Step 12 (on purpose): two classic errors
-- ------------------------------------------------------------
-- Uncomment ONE at a time and read the error message.

-- 12a: PostgreSQL error: column "customers.name" must appear in the GROUP BY
--      clause or be used in an aggregate function.
--      (SQLite does NOT complain and returns an arbitrary name. Know the rule!)
SELECT 
   city, name, COUNT(*)
FROM customers
GROUP BY city;

-- 12b: PostgreSQL error: aggregate functions are not allowed in WHERE.
--      WHERE runs before groups exist. Filtering groups is HAVING (Day 10).
SELECT 
  customer_id, COUNT(*)
FROM orders
WHERE COUNT(*) > 1
GROUP BY customer_id;
