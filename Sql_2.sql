-- 1-	Create a table which shows region and count of distinct customers in each region as shown below. Verify the results by writing the SQL.
      Select region, count(distinct customer_id) as count_of_distinct_customers
     from  superstore
	 group by region;
    
	select * from Superstore_order_data;

   select distinct customer_id from  Superstore_order_data;
	 
 -- 2-	Convert the following SQL in tableau cross table and verify the results.

 select category, sub_category, SUM(sales) AS total_sales, AVG(quantity) AS avg_quantity, AVG(profit) AS avg_profit
 from  Superstore_order_data
where region IN ('Central', 'East')
group by category, sub_category
having  AVG(quantity) > 4;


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

--Data Analytics
--Data is information.
--Analytics
--It is a process that helps organizations understand their data, make more informed decisions, and improve their overall performance.

--Data Visualization
--Data visualization is the process of representing data and information graphically through charts, graphs, maps, and other visual tools.

-- What is Tableau
-- Tableau is the powerful data visualization tool used for converting raw data into an understandable format through interactive and shareable dashboards.
-- It provides wide range of visualization options to create charts, graphs, maps, and other visual representation of data.
--  Tableau is known for it's user friendly interface, allowing users to quickly and easily connect to various data sources , perform data analysis and share insights.
-- It is widely used in business intelligence to help organizations make data driven decisions.
-- It is by default summarizes our data.
--Tableau Ecosystem

-- Tableau offers a variety of products tailored to different needs and use cases in data visualization and business intelligence.

-- Here are the main product offerings from Tableau

-- 1.Tableau Desktop Public
-- 2.Tableau Desktop Professional
-- 3.Tableau Server
-- 4.Tableau Online
-- 5.Tableau Reader
-- 6.Tableau Prep

-- For connecting excel file to tableau
-- Microsoft Excel for .xlsx file.
-- Text File for .csv file.

-- Tableau Data Types
-- String values (text) Abc
-- Integer values (Decimal & Whole Numbers)
-- Data Values (DD/MM/YYY or MM/DD/YYYY)
-- Data & Time Values (DD/MM//YYYY HH:MM:SS)
-- Boolean Values (True or False)
-- Geographic Values (Region , Postal Code etc.)

-- Dimensions
-- Dimensions are qualitative fields that typically contain categorical data.
-- They describe the "What" , "Who", "Where", and "When" of your data.
-- Dimensions are used to segment and catogorize data and they often from the rows and columns of your data table.
-- They help in slicing and dicing your data to drill down into specific details.
-- By default dimensions are discrete.
-- Examples of dimensions include.
-- 1. Names (examples : - customer names, product names )
-- 2. Dates (examples : - order dates , birthdates)
-- 3. Geographic Locations (examples : - countries, cities)
-- 4. Categories (examples : - Product Categories , Departments)
-- In Tableau
-- 1. Dimensions are displayed in blue in the data pane.
-- 2. They are used to create headers, labels , and axes in charts.
-- 3. They are usually discrete (distinct , separate values).
-- Measures
-- Measures are qunatitative fields that typically contain numerical data. They represent the metrics or quantities that you want to analyze.
-- Measures are used to perform calculations , aggregate data and provide the value you want to analyze and visualize.

-- Examples of measure include:
-- Sales revenue
-- Profit
-- Quantity sold
-- Scores or ratings 

-- In Tableau
-- 1. Measures are displayed in green in the data pane.
-- 2. They are used to create axes and determine the size , length or position of marks in charts.
-- 3. They are usually continuous (can take any value within a range).
-- 4. By default measures are aggregated.
-- Examples : - sum, average , count.

-- Discrete Vs Continuous fields in Tableau.
-- Discrete fields are categorical and contain distinct, separate values.
-- They represent things that can be counted in distinct units  and are often used to segment and categorize data.
-- Discrete fields are typically used for creating headers/labels.
-- Discrete fields are represented in blue.
-- Examples : - Analytics, HR, Subcategory

-- Continuous fields are quantitative and represent measurable quantities that can take any value within a range.
-- They are typically used for axes that show a range of values, such as time series, measures and numerical ranges.
-- Continuous fields are represented in green.
-- Example : - 25

-- Subcategory in row
-- sum of sales in text
-- It is telling total sales for each Subcategory.
-- If we want to sort using sum(sales) for Subcategory. click on Subcategory go to field and select sum(sales)
-- and this is similar to this click on subcategory that is in row select sort and it will be done.
-- For sorting another option is Manual sort here we can select one by one and did it.
-- Click on Category and select nested sum(sales)
-- Nested sort showing highest sum(sales)
-- If we want grant total then go analysis that is on the top , go to totals  and select show row grand totals
-- This is for tableau.
-- In sql codes are like this for Subcategory and sum of sales.
--select sub_category,sum(sales)
--from orders_demo
--group by sub_category

-- We can change the sum(sales) to avg(sales) 
-- Just click on sum(sales) there it will show Measure (Sum) click on that and select average.
-- In this they are lot of options.

-- If we go no Subcategory and click on it and select describe then it will gives all information for Subcategory.

-- In below tableau it is showing 17 marks , it means they are 17 data points in this charts.

-- In sql codes are like this for Category , Subcategory and sum of sales.
--select category, sub_category,sum(sales)
--from orders_demo
--group by category, sub_category

-- In sql codes are like this for region, category , subcategory and sum of sales.
--select region ,category, sub_category,sum(sales)
--from orders_demo
--group by region, category, sub_category

-- Live Vs Extract Connection
-- Live connection means that tableau directly queries the data source in real time whenever you create with a visualization.
-- This ensures that you are always working with the most current data.
-- 1. Real time data : - Always provide the most up to date data.
-- 2. No storage required : - Data is not stored locally, reducing storage requirements on your machine.
-- 3. Dynamic Updates :- Any changes in the data source are immediately reflected in Tableau.

-- Extract involves creating a snapshot of data at the specific point in time and and storing it in Tableau's proprietary format(.hyper or .tde file).
-- The data is imported into Tableau, and all operations are performed on this static copy.
-- 1. Improved Performance : - Extracts are optimized for fast querying , resulting in better performance , especially with large datasets.
-- 2. Offline Access: - Extract can be used offline without needing constant access to the original data sources.
-- 3. Reduced Load on data source : - Since the data is extracted, it reduces the load on the original data source.

-- File Types in Tableau
-- Tableau Workbook (.twb) : - This file contains the definitions of the data sources, worksheets, dashboards, and stories but does not contain the actual data.
-- It's a lightweight file that saves references to the data.

-- Tableau Packaged Workbook (.twbx) : - This is a packaged version of a.twb file that includes the workbook along with any data sources and image used. It is useful for sharing workbooks with others who may not have access to the original data sources.

-- Tableau Data Extract (.hyper and .tde) :- These files contain a snapshot of your data optimized for fast query performance in Tableau.
-- .hyper is the newer format ,replacing .tde.

-- Tableau Fundamentals 
-- Data Granularity
-- Sorting
-- Calculated columns : - Boolean data types.

-- Tableau Order Of Operations
-- Extract filters
-- Data source filters
-- Context filters   -- sets, conditional filters, top N, fixed LOD
-- Dimension filters  -- Include / Exclude LOD, data blending
-- Measure filters  -- Forecasts, table calculations, clusters, totals
-- Table calculation filters -- Trend lines , reference lines

-- Dimension filters for tableau
-- go to tableau sheet Region in column, Sub Category in row and drag Sub Category in filter and here all  names are selected click ok.
-- If we don't want all the names then we can uncheck this.
-- go to filters where u putted Sub Category right click on that and select show filter.
-- If you go Sub Category filter on the top one arrow is there are lot of options are there we can apply anything one by one if we want.
-- Like example we have Single Value (list), Single Value (list), Single Value (dropdown), Single Value (slider), Multiple Values (list),  Multiple Values (dropdown),  Multiple Values (custom list),  Wildcard Match. 
-- I used here Multiple Values (dropdownn).
-- If we don't want that user don't see all options in filter then click on Sub Category arrow filter select customize and unselect show all value.
-- then it will written as Multiple values in the filter.
-- I selected all fliters options.

-- next doing Region in column ,  Sub Category in row ,  sum(sales) in text , drag ship mode in filter select all values then select show filter. then drag state in filter select all value and show filter.
-- When we are using two filters at the same time then it is and condition.
-- Ship Mode : Same Day and State: Alabama
--Sql code will be like this for this
--select region, sub_category , sum(sales) as total_sales
--from orders
-- Where ship_mode = 'Same Day' and State = 'Alabama'
--group by region, sub_category;

-- When we are applying multiple filters together in tableau then it is and condition. It is called dimension filter.
-- go to region arrow in filter select only relevant values.
-- so here only relevant values means after applying filter for the same day we have only south region.

-- Category is in row and Sub Category is in row and sum(sales) in text
--  drag sub category in filter Now we are using wildcard match it contains some values.
-- Match Value :
-- rage click ok
-- then it is giving output like this Category Office Supplies  Sub Category Storage  223,844
-- In wildcard match we have starts with , ends with , exactly matches.
-- We don't use  wildcard match.
-- Now using Top , I want top 3 Category only by sales
-- by field - Top 3 by sum(sales) select and click ok.
-- Top N filter apply before the dimension filter.
-- If we want to edit filter then choose edit filter option.
-- Using Context filter go to category filter select add to context.
-- Here Context filter apply first then Top N filter.
-- context filter is always in grey colour.
-- I want to apply filter based on sum(sales)
-- drag sum(sales) in filter select sum click next
-- There we have lot of options.
-- range of values , at least, at most, special
-- here, i am using at least
-- at least 100000 click ok
-- here I am seeing only those categories where sale is more than 100000 . (100 thousdand)
-- For this we are writting sql query like this
--  select sub_category , sum(sales) as total_sales
-- from orders
-- group by sub_category
-- having sum(sales) > 100000
-- order by total_sales desc # here we are sorting

-- For this we are writting sql query like this
--  select sub_category,region, sum(sales) as total_sales
-- from orders
-- Where ship_mode = 'Same Day'
-- group by sub_category, region
-- having sum(sales) > 5000
-- order by total_sales desc # here we are sorting
-- Now using range of values 
-- range of values 7000   and 9000
-- at least means >=
-- at most means <=
-- special used for null values , not null values and all values.

-- Tableau fundamentals 

-- Filters dimension/measures
-- Bar chart / line chart formatting
-- Marks types
-- Data Granularity in Tableau
-- Working with dates
-- Measure name / measure values
-- Calculated columns - > dimensions / measures/aggregated measures.
-- Dashboard overview and save to tableau public.

-- If we want to change the heading then click on that remove sheet name and write heading name and bold it and increase the size.
-- right click on category and select hide field from labels.

-- Most of time we will work with Bar chart and line chart.
-- In Marks if we go then we can change the chart type.
-- We can change the colour as well go to edit colour and choose colours.

-- We can change the size of the bar chart.
-- If we want to see sum(sales) in labels then drag sum(sales) in labels.
-- Tooltip 
-- go to Tooltip if you don't want to show category then remove it.
-- Write Total Sales sum(sales) is already here. make it in bold. and if you go in insert option there is lot of options you can use anything by using this.
-- now if we go to bar chart then total sales is showing.
-- If we add region in colour then it will represent each region in diffrent colours.
-- Adding Region in Tooltip
-- Region : <Region> make this bold and ok. go to insert and choose region.
-- Now if we go to chart then it is showing region : south , region : west and so on.
-- one chart has four sections. This is stacked bar chart.
-- Here we are doing group by region , category and sum(sales)
-- If we want to increase the chart then go to down of chart and drag it.
-- Tooltip - Write Total Sales sum(sales) is already here.
-- Region : <Region> make it bold and click ok.
-- In chart if colour is darker it showing highst sale, if it lighter colour then it is showing lowest sale.
-- In chart sale is showing 900k if we want change this in dollar then go to row sum(sales) right click on that and select format
-- Go to number select currency custom decimal place - 1 , display units - Thousands (K) , prefix/suffix - add $ (dollar).
-- Go to in chart right click on sales select edit axis select fixed , fixed start - 200000
-- If we reversed this then it will show negative.
-- If we go in furniture and right click on that then rotate label option is there.
-- I put category in row and sum(sales) in text but sales heading is not showing then this happen beacuse there is only one measure.
-- There are two options for this add profit there. then go to Measure names filter , edit filter and select only sales.
-- Now Sales heading is showing.
-- Another way is , I put category in row and sum(sales) in text. and in column write 'Total Sales'press enter.
-- Now Sales is showing but there is a sale in up right click on that select hide field labels for columns.
-- When I drag order date in row it is giving me Year(order date) and drag sales in label.
-- In sql code will be like this for that
-- select Year(order_date)as year_order, sum(sales) as total_sales 
-- from superstore 
-- group by Year(order date);
-- If we observe Year(order date) created hierarchy (If we click on + sign) then it will give us Quarter(order date).
-- If we go to Quarter(order date) (If we click on + sign) then it will give us Month(order date).
-- Right click on  Year(order date) there are different options Year, Quarter, Month, Day
--If we select quarter then it will give us Quarter(order date).It is giving each year , each quarter it is showing.
-- But this is given in two parts 
-- 1. Date Parts (This is Discrete) Discrete is always in blue colour.
-- 2. Date Values (This is Continuous) Coninuous is always in green colour.
-- If we choose month in the date part it will give us month(order date)
-- If we choose month in the date values it will give us Month may 2015 like that, it is giving us month and year both.
-- Drag order date in column right click on that and select Month may 2015 - It is showing each month and year separate sales.
-- Drag sales in row
-- Marks type is Bar.

-- Drag order date in column right click on that select week number week 5 2015 - It is showing each week.
-- Drag sales in row.
-- Marks type is Bar.
-- If we go to order date right click on that and select exact then it will give us exact date for each data it is showing.
-- Drag order date in column right click on that select Month May 2015 , Sales in row.
-- When we are creating charts for date we are creating line chart.
-- Marks type is Line.

-- Drag Category in rows and sales in text , drag order date in filter , select Year , select all click ok.
-- Show filter.
-- go to order date filter right click select quarter q2 2015.
-- It is asling Relative dates, Range of dates, Starting date, Ending date, Special
-- Select Starting date - 1/1/2020 click ok - It will give me all the data on 2020.

-- If we want to create calculated field then we can see search in that right side one arrow is there click on that then create calculated field will be open.
-- There Calculation1 is written remove it and write country_region just concatenate here - [country]+' '+[region]
-- It is showing The calculation is valid. and put space in between click on and it is created and it is showing = sign.
-- = sign means we are created that column. It is showing like this =Abc
-- in sql code will be like this 
-- select concat(country, ' ', region) as country_region , sum(sales)
-- from superstore
-- group by concat(country, ' ', region)

select country,region,concat(country, ' ',reg),as country_regionsales from superstore 
-- For each row it will concatinate and create a new column.
-- from superstore
-- group by concat(country, ' ', region)

-- 
-- Drag country_region in row and sales in text.
-- If we go in country_region and right click on it and select describe then it will show all the information for country_region.
-- Here we can see formula too that we are created.

-- Drag Measure Names in column  , category in row ,drag region in rowdrag Measure Names in filter drag measure values in text and select sum(Profit) , sum(sales)
-- create calculated field
--Calculation1 is written remove it and write aggregated_profit_sales_ratio
-- write sum([Profit])/sum([Sales]) click ok.
--The calculation is valid.
-- It is created and showing like this =# aggregated_profit_sales_ratio , here = means we are created this column.
-- drag aggregated_profit_sales_ratio in text right click on that select format , select number custom.
-- 2 decimal values click ok. it is showing like this 0.02. 

-- If we want to create a dashboard go to next sheet right click on that and select new dashboard.
-- drag  sheets on this.
-- if we want to filter then click on chart go to arrow sign select filter Category
-- Category filter only applying for Category , it is not applying for other sheets.
-- If we want it is applied for all the sheets of the charts then go to category filter one arrow is there click on that.
-- select apply to worksheets - select all using this data sources. This filter is applied for all the sheets.

-- in sql count(*) - counts the number of rows.

-- Drag Category in row , drag category in filter ,drag order date in filter - select Year.
-- For Year(Order Date) show filter.
-- Drag sales in text and select count - count(sales)
-- click on the up on sheet below <Sheet Name> go to insert and select <YEAR(Order Date)>.
-- If we select filter then it will show in title 2018,2019 like that.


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









