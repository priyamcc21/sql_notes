select * from df_orders;
drop table df_orders;

create table df_orders (
    [order_id] int primary key,
    [order_date] date,
    [ship_mode] varchar(20),
    [segment] varchar(20),
    [country] varchar(20),
    [city] varchar(20),
    [state] varchar(20),
    [postal_code] varchar(20),
    [region] varchar(20),
    [category] varchar(20),
    [sub_category] varchar(20),
    [product_id] varchar(50),
    [quantity] int,
    [discount] decimal(7,2),
    [sale_price] decimal(7,2),
    [profit] decimal(7,2)
);

-- Find top 10 highest revenue generating products.
select top 10 product_id,
sum(sale_price) as total_sales  -- total_sales for each product
from df_orders
group by product_id             -- same products together
order by total_sales desc;      -- show highest total_sales

-- Find top 5 highest selling products in each region.
with cte as(
 -- Calculate total sales for each product in each region
select region,product_id,sum(sale_price) as total_sales
from df_orders
-- Group data by region and product_id
group by region,product_id)
-- Rank products based on total_ sales within each region
select *
from (
select *
,ROW_NUMBER() over(partition by region order by total_sales desc) as rank
from cte) A
where rank<=5

select distinct region from df_orders;

-- To generate a rank, we will use cte as(

-- Find month over month growth comparison for 2022 and 2023 sales.
-- example : - jan 2022 vs jan 2023

-- Step 1: Create a CTE to get total sales for each year and month
with cte as (
select year(order_date) as order_year -- get year from date
,month(order_date) as order_month, -- get month from date
sum(sale_price) as total_sales     -- total_sales 
from df_orders
group by year(order_date),month(order_date)
-- order by is not allowed in cte
-- order by year(order_date),month(order_date)
)

-- Step 2: Check monthly sales of 2022 and 2023
select order_month
, sum(case when order_year=2022 then total_sales else 0 end) as sales_2022  -- 2022 sales
, sum(case when order_month=2023 then total_sales else 0 end) as sales_2023 -- 2023 sales
from cte
group by order_month   -- group data by month
order by order_month   -- show months in order


-- for each category which month had highest sales.
-- Step 1: Calculate total sales for each category and month
with cte as(
select category,format(order_date,'yyyyMM') as order_year_month  -- year and month
,sum(sale_price) as total_sales         -- total_sales
from df_orders
group by category,format(order_date,'yyyyMM')
-- order by is not allowed in cte
-- order by category,format(order_date,'yyyyMM')
)

-- Step 2: Select the top sales month for each category
select * from(
select *,
row_number() over(partition by category
order by total_sales desc) as rank -- highest total_sales
from cte
) a
where rank=1          -- keep only top month



-- Which sub_category had highest growth by profit in 2023 compare to 2022
with cte as(
select sub_category,year(order_date) as order_year  -- year and month
,sum(sale_price) as total_sales         -- total_sales
from df_orders
group by sub_category,year(order_date)
-- order by is not allowed in cte
-- order by year(order_date),month(order_date) 
)
,cte2 as (
-- Step 2: Select the top sales month for each category
select sub_category
, sum(case when order_year=2022 then total_sales else 0 end) as sales_2022  -- 2022 sales
, sum(case when order_year=2023 then total_sales else 0 end) as sales_2023 -- 2023 sales
from cte
group by sub_category  -- group data by month
)
select top 1 *
,(sales_2023-sales_2022)*100/sales_2022
from cte2
order by (sales_2023-sales_2022)*100/sales_2022 desc