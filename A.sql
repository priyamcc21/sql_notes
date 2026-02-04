-- 1 - Return Orders Customer Feedback

-- Namastekart, an e-commerce company, has observed a notable surge in return orders recently. 
-- They suspect that a specific group of customers may be responsible for a significant portion 
-- of these returns. To address this issue, their initial goal is to 
-- identify customers who have returned more than 50% of their orders. 
-- This way, they can proactively reach out to these customers to gather feedback.

 

-- Write an SQL to find list of customers along with their return percent
-- (Round to 2 decimal places), display the output in ascending order of customer name.

Table: orders (primary key : order_id)
+---------------+-------------+
| COLUMN_NAME   | DATA_TYPE   |
+---------------+-------------+
| customer_name | varchar(10) |
| order_date    | date        |
| order_id      | int         |
| sales         | int         |
+---------------+-------------+
Table: returns (primary key : order_id)
+-------------+-----------+
| COLUMN_NAME | DATA_TYPE |
+-------------+-----------+
| order_id    | int       |
| return_date | date      |
+-------------+-----------+


select * from orders;
select * from returns;
select o.customer_name
round(count(r.order_id)
from orders o
left join returns r
on o.order_id = r.order_id
group by o.customer_name
having count(r.order_id)
order by o.customer_name;


-- 2 - Product Category

-- You are provided with a table named Products containing information about various products
-- , including their names and prices. 
-- Write a SQL query to count number of products in each category based on its price
-- into three categories below. Display the output in descending order of no of products.

-- 1- "Low Price" for products with a price less than 100
-- 2- "Medium Price" for products with a price between 100 and 500 (inclusive)
-- 3- "High Price" for products with a price greater than 500.
Tables: Products
+--------------+-------------+
| COLUMN_NAME  | DATA_TYPE   |
+--------------+-------------+
| product_id   | int         |
| product_name | varchar(20) |
| price        | int         |
+--------------+-------------+