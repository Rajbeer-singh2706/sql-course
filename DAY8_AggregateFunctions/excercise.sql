-- Excercise ---------
--EX1: How many customers are in the customers table?
select count(*) as total_customer from customers;

--EX2: How many rows are in order_items?
select count(*) as total_row from order_items;

-- EX 3: How many customers have an email on file, and 
-- how many have none? Return both numbers in one query, with aliases.
SELECT 
  count(email) as  with_email,
  count(*) - count(email) AS without_email
from customers; 

-- EX4: From products, 
-- return the cheapest price,
-- the highest price and the 
-- average price (rounded to 2 decimals) in one query, with aliases cheapest, priciest, avg_price.

SELECT 
  MIN(price) AS cheapest,
  MAX(price) AS priciest,
  ROUND(AVG(price), 2) AS avg_price
FROM products;

-- EX5: From order_items, 
-- return total units sold and total revenue (quantity × unit_price) in one query.
SELECT 
   SUM(quantity) AS  units_sold,
   SUM(quantity * unit_price) AS revenue
FROM order_items;


-- EX6:  From orders, 
-- return the number of orders, 
-- the date of the first order and 
-- the date of the latest order.

SELECT 
   COUNT(*) AS orders,
   MIN(order_date) AS first_order,
   MAX(order_date) as lastest_order
FROM orders;

-- Exercise 7
-- How many different customers have placed at least one order? 
-- Then explain why the answer cannot be 8, even though there are 8 customers.

SELECT 
  COUNT(DISTINCT customer_id) as customer_who_ordered
FROM orders;

--- Exercise 8
-- For orders 1001 to 1004 only, return the revenue and the number of order lines. 
-- Then, as a check,confirm that the revenue divided by the number of lines equals 
-- the average line value you get from AVG(quantity * unit_price) on the same rows.

SELECT 
  SUM(quantity * unit_price) AS revenue,
  COUNT(*) as line_count ,
  AVG(quantity * unit_price) as avg_line_value1,
  sum(quantity * unit_price) / count(*) AS avg_line_value2
FROM order_items
WHERE order_id BETWEEN 1001 and 1004;


---- STRECH GOAL
--a
SELECT
  COUNT(*) as total_customers,
  COUNT(email) as customer_with_email,
  round( 100.0 * count(email) / COUNT(*) , 1) as pct_with_email
FROM customers


-- (b) Using the NULL demo from Part 1, 
-- write a query that shows AVG(x) next to SUM(x) / COUNT(*). 
-- Which one is wrong for "the average of the real values", and why? 

-- (c) Run 
-- SELECT COUNT(*), SUM(price), AVG(price) FROM products WHERE price > 100000;
-- and explain every value you see.

select * from products;
SELECT 
	COUNT(*),
	SUM(price), 
	AVG(price) 
FROM products WHERE price > 100000;

