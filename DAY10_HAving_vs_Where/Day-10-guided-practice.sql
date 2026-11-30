-- ============================================================
-- SQL in 30 Days | Day 10: HAVING vs WHERE | Guided practice
-- Database: PostgreSQL (database: sqlcourse). Tables: customers, products,
-- orders, order_items.
-- How to run: in pgAdmin open Query Tool, click inside ONE query, select it
-- and press F5. Queries that fail on purpose are commented out; remove the
-- leading "-- " to try them.
-- ============================================================

-- ============================================================
-- Step 1: Warm-up: GROUP BY recap
-- ============================================================
-- Yesterday you built one summary row per group. Run this first so today starts from a known place.

SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city
ORDER BY city;

-- Notice: One row per city. COUNT(*) counts the customers inside each group. Every city shows up, even cities with a single customer.


-- ============================================================
-- Step 2: The problem: WHERE cannot filter groups
-- ============================================================
-- We only want cities with MORE THAN ONE customer. The obvious attempt is to put the condition in WHERE. It fails on purpose:

-- FAILS ON PURPOSE. Remove the leading '-- ' to run it.
-- Expected PostgreSQL error: ERROR: aggregate functions are not allowed in WHERE
-- SQLite: Runtime error: misuse of aggregate: COUNT()
-- SELECT city, COUNT(*) AS customer_count
-- FROM customers
-- WHERE COUNT(*) > 1
-- GROUP BY city;

-- Notice: WHERE runs BEFORE the groups exist, so there is no count to test yet. We need a filter that runs AFTER grouping.


-- ============================================================
-- Step 3: HAVING filters groups
-- ============================================================
-- HAVING is WHERE for groups. It goes right after GROUP BY and may use aggregate functions.

SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city
HAVING COUNT(*) > 1
ORDER BY city;

-- Notice: Cities with only one customer have disappeared. Every row that is left has customer_count of 2 or more.


-- ============================================================
-- Step 4: HAVING with SUM
-- ============================================================
-- HAVING works with any aggregate, not just COUNT. Which products have sold at least 3 units in total?

SELECT product_id, SUM(quantity) AS units_sold
FROM order_items
GROUP BY product_id
HAVING SUM(quantity) >= 3
ORDER BY units_sold DESC, product_id;

-- Notice: The condition tests the group total (SUM), not any single order line. A product with several small lines can still pass.


-- ============================================================
-- Step 5: WHERE and HAVING together
-- ============================================================
-- Use both in one query. WHERE throws away individual rows first; HAVING then judges the groups that are built from the surviving rows.

SELECT product_id,
       SUM(quantity * unit_price) AS revenue
FROM order_items
WHERE quantity >= 2
GROUP BY product_id
HAVING SUM(quantity * unit_price) > 1000
ORDER BY revenue DESC;

-- Notice: Order lines with quantity 1 are never added into the revenue. WHERE changes WHAT goes into each group; HAVING decides WHICH groups stay.


-- ============================================================
-- Step 6: Row filter or group filter?
-- ============================================================
-- Both queries below return the same rows, because city is a plain column. The first one is the better habit.

-- A: filter rows early with WHERE (preferred)
SELECT city, COUNT(*) AS customer_count
FROM customers
WHERE city = 'Pune'
GROUP BY city;

-- B: same result, but filtering after grouping
SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city
HAVING city = 'Pune';

-- Notice: Rule of thumb: if the condition does not need an aggregate, use WHERE. The database does less work and the intent is clearer.


-- ============================================================
-- Step 7: Several conditions in HAVING
-- ============================================================
-- Combine aggregate conditions with AND / OR, exactly like in WHERE.

SELECT category,
       COUNT(*) AS product_count,
       ROUND(AVG(price), 2) AS avg_price
FROM products
GROUP BY category
HAVING COUNT(*) >= 2
   AND AVG(price) > 500
ORDER BY avg_price DESC;

-- Notice: A category must pass BOTH tests: at least 2 products and an average price above 500.


-- ============================================================
-- Step 8: The alias trap
-- ============================================================
-- In ORDER BY you can use a column alias. Can you use one in HAVING? In PostgreSQL, no. This fails on purpose:

-- FAILS ON PURPOSE. Remove the leading '-- ' to run it.
-- Expected PostgreSQL error: ERROR: column "customer_count" does not exist
-- SQLite: SQLite accepts this query (a SQLite extension). Do not rely on it.
-- SELECT city, COUNT(*) AS customer_count
-- FROM customers
-- GROUP BY city
-- HAVING customer_count > 1;

-- Notice: HAVING runs before SELECT, so the alias does not exist yet. The fix is to repeat the aggregate: HAVING COUNT(*) > 1 (as in Step 3).


-- ============================================================
-- Step 9: HAVING and NULL
-- ============================================================
-- Remember COUNT(*) counts rows and COUNT(email) skips NULLs. Comparing them finds groups that contain missing emails.

SELECT city,
       COUNT(*)     AS customers,
       COUNT(email) AS with_email
FROM customers
GROUP BY city
HAVING COUNT(*) > COUNT(email)
ORDER BY city;

-- Notice: Customer 7 has a NULL email, so customer 7's city must appear in this result. Cities where every customer has an email are filtered out.


-- ============================================================
-- Step 10: Who ordered more than once?
-- ============================================================
-- Back to the shop: which customers have placed 2 or more orders?

SELECT customer_id, COUNT(*) AS order_count
FROM orders
GROUP BY customer_id
HAVING COUNT(*) >= 2
ORDER BY order_count DESC, customer_id;

-- Notice: Customers 7 and 8 have no orders, so they have no rows to group and can never appear here. HAVING can only remove groups; it cannot create a group (or a zero count) for customers who are missing from the table.


