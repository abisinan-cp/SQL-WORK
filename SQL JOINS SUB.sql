use food_db;

-- 1. Display each order ID along with the name of the customer who placed it and the order
-- amount.
SELECT o.order_id, c.customer_name, o.order_amount
FROM orders o INNER JOIN customers c
ON o.customer_id = c.customer_id;


-- 2. Display the order ID, customer name, restaurant name and the restaurant's city for every
-- order.
SELECT o.order_id, c.customer_name,r.restaurant_name, r.city FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN restaurants r ON o.restaurant_id = r.restaurant_id;

-- 3. Display every customer's name along with the IDs of their orders. Customers who have
-- not placed any order must also appear in the list.
SELECT c.customer_name, o.order_id FROM customers c LEFT JOIN orders o
ON c.customer_id = o.customer_id;

-- 4. Display the names of customers who have never placed an order, using a join.
SELECT c.customer_name
FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id WHERE o.order_id IS NULL;

-- 5. Display every restaurant's name with the total amount of orders it has received.
-- Restaurants with no orders must also appear, showing 0.

SELECT r.restaurant_name, COALESCE(SUM(o.order_amount), 0) AS total_amount
FROM restaurants r LEFT JOIN orders o ON r.restaurant_id = o.restaurant_id GROUP BY r.restaurant_id, r.restaurant_name;


-- 6. Display the customer name, restaurant name and order amount for orders where the
-- customer and the restaurant are in the same city.
SELECT c.customer_name, r.restaurant_name, o.order_amount FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id INNER JOIN restaurants r 
ON o.restaurant_id = r.restaurant_id WHERE c.city = r.city;


-- 7. For each customer, display the customer ID, order ID and order date, along with a serial
-- number that shows whether it was their 1st, 2nd, 3rd order and so on, in date order.
SELECT customer_id, order_id, order_date, ROW_NUMBER() OVER(PARTITION BY customer_id 
ORDER BY order_date ) AS serial_number FROM orders;


-- 8. Within each restaurant, rank the orders from the highest amount to the lowest. Show two
-- ranking columns side by side: one that skips numbers after a tie and one that does not.

SELECT restaurant_id, order_id, order_amount,RANK() OVER(
PARTITION BY restaurant_id ORDER BY order_amount DESC) AS rank_number,
DENSE_RANK() OVER(PARTITION BY restaurant_id ORDER BY order_amount DESC) AS dense_rank_number FROM orders;

-- 9. For each customer, display every order's date and amount along with the amount of that
-- customer's previous order, and the difference between the two. The first order of each
-- customer will have no previous order.
SELECT customer_id, order_date, order_amount,
LAG(order_amount) OVER(PARTITION BY customer_id
ORDER BY order_date) AS previous_amount,order_amount - LAG(order_amount) OVER(PARTITION BY customer_id
ORDER BY order_date) AS amount_difference FROM orders;

-- 10. For each customer, display every order's date along with the date of that customer's
-- next order. The last order of each customer will have no next order.
SELECT customer_id, order_date,
LEAD(order_date) OVER(PARTITION BY customer_id ORDER BY order_date) AS next_order_date
FROM orders;

-- 11. Rank the customers by the total amount they have spent on Delivered orders, highest
-- first. Show the customer name, the total amount and the rank.
WITH customer_total AS (
SELECT c.customer_name,
SUM(o.order_amount) AS total_amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name)
SELECT customer_name, total_amount,
RANK() OVER(
ORDER BY total_amount DESC) AS customer_rank
FROM customer_total;

-- 12. Display the most recent order of each customer, showing the customer name, order ID
-- and order date.
WITH recent_orders AS (
SELECT customer_id, order_id, order_date,
ROW_NUMBER() OVER(
PARTITION BY customer_id ORDER BY order_date DESC
) AS rn FROM orders
)SELECT c.customer_name, r.order_id, r.order_date FROM recent_orders r
INNER JOIN customers c ON r.customer_id = c.customer_id WHERE r.rn = 1;

-- 13. Display the orders whose amount is higher than the average order amount of all orders.
SELECT * FROM orders WHERE order_amount > (SELECT AVG(order_amount)
FROM orders);

-- 14. Display the names of customers who have placed at least one order at a restaurant
-- located in Mumbai.
SELECT DISTINCT c.customer_name
FROM customers c INNER JOIN orders o ON c.customer_id = o.customer_id 
INNER JOIN restaurants r ON o.restaurant_id = r.restaurant_id WHERE r.city = 'Mumbai';

-- 15. Display the names of customers who have never placed an order, this time without using
-- a join.
SELECT customer_name FROM customers WHERE customer_id NOT IN (SELECT customer_id FROM orders );

-- 16. Display the orders whose amount is lower than at least one order placed at Pizza Palace.
SELECT * FROM orders WHERE order_amount < ANY ( SELECT o.order_amount FROM orders o
INNER JOIN restaurants r ON o.restaurant_id = r.restaurant_id WHERE r.restaurant_name = 'Pizza Palace');

-- 17. Display the orders whose amount is higher than every order placed at Green Bowl.
SELECT *
FROM orders
WHERE order_amount > ALL (
    SELECT o.order_amount FROM orders o INNER JOIN restaurants r ON
    o.restaurant_id = r.restaurant_id WHERE r.restaurant_name = 'Green Bowl'
);
-- 18. Display the restaurants whose average order amount is higher than the average order
SELECT r.restaurant_name, AVG(o.order_amount) AS average_amount FROM restaurants r
INNER JOIN orders o ON r.restaurant_id = o.restaurant_id GROUP BY r.restaurant_id, r.restaurant_name
HAVING AVG(o.order_amount) > ( SELECT AVG(order_amount)FROM orders
);