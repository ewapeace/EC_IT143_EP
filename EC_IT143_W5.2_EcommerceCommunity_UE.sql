--------------------------------------------------------------------------------
--Question 5:  Which customer have generated the highest total sales revenue? 
--I would like to see customer’s name from the customer table and total purchase 
--amounts from the order table at identify our most valuable customers and support 
--loyalty programs.
---------------------------------------------------------------------------------
SELECT
    c.customers_id,
    c.first_name,
    c.last_name,
    SUM(o.total_amount) AS total_revenue
FROM customers c
INNER JOIN orders o
    ON c.customers_id = o.customers_id
GROUP BY
    c.customers_id,
    c.first_name,
    c.last_name
ORDER BY total_revenue DESC;

----------------------------------------------------------------------------
---Question 6: Which product categories generate the highest sales revenue from the 
---order table to determine where marketing efforts should be focused. 
------------------------------------------------------------------------------
SELECT
    category,
    SUM(total_amount) AS total_revenue
FROM orders
GROUP BY category
ORDER BY total_revenue DESC;

-----------------------------------------------------------------------
 ---Question 7: Which cities have the highest number of customers orders? 
  ---  I would like to see the city information from the customers table and 
   --- order counts from the orders table to identify regions with the greatest 
   --demand.
-----------------------------------------------------------------------
SELECT
    c.city,
    COUNT(o.order_id) AS total_order
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY total_order DESC;

------------------------------------------------------------------------------
---Question 8: What percentage of orders are completed, pending, or cancelled? 
---I would like to see order status counts and percentage from the order table 
---to evaluate order fulfillment performance and customer satisfaction.   
-------------------------------------------------------------------------------

SELECT
    order_status,
    COUNT(*) AS status_count,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM orders),
        2
    ) AS percentage_ofP_total
FROM orders
GROUP BY order_status;