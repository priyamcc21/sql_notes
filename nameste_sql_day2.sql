-- Select only the columns we need
-- for one column
select order_date from orders;
-- for two columns
select order_id, order_date
from orders
;

-- Show only first 5 rows
select top 5 *
from orders;

-- data sorting
select sales as total_sales
from orders
order by total_sales; -- By default, It is sorted by in ascending order.


select sales as total_sales
from orders
order by total_sales desc    -- It is sorted by in descending order.
;

--Sort on order_date then sort in customer_name.
select * from orders
order by order_date, customer_name desc
;

-- single line comment

-- Multiple line comment

-- */


--   /*

 -- delete a table
drop from orders;

-- delete a data
 delete from orders;

 select * from orders;

 -- Count how many orders are placed.
 select count(*) as total_orders
 from orders;

 create table amazon_orders
(
order_id integer,
order_date date,
product_name varchar(100),
total_price decimal(6,2),
payment_method varchar(20)
);

select * from amazon_orders;

-- Change data type of a column
alter table amazon_orders alter column order_date datetime;

-- Change product_name length
alter table amazon_orders alter column product_name varchar(100);
