SELECT SUM(order_details.total_price) 
FROM orders 
JOIN order_details ON orders.id = order_details.order_id 
WHERE orders.status = 'completed';

SELECT category, COUNT(id), AVG(price) 
FROM products 
GROUP BY category;

SELECT customers.full_name, SUM(order_details.total_price) 
FROM customers 
JOIN orders ON customers.id = orders.customer_id 
JOIN order_details ON orders.id = order_details.order_id 
WHERE orders.status = 'completed' 
GROUP BY customers.id, customers.full_name 
HAVING SUM(order_details.total_price) > 500000;

SELECT * FROM products 
WHERE price > (SELECT AVG(price) FROM products);