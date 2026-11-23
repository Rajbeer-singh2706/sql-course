-- Step 1: Count rows

SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;

-- Step 2: COUNT(*) versus COUNT(column)
SELECT 
 COUNT(*) AS all_customers,
 COUNT(email) AS with_email
FROM customers;

--Step 3: Add an alias and some arithmetic
SELECT 
  COUNT(*) - COUNT(email) AS missing_email
FROM customers;

-- Step 4: MIN, MAX and AVG on prices
SELECT 
	MIN(price) AS cheapest,
	MAX(price) AS priciest,
	AVG(price) AS average_price
FROM products;

-- Step 5: ROUND the average
SELECT 
  ROUND(AVG(price), 2) AS average_price
FROM products;

-- Step 6: SUM and a calculation inside SUM
SELECT 
    SUM(quantity) AS units_sold,
	SUM(quantity * unit_price) AS revenue
FROM order_items;

-- Step 7: MIN and MAX on dates and text
SELECT 
	MIN(order_date) AS first_order,
	MAX(order_date) AS latest_order
FROM orders;

SELECT 
	MIN(name), 
	MAX(name) 
FROM customers; -- alphabetical first and last

-- Step 8: COUNT(DISTINCT ...) and WHERE together
SELECT 
  COUNT(DISTINCT category) AS categories
FROM products;

SELECT 
  COUNT(*) AS lines, 
  SUM(quantity) AS units
FROM order_items
WHERE order_id BETWEEN 1001 AND 1004;


-- NULL RULE 
SELECT 10 AS x UNION ALL SELECT 20 UNION ALL SELECT NULL;

SELECT
	COUNT(*) AS all_rows,  -- 3
	COUNT(x) AS non_null, -- 2
	SUM(x) AS total,    -- 30 
	AVG(x) AS average,  -- 15
	MIN(x) AS smallest, -- 10 
	MAX(x) AS largest -- 20
FROM (
		SELECT 10 AS x UNION ALL SELECT 20 UNION ALL SELECT NULL
) AS t;


