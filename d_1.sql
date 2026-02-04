--1-	Create a table which shows region and count of distinct customers in each region as shown below. Verify the results by writing the SQL.

select * from my_orders;

select region ,count(distinct customer_id)
from my_orders
group by region;

--2-	Convert the following SQL in tableau cross table and verify the results.

Select category,sub_category,sum(sales) as total_sales, avg(quantity) as average_quantity
,avg(profit) as avg_profit
From my_orders 
Where region in ('Central','East')
Group by category, sub_category
Having avg(quantity)>4
;

select distinct customer_id from my_orders;