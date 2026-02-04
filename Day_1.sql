create table orders_data(
order_id integer,
category varchar(100),
order_date date
)
-- For string we have data type varchar()

insert into orders_data values (1,'Technology', '2023-01-01');
insert into orders_data values (2,'Furniture', '2023-02-10'); 
insert into orders_data values (2,'Furniture''s', '2023-02-10'); 

-- This is one way inserting data in a table.
-- another way is we can import data using excel.
-- for importing data using sql go to master right click on that go to task and import data.
-- go to next select microsoft excel go to browse and select that file.
-- go to next and select microsoft ole db provider for sql server.
-- go to next write in destination orders_demo.

-- Edit mappings shows different data types from different columns.
-- For order_date it is taking datetime.
-- and for ship_date it is taking datetime.
-- in our data we have only date not time.
-- so we are changing here,
-- For order_date it is taking date.
-- and for ship_date it is taking date.
-- click ok next, next and finish.
-- refresh master database.
-- go to masters then go to table then check orders_demo.

select * from orders_demo; 

select * from orders_data;

-- * means all the columns
select top 10 * 
from orders_demo; 

select order_id,order_date 
from orders_demo;

select top 10
order_id,order_date
from orders_demo;

select *
from orders_demo;

-- For sorting data we can use order by
-- By default it sort in ascending order.
select * from orders_demo order by order_date;

select top 10 *
from orders_demo 
order by order_date;


select top 10 *
from orders_demo 
order by order_date desc;


select *
from orders_demo 
order by order_date desc, row_id desc;


select *
from orders_demo 
order by order_date desc, sales desc;

-- Filtering using where clause.
select * 
from orders_demo
where category='Technology';

select order_id, order_date 
from orders_demo
where category='Technology'
order by order_date;

-- Where clause is applied for only rows.

select * from orders_demo
where order_date = '2021-11-11';

select * from orders_demo
where quantity = 2;


select * from orders_demo
where quantity >= 2;


select * from orders_demo
where order_date >= '2021-11-11'
order by order_date;

select * from orders_demo
where order_date between '2021-01-01' and '2021-01-31'
order by order_date;

select * from orders_demo
where quantity between 2 and 4;

select *
from orders_demo
where  category < 'Technology';

-- For list of values we can use in

select *
from orders_demo
where  category in ('Technology', 'Furniture');

select *
from orders_demo
where  quantity in (1,3);


select *
from orders_demo
where  order_date in ('2018-08-25', '2019-03-2);

select * 
from orders_demo
where customer_name like 'Ann%';
-- % means after Ann any value will comes.

select * 
from orders_demo
where customer_name like '%ge';

select * 
from orders_demo
where customer_name like 'N%ge';

select * 
from orders_demo
where customer_name like '%ge%';

select * 
from orders_demo
where customer_name like '_e%';


select order_id, order_date, category, segment 
from orders_demo
where category = 'Furniture' and segment = 'Consumer';

select order_id, order_date, category, segment 
from orders_demo
where category = 'Furniture' or segment = 'Consumer';

select order_id, order_date, category, segment 
from orders_demo;

/* How can we select all the rows where
1. Category is Furniture but segment is not Consumer
2. Segment is consumer but category is not Furniture */

select * from orders_demo
where category != 'Furniture';

select * from orders_demo
where quantity != 2;

select * from orders_demo
where quantity in(1,3);


select * from orders_demo
where quantity not in(1,3);

select order_id, order_date, category, segment 
from orders_demo
where category = 'Furniture' and segment != 'Consumer';

select order_id, order_date, category, segment 
from orders_demo
where category != 'Furniture' and segment = 'Consumer';

select order_id, order_date, category, segment 
from orders_demo
where category != 'Furniture' and segment = 'Consumer';

select order_id, order_date, category, segment, quantity
from orders_demo
where category = 'Furniture' and quantity > 2 and segment = 'Consumer';

select order_id, order_date, category, segment, quantity
from orders_demo
where not (category = 'Furniture' and quantity > 2 and segment = 'Consumer');


select order_id, order_date, category, segment, quantity
from orders_demo
where category != 'Furniture' and quantity <= 2 and segment != 'Consumer';


select order_id, order_date, category, segment, quantity
from orders_demo
where (category = 'Furniture' and segment = 'Consumer') or quantity=2;

select order_id, order_date, category, segment, quantity
from orders_demo
where (category = 'Furniture' and segment = 'Consumer') or (quantity=2 and segment = 'Consumer');

--null is null
select * from orders_demo;

Update orders_demo set ship_mode=null where row_id = 1370;

Update orders_demo set ship_mode=null where row_id in (1370,1364);

select * from orders_demo where ship_mode is null;
select * from orders_demo where ship_mode is not null;
select * from orders_demo where ship_mode is not null and quantity =2;

--select * from orders_demo where ship_mode = '' -- here only blank rows will come.

--aggregation
select count(*) as no_of_records from orders_demo; 
--as means allias here we are writing header like no of records.

select order_date,ship_mode as ship_category from orders_demo;  

select sum(sales) as total_sales from orders_demo;
select max(sales) as max_sales from orders_demo;
select min(sales) as min_sales from orders_demo;
select avg(sales) as avg_sales from orders_demo;
select sum(sales) /count(*) as avg_sales from orders_demo;

select avg(sales) as avg_sales,sum(sales) as total_sales from orders_demo;
select avg(sales) as avg_sales,sum(sales) as total_sales,sum(sales)/count(*)as avg_sales from orders_demo;

--group by just grouping rows.
select category, sum(sales) as category_sales
from orders_demo
group by category

select category,sub_category, sum(sales) as category_sales
from orders_demo
group by category,sub_category

select category,sub_category, sum(sales) as category_sales
from orders_demo
group by category,sub_category, segment

select category,sub_category, sum(sales) as category_sales
from orders_demo
where quantity=2
group by category,sub_category   -- here first where clause will work after that group by will be work.
order by category,sub_category


select category,sub_category, sum(sales) as category_sales
from orders_demo
where quantity=2
group by category,sub_category   -- here first where clause will work after that group by will be work.
order by category_sales

select top 2 category,sub_category, sum(sales) as category_sales
from orders_demo
where quantity=2
group by category,sub_category   -- here first where clause will work after that group by will be work.
order by category_sales desc

select sub_category, sum(sales) as category_sales
from orders_demo
group by sub_category 
order by category_sales

select top 5 sub_category, sum(sales) as category_sales
from orders_demo
group by sub_category 
order by category_sales desc

select sub_category, sum(sales) as category_sales
from orders_demo
group by sub_category 
having sum(sales) > 20000   --having clause.
order by category_sales desc

select category,sub_category, sum(sales) as category_sales
from orders_demo
group by category,sub_category 
having sum(sales) > 20000   --having clause.
order by category_sales desc

select category,sub_category, sum(sales) as category_sales, max(sales) as max_sales
from orders_demo
group by category,sub_category 
having max(sales) > 5000   --having clause.
order by category_sales desc

select ship_mode,sum(sales) from orders_demo
group by ship_mode

select coalesce(ship_mode,'unknown') as ship_mode ,sum(sales) from orders_demo
group by ship_mode