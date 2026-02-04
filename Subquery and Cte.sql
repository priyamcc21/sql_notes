-- Subquery in SQL
-- Subquery is a query inside another query.
-- Inner query runs first.
-- Result is used by the outer query.
-- It means:
-- The inner query gives some value or data.
-- The outer query uses that value to filter. 
-- Inner query gives the answer, outer query uses it.
-- used in WHERE, FROM, or SELECT.
-- Helps to solve complex conditions easily.

select * from orders;

-- average order value.
select avg(sales) as average_sales
from orders;

-- Find average order value.
select avg(order_sales) as average_order_value from
(select order_id, sum(sales) as order_sales
from orders
group by order_id) as orders_aggregated;	

-- Inner query
-- SELECT order_id, SUM(sales) AS order_sales
-- FROM orders
-- GROUP BY order_id

-- Inner query
-- Runs first
-- Creates a middle result
-- Calculates total sales per order

-- Outer query
-- SELECT AVG(order_sales)
-- FROM orders_aggregated;

-- Runs after the inner query
-- Uses the middle result
-- Calculates the average order sales
-- Inside brackets ( ) → Inner query
-- Outside brackets → Outer query
-- Inner query makes a middle result, outer query uses it.




select avg(order_sales) from                   -- Outer query
(select order_id, sum(sales) as order_sales    -- Inner query
from orders -- Outer query
group by order_id) as total_per_order;	-- Outer query


-- Find order with sales more than average order value	
select order_id  -- Outer Query
from orders
group by order_id
having sum(sales) > (select avg(order_sales) as average_order_value from   --Inner Query               
(select order_id, sum(sales) as order_sales	 --Inner Query    	
from orders -- Outer Query
group by order_id) as total_per_order)	-- Outer Query


-- Outer Query
-- SELECT order_id
-- Shows order IDs
-- We only want the order numbers
-- FROM orders
-- Takes data from the orders table
-- GROUP BY order_id
-- Groups all rows with the same order_id
-- So each order comes once
-- HAVING SUM(sales) > ( ... )
-- HAVING is used after grouping

-- Checks:
-- Is this order's total sales greater than something?

-- Inner Query 
-- SELECT AVG(order_sales) AS average_order_value
-- Calculates the average order value

-- FROM ( ... ) AS total_per_order

-- Starts another subquery

-- Creates a middle result


-- SELECT order_id, SUM(sales) AS order_sales
-- Calculates total sales for each order
-- Names it order_sales
-- FROM orders
-- Uses data from the orders table

-- GROUP BY order_id
-- Groups sales by order
-- One row per order

-- How the whole query works (simple flow)

-- Innermost query
-- → Calculates total sales per order

-- Middle query
-- → Finds the average of all order totals

-- Outer query
-- → Returns order IDs whose total sales are above average

-- This query finds orders whose total sales are greater than the average order value. 

-- Find order with sales more than average order value	
select order_id  -- Outer Query
from orders
group by order_id
having sum(sales) > (select avg(order_sales) as average_order_value from   --Inner Query               
(select order_id, sum(sales) as order_sales	 -- Inner Query 	
from orders  -- Outer Query
group by order_id) as total_per_order)	-- Outer Query

select * from orders
where order_id = 'CA-2018-100090';

select * from employee;
select * from dept;

select * from dept 
where dep_id = 500

Update employee set dept_id = 700
where dept_id = 500;

select * from employee
where dept_id not in(100, 200, 300) -- dept_id
select dep_id from dept;
-- both are same.

select * from employee  -- Outer query
where dept_id not in(select dep_id from dept) -- Inner query
                                              -- In Inner query (select dep_id from dept)
											  -- This is the condition.
											  -- so, here we don't need to give allias.

select * from employee  -- Outer Query
where dept_id > (select min(dep_id) from dept)  -- Inner Query

-- EXCEPT in SQL
-- EXCEPT is used to compare two query results.
-- Returns rows that are in the first query but not in the second query.
-- Removes duplicates automatically.
-- Both queries must have the same number of columns
-- EXCEPT shows data from first query that is missing in second query.


select dept_id from employee
except
select dep_id from dept;