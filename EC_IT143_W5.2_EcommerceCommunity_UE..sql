/**********************************************************************************************
--Question 1:  Which customer have generated the highest total sales revenue? 
--I would like to see customer’s name from the customer table and total purchase 
--amounts from the order table at identify our most valuable customers and support 
--loyalty programs. Author : ME
***************************************************************************************************/
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    ROUND (SUM(o.price),2) AS total_revenue
FROM customer c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_revenue DESC;

/**********************************************************************************************
---Question 2: Which product categories generate the highest sales revenue from the 
---order table to determine where marketing efforts should be focused. 
Author : ME
***************************************************************************************************/
SELECT
    category,
   ROUND( SUM(price),2) AS total_revenue
FROM orders
GROUP BY category
ORDER BY total_revenue DESC;

/**********************************************************************************************
 ---Question 3: Which cities have the highest number of customers orders? 
  ---  I would like to see the city information from the customers table and 
   --- order counts from the orders table to identify regions with the greatest 
   --demand. Author : ME
***************************************************************************************************/
SELECT
    c.customer_city,
    COUNT(o.order_id) AS total_order
FROM customer c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_city
ORDER BY total_order DESC;
/**********************************************************************************************
Question 4: What is the average purchase amount for each order status?

I would like to calculate the average purchase amount for each order status using the order
status and price information from the orders table. This will help us understand the average
value of completed, pending, and cancelled orders and evaluate purchasing patterns.

Author: Another Student
***************************************************************************************************/

SELECT
    order_status,
    COUNT(order_id) AS total_orders,
    ROUND(AVG(price), 2) AS average_purchase_amount
FROM orders
GROUP BY order_status
ORDER BY average_purchase_amount DESC;