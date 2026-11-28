-- EX1: List the name and email of every customer who lives in one city of your choice.
SELECT name,email from customers where city = 'Delhi';

-- EX2: List the name and price of all products that cost more than 25.
SELECT 
  name, price 
FROM products 
WHERE price > 25;

-- EX3 : List all orders whose status is not a particular status of your choice. 
-- Do it twice: once with <> andonce with NOT. Confirm both give the same rows.
select * from orders WHERE status <> 'delivered';
select * from orders WHERE status != 'delivered';


--EX4: From order_items, 
-- find the rows where quantity is at least 2 and unit_price is at most 50.
-- Show order_id, product_id, quantity, unit_price.
select * from order_items WHERE quantity >= 2 and unit_price < 50;

-- EX5: List the customers who live in either of two cities of your choice. 
-- Then list the customers who live in neither.
SELECT * from customers where city = 'Delhi' or city = 'Mumbai';
SELECT * from customers where NOT (city = 'Delhi' or city = 'Mumbai');

--Ex6: List products that are in one of two categories of your choice and cost less than a threshold that
-- you pick so the result is neither empty nor everything. 
-- Write it with parentheses, then rewrite it without and show how the result changes.
select * FROM products
WHERE  category = 'Home' OR category = 'Electronics' AND price <= 500; --INVALID 

select * FROM products
WHERE (category = 'Home' OR category = 'Electronics') AND price <= 500;

-- EX7: HARD 
-- Fix the broken queries (each has one bug; there are four):
-- (a) SELECT * FROM customers WHERE city == 'Pune';
SELECT * FROM customers WHERE city = 'Pune';

-- (b) SELECT * FROM customers WHERE city = Pune;
SELECT * FROM customers WHERE city = 'Pune';

(c) SELECT * FROM products WHERE price > '50' AND OR category = 'Books';
(d) SELECT * FROM customers WHERE city = 'Pune' AND city



