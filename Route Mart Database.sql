--------------------------------------------------------
-- Displaying records – SELECT
--------------------------------------------------------
-- Purpose: Retrieve all columns or selected columns from a table.
-- Solved example
-- Display all records from the products table.
SELECT * FROM products;
-- Practice Questions
use route_mart;

-- 1. Display all records from the orders table.
select * from orders;

-- 2. Display only product name, brand and price from the products table.
select product_name , brand , price from products;

-- 3. Display only customer name, city and amount from the orders table.
select customer_name ,city ,amount from orders;

-- 4. Display product name, category and stock from the products table.
select product_name , category , stock  from products;

----------------------------------------------------------------
-- Filtering records – WHERE
----------------------------------------------------------------
-- Purpose: Display only records that satisfy a given condition.
-- Solved example
-- Display products that belong to the Electronics category.
SELECT * FROM products WHERE category = 'Electronics';

-- Practice Questions

-- 1. Display products that belong to the Grocery category.
select * from products where category = "Grocery";

-- 2. Find products manufactured by Logitech.
select * from products where brand = "Logitech";

-- 3. Display products with a price greater than ■2,000.
select * from products where price >2000;

-- 4. Find products with stock less than 100.
select * from products where stock < 100;

-- 5. Display orders placed by customers from Kochi.
select * from orders where city = "kochi";

-- 6. Find orders where the payment mode is UPI.
select * from orders where payment_mode = "UPI";

-- 7. Display orders with the status Cancelled.
select * from orders where status = "Cancelled";

-- 8. Find orders placed after 1st March 2025.
select * from orders where order_date > "2025-03-01";

-- 9. Display products with a rating greater than 4.2.
select * from products where rating >4.2 ;

-- 10. Find orders where the quantity is greater than 2.
select * from orders where quantity > 2;

-- 11. Display products with a price between ■500 and ■2,500.
select * from products where price between 500 and 2500;

-- 12. Find orders placed in January 2025.
select * from orders where order_date between "2025-01-01" and "2025-01-31"  ;

-- 13. Display orders that are neither Cancelled nor Returned
select * from orders where status not in("cancelled" and "returned");

--------------------------------------------------------
-- 3. Sorting records – ORDER BY
-------------------------------------------------------
-- Purpose: Arrange records in ascending or descending order.
-- Solved example

-- Display products from the lowest price to the highest price.
SELECT * FROM products ORDER BY price ASC;

-- Practice Questions

-- 1. Display products from highest price to lowest price.
SELECT * FROM products ORDER BY price desc;

-- 2. Arrange products alphabetically by product name.
SELECT * FROM products ORDER BY product_name ;

-- 3. Display orders from the oldest to the newest.
SELECT * FROM orders ORDER BY order_date;

-- 4. Arrange orders based on amount, highest first.
SELECT * FROM orders ORDER BY amount desc;

-- 5. Display products based on rating, highest first.
SELECT * FROM products ORDER BY rating desc ;

-- 6. Arrange customers alphabetically by name.
SELECT * FROM orders ORDER BY customer_name;

-- 7. Display products based on stock, lowest first.
SELECT * FROM products ORDER BY stock ;

------------------------------------------------------ 
-- 4. Limiting records – LIMIT
------------------------------------------------------ 
-- Purpose: Display only a specific number of records.
-- Solved example
-- Display the 5 most expensive products.
SELECT * FROM products ORDER BY price DESC LIMIT 5;

-- Practice Questions

-- 1. Display the 3 cheapest products.
SELECT * FROM products ORDER BY price  LIMIT 3;

-- 2. Display the 5 products with the highest stock.
SELECT * FROM products ORDER BY stock DESC LIMIT 5;

-- 3. Display the latest 5 orders.
SELECT * FROM orders ORDER BY order_date desc LIMIT 5;

-- 4. Display the 3 orders with the highest amount.
SELECT * FROM orders ORDER BY amount DESC LIMIT 3;

-- 5. Display any 5 records from the orders table.
SELECT * FROM orders ORDER BY category  LIMIT 5;

-- 6. Find the 3 products with the lowest ratings.
SELECT * FROM products ORDER BY rating  LIMIT 3;

--------------------------------------------------------------------------
-- 5. Grouping records – GROUP BY
-------------------------------------------------------------------------
-- Purpose: Group similar records and perform calculations using COUNT(), SUM(), AVG(), MAX() and MIN().
-- Solved example

-- Find the number of products available in each category.
SELECT category, COUNT(*) AS total_products FROM products GROUP BY category;

-- Practice Questions

-- 1. Find the number of products available under each brand.
SELECT brand, COUNT(*) AS total_products FROM products GROUP BY brand;

-- 2. Find the average price of products in each category.
SELECT category, avg(price) AS avg_price FROM products GROUP BY category;

-- 3. Calculate the total stock available under each category.
SELECT category, sum(stock) AS total_stock FROM products GROUP BY category;

-- 4. Find the highest-priced product in each category.
SELECT category,  max(price) AS total_products FROM products GROUP BY category;

-- 5. Count the number of orders placed from each city.
select city , count(*) from orders group by city;

-- 6. Find the total order amount for each payment mode.
select payment_mode , sum(amount) as total_amount from orders group by payment_mode;

-- 7. Count the number of orders under each status.
select status ,count(*) as statuss from orders group by status;

-- 8. Find the total quantity ordered in each category.
select category , sum(quantity) as total_quantity from orders group by category;

-- 9. Find the total amount spent by each customer.
select customer_name , sum(amount) as total_amt from orders group by customer_name;

-- 10.Find the average order amount for each city.
select city , avg(amount) from orders group by city;

-- 11. Count the number of products launched in each year.
select launch_year ,count(*) from products group by launch_year;

-- 12. Find the total quantity ordered by each customer.
select customer_name , sum(quantity) from orders group by customer_name;

-----------------------------------------------------------------------
-- 6. Filtering grouped results – HAVING
-----------------------------------------------------------------------
-- Purpose: Display only groups that satisfy a condition after grouping.
-- Solved example


-- Find cities that have received more than 5 orders.
SELECT city, COUNT(*) AS total_orders FROM orders GROUP BY city HAVING COUNT(*) > 5;

-- Practice Questions

-- 1. Find categories having more than 3 products.
SELECT category, COUNT(*) AS total_product FROM products GROUP BY category HAVING COUNT(*) > 3;

-- 2. Find brands having more than 1 product.
SELECT brand, COUNT(*) AS total_product FROM products GROUP BY brand HAVING COUNT(*) > 1;

-- 3. Display cities having more than 3 orders.
SELECT city, COUNT(*) AS total_orders FROM orders GROUP BY city HAVING COUNT(*) > 3;

-- 4. Find payment modes where the total order amount is greater than ■5,000.
SELECT payment_mode, sum(amount) AS total_amount FROM orders GROUP BY payment_mode HAVING sum(amount) > 5000;

-- 5. Display categories where the average product rating is greater than 4.2. 
SELECT category, avg(rating) AS avg_rating FROM products GROUP BY category HAVING avg(rating) > 4.2;

-- 6. Find customers who have placed more than 2 orders.
SELECT customer_name, COUNT(order_id) AS total_orders FROM orders GROUP BY customer_name HAVING COUNT(order_id) >2 ;

-- 7. Display cities where the total order amount is greater than ■5,000.
SELECT city, sum(amount) AS total_amt FROM orders GROUP BY city HAVING sum(amount) > 5000;

-- 8. Find categories where the total stock is greater than 200.
SELECT category, sum(stock) AS total_stock FROM products GROUP BY category HAVING sum(stock) > 200;

-- 9. Display customers whose total ordered quantity is greater than 5.
SELECT customer_name, sum(quantity) AS total_qty FROM orders GROUP BY customer_name HAVING sum(quantity) > 5;

-----------------------------------------------------------------------------------------------------------
--  Combining WHERE, GROUP BY and HAVING
-----------------------------------------------------------------------------------------------------------
-- Purpose: First filter individual records, then group the filtered records, and finally filter the groups.
-- Solved example
-- Find cities having more than 2 Delivered orders.
SELECT city, COUNT(*) AS total_orders FROM orders WHERE status = 'Delivered' GROUP BY city HAVING COUNT(*) > 2;

-- WHERE – Consider only Delivered orders.
-- GROUP BY – Group the orders city-wise.
-- HAVING – Display cities with more than 2 orders.

-- Practice Questions

-- 1. Find the number of orders placed by each city using only UPI payments.
select city , count(*) as total_orders from orders where payment_mode = "UPI" group by city;

-- 2. Display cities having more than 2 UPI orders.
select city , count(*) as total_orders from orders where payment_mode = "UPI" group by city having count(*)>2;

-- 3. Find the total order amount for each city, considering only Delivered orders.
select city , sum(amount) as total_amt from orders where status = "delivered" group by city ;

-- 4. Display cities where the total amount of Delivered orders is greater than ■3,000.
select city , sum(amount) as total_amt from orders where status = "delivered" group by city having sum(amount) > 3000 ;

-- 5. Find the total quantity ordered in each category, considering only Delivered orders.
select category , sum(quantity) as total_qty from orders where status = "delivered" group by category  ;

-- 6. Display categories where the total Delivered quantity is greater than 5.
select category , sum(quantity) as total_qty from orders where status = "delivered" group by category having  sum(quantity) >5 ;

-- 7. Find the number of orders placed by each customer after 1st March 2025.
select customer_name , count(order_id) as total_orders from orders where order_date > "2025-03-01" group by customer_name  ;

-- 8. Display customers who have placed more than 1 order after 1st March 2025.
select customer_name , count(order_id) as total_orders from orders where order_date 
> "2025-03-01" group by customer_name having count(order_id)>1 ; 

-- 9. Find the average order amount for each payment mode, considering only Delivered orders.
select payment_mode , avg(amount) as total_amt from orders where status > "delivered" group by payment_mode  ;

-- 10. Display payment modes where the average amount of Delivered orders is greater than ■1,000.
select payment_mode , avg(amount) as total_amt from orders where status > "delivered" group by payment_mode having avg(amount) >1000 ;

-- 11. Find the total quantity ordered by each customer from Kochi.
select customer_name , sum(quantity) as total_qty from orders where city = "kochi" group by customer_name ;

-- 12. Display customers from Kochi whose total ordered quantity is greater than 3.
select customer_name , sum(quantity) as total_qty from orders where city = "kochi" group by customer_name having sum(quantity) > 3 ;

-- 13. Find the number of orders for each city, excluding Cancelled orders.
select city , count(order_id) as total_orders from orders where status <> "cancelled" group by city  ;

-- 14. Display cities having more than 3 orders, excluding Cancelled orders.
select city , count(order_id) as total_orders from orders where status <> "cancelled" group by city having count(order_id)>3;

-- 15. Find the total order amount for each category, considering only orders placed during January and February 2025.
select category , sum(amount) as total_amt from orders where order_date between "2025-01-01" and "2025-02-28"group by category;

-----------------------------------------------------------------------------------------------------------
-- 8. Mixed Practice – Identify the required clauses
-- -----------------------------------------------------------------------------------------------------------
-- Purpose: No hints are given. Read each requirement and decide which SQL clauses are needed.

-- 1. Find the 3 most expensive Electronics products.
select product_name ,category,price from products where category ='electronics' order by price desc limit 3;

-- 2. Display the 5 latest orders placed by customers from Kochi.
select customer_name ,city,order_date from orders where city ='kochi'  order by order_date desc limit 5;

-- 3. Find the total quantity ordered by each customer and arrange the results from highest to lowest.
select customer_name , sum(quantity) from orders group by customer_name order by sum(quantity) desc;

-- 4. Display categories having an average product price greater than ■1,000.
select category , avg(price) as avg_price from products group by category having avg(price) > 1000;

-- 5. Find the top 3 cities based on the number of orders.
select city ,count(*) as total_orders from orders group by city order by count(*) desc limit 3 ;

-- 6. Display the 3 brands having the highest average product rating.
select brand , avg(rating) from products group by brand order by avg(rating) desc limit 3;

-- 7. Find the total order amount for each city, but display only cities with an amount above ■5,000.
select city , sum(amount) as total_amt from orders group by city having sum(amount) >5000;

-- 8. Find the 5 customers who have spent the highest total amount.
select customer_name , sum(amount) as total_amt from orders group by customer_name order by sum(amount) desc limit 5;

-- 9. Display the number of Delivered orders for each city.
select city ,count(*) from orders where status = "delivered" group by city;

-- 10. Find the categories with more than 2 Delivered orders.
select category , count(*) from orders where status = "delivered" group by category having count(*)>2;

-- 11. Display the 3 products with the lowest ratings.
select product_name ,rating from products order by rating limit 3;

-- 12. Find customers whose total ordered quantity is greater than 5.
select customer_name ,sum(quantity) from orders group by customer_name having sum(quantity) >5;

-- 13. Display the monthly total order amount, arranged from highest to lowest.
SELECT MONTH(order_date) AS month , SUM(amount) AS monthly_total FROM orders GROUP BY MONTH(order_date)
ORDER BY monthly_total DESC;

-- 14. Find the city with the highest number of Cancelled orders.
select city ,count(*) as total_order from orders where status = "cancelled" group by city order by count(*) desc limit 1;

-- 15. Display the top 3 categories based on total quantity ordered.
select category , sum(quantity) from orders group by category order by sum(quantity) desc limit 3;

-- 16. Find the top 3 customers based on their total spending on UPI orders.
select customer_name , sum(amount) from orders where payment_mode = "upi" group by customer_name order by sum(amount) desc limit 3;

-- 17. Display cities having more than 2 orders with an amount greater than ■1,000.
select city , count(*) from orders where amount >1000 group by city having count(*) > 2 ;

-- 18. Find categories with an average order amount greater than ■2,000, considering only Delivered orders.
select category , avg(amount) from orders where status = "delivered" group by category having avg(amount) >2000;

-- 19. Display the 3 customers with the highest total spending, excluding Cancelled orders.
select customer_name ,sum(amount) from orders where status <> "cancelled" group by customer_name order by sum(amount) desc limit 3;

-- 20. Find payment modes having more than 2 orders placed in January 2025.
select payment_mode , count(*) from orders where order_date between "2025-01-01" and "2025-01-31" group by payment_mode having count(*) >2;