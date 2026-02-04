select * from my_orders;
select distinct category, sub_category  from my_orders;
select * from order_returns;

--Joins
--Inner Join with alias
select o.order_id, r.return_reason
from my_orders o
inner join order_returns r on o.order_id=r.order_id;

select o.order_id,o.order_date, r.return_reason
from my_orders o
inner join order_returns r on o.order_id=r.order_id;

--o.*
--It will gives all columns from orders table.
--r.*
--It will gives all columns from return table.

select o.*, r.*
from my_orders o
inner join order_returns r on o.order_id=r.order_id;

--Left Join
select o.*, r.*
from my_orders o
left join order_returns r on o.order_id=r.order_id
where r.return_reason = 'Bad Quality'
;

select o.*, r.*
from my_orders o
left join order_returns r on o.order_id=r.order_id
where r.return_reason = 'Bad Quality' and category = 'Furniture'
;

--Left Join using aggregation
select r.return_reason, sum(o.sales) as return_sales
from my_orders o
left join order_returns r on o.order_id=r.order_id
group by r.return_reason
;

--Left Join using aggregation with having
select r.return_reason, sum(o.sales) as return_sales
from my_orders o
left join order_returns r on o.order_id=r.order_id
group by r.return_reason
having sum(o.sales) > 3000
;

-- alias is very important to use.
select o.order_id, o.order_date, r.return_reason
from my_orders o
left join order_returns r on o.order_id=r.order_id
;

--Inner join and left join is more important than the others joins.

-- Technique to create new column in sql.
select order_id, order_date,profit,sales,profit/sales as ratio from my_orders;

select order_id, order_date,profit,sales,profit/sales as ratio, sales-profit as cost from my_orders;

select order_id, order_date,profit,sales,category,customer_name
,len(customer_name) as l_cn
from my_orders;

select order_id, order_date,profit,sales,category,customer_name
,len(customer_name) as l_cn
,left(customer_name,4) as left4_cn
from my_orders;

select order_id, order_date,profit,sales,category,customer_name
,len(customer_name) as l_cn
,left(customer_name,4) as left4_cn
,right(customer_name,3) as right3_cn
,substring(customer_name,3,4) as mid_cn
,lower(category) as l_category
,upper(category) as u_category
--using concatinate
,category +' ' + customer_name as cat_cust
-- cast function used for convert the same data types.
,cast(order_date as varchar(10))+' '+customer_name as cat_cust
,concat(customer_name,category) as c_cc
from my_orders;

select min(order_date),max(order_date) from my_orders;

select order_id,order_date,ship_date, DATEPART(year,order_date) as year_order
from my_orders
where len(customer_name) >6;
--where order_date between '2020-01-01' and '2020-12-31'


select order_id,order_date,ship_date, DATEPART(year,order_date) as year_order
from my_orders
where DATEPART(year,order_date) = 2021;

select order_id,order_date,ship_date
, DATEPART(year,order_date) as year_order
, DATEPART(month,order_date) as month_order
, DATEPART(weekday,order_date) as month_order
from my_orders
;

--DateAdd function
select order_id,order_date,ship_date
--,dateadd(day,1,order_date) as order_date_add
--,dateadd(year,1,order_date) as order_date_add
,dateadd(month,1,order_date) as order_date_add
,dateadd(day, -2, order_date) as order_date_sub
,dateadd(day, -1*len(customer_name),order_date) as order_date_sub
from my_orders;

select order_id,order_date,ship_date,len(customer_name) as l_cust
,DATEDIFF(day,order_date,ship_date) as lead_time
from my_orders;

select order_id,order_date,profit
,case
when profit<=50 then 'low profit'
when profit<=100 then 'medium profit'
when profit<=150 then 'high profit'
else 'very high profit'
end as profit_category
 from my_orders
 ;

 select order_id,order_date,profit
,case
when profit between 51 and 100 then 'medium profit'
when profit<=50 then 'low profit'
when profit between 101 and 150 then 'high profit'
else 'very high profit'
end as profit_category
 from my_orders
 ;

 --getdate function gives the current date.
 select getdate()

 
 select order_id,order_date,profit
 ,DATEDIFF(year,order_date,getdate()) as order_age
 from my_orders;


 select DATEDIFF(year,order_date,getdate()) as order_age, count(distinct order_id)
 ,DATEDIFF(year,order_date,getdate()) as order_age
 from my_orders
 group by DATEDIFF(year,order_date,getdate());

 --It will say in which position -(higphen) is there
 select order_id , CHARINDEX('-',order_id)
 ,SUBSTRING(order_id, 1, CHARINDEX('-',order_id)-1)
 from my_orders;

 --views
 -- views means placeholders
 create view orders_furniture as
 (
 select *from my_orders
 where category = 'Furniture'
 );

  select *from orders_furniture;
  
