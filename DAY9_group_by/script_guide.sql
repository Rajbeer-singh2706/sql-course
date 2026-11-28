SELECT 
  COUNT(*) AS total_orders
FROM orders;


SELECT 
	city, 
	COUNT(*) AS customer_count
FROM customers
GROUP BY city;

