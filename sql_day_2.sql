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

--9-	Create a bar chart which shows total profit by sub category for the month of Jan-2018 and show only subcategories for which the total profit is negative for that month. Verify the result by writing SQL on your database.


-- Filtering the data

select sub_category, sum(profit) as total_profit
from my_orders
where year(order_date)=2018 and month(order_date)=1
group by sub_category
having sum(profit)<0
order by total_profit
;

