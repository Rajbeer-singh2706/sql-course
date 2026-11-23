
Questions like
----------------
Q) How many customers do we have? 
Q) What is our total revenue?  => Revenue = quantity * unit_price
Q) What is the most expensive product?

are all aggregate questions.

Aggregation
-------------
- COUNT 
- SUM
- AVG 
- MIN 
- MAX

Fvalour of Count 
------------------------
COUNT(*)
COUNT(email)
COUNT(distinct city)

-- The NULL rule (the most important fact today)
--- Every aggregate except COUNT(*) ignores NULLs.

-- 1) On an empty set of rows, 
-- COUNT returns 0 
-- but SUM, AVG, MIN and MAX return NULL. 

-- 2) An aggregate query with no GROUP BY (that is Day 9) summarises the entire table, 
-- so a plain column cannot sit next to an aggregate in the SELECT list.


-- Order of thinking
-- FROM (which table) → WHERE (which rows) → aggregate (summarise what is left). 
-- Day 9 adds GROUP BY into this chain.


-- ######### One-line takeaway#############
-- An aggregate reads many rows and returns one value, and 
-- everything except COUNT(*) ignores NULLs.

-- INVALID 
SELECT name, COUNT(*) FROM customers;
SELECT * from products where price > AVG(price) 
