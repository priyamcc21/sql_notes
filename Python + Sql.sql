select * from df_orders;

-- Now we are doing some data analysis.
-- Find top 10 highest revenue from generating products.
select top 10 product_id,sum(sale_price) as total_sales  -- Show only top 10 products, add all sale_price as total_sales.
from df_orders
group by product_id      -- group same products together.
order by total_sales desc  --  Sort from highest to lowest sales.
;

-- Find top 5 highest selling products in each region.
with cte as (
-- Select region and product_id
-- Calculate total sales for each product in each region.
select region,product_id,sum(sale_price) as total_sales
from df_orders
-- Group data by region and product_id
group by region,product_id)
-- Select all columns from the ranked data
select * from(
-- Assign rank to each product within a region
-- Highest selling product gets rank 1
select *
,row_number() over(partition by region    --partition by region -> Ranking starts for each region.
order by total_sales desc) as rank        -- order by total_sales desc -> Sort by highest total_sales.
from cte) A                               -- A is just a name we give to the result, so SQL knows what data we are talking about.
-- Filter only top 5 products per region.
where rank<=5
;


select * from 
df_orders
;

select distinct region 
from df_orders;


-- CTE in sql.
-- CTE (Common Table Expression)
-- CTE is a result that is used for a short time inside a query.
-- It is like giving a name to a query.
-- Created using the WITH keyword.
-- Helps us to write SQL in steps.
-- Makes long queries easy to understand.
-- CTE works like a small table inside a query.
-- Used only inside one query.
-- Automatically disappears after query runs.

--Row_number() in SQL
-- It numbers rows like 1, 2, 3…
-- Numbering depends on how you sort the data
-- PARTITION BY means restart counting for each group
-- Every row gets a unique number (no same numbers)


-- OVER() in sql.
-- Used with window functions.
-- Tells SQL how to process rows.
-- ORDER BY -> decides the order.

-- PARTITION BY -> divides data into separate groups
-- Does not reduce rows -> keeps all rows, just works group-wise
-- GROUP BY -> combines rows and shows fewer rows.


-- Find month over month growth comparison for 2022 and 2023 sales eg: jan 2022 vs jan 2023.
with cte as(
select year(order_date) as order_year,month(order_date) as order_month
,sum(sales_price) as total_sales
from df_orders
group by year(order_date), month(order_date)
-- order by year(order_date), month(order_date)
)
select order_month 
,case when order_year = 2022 then sales else 0 end
,case when order_year = 2023 then sales else 0 end
from cte
order by order_month
group by order_month
;