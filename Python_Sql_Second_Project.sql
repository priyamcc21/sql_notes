select * from netflix_raw;

select * from netflix_raw
order by title;           -- title column contains question marks (???)
                         -- The data is not coming properly.

-- After loading the netflix_raw data into SQL Server.
-- Data types were created automatically.
-- Click on the netflix_raw table and go to Columns.
-- All columns are created as VARCHAR.

-- The problem is VARCHAR cannot store foreign characters
-- We will create the table again as an empty table
-- This time, we will use NVARCHAR for the columns

-- Here, the second problem is that using MAX for everything is not good for performance.
-- Instead of using MAX, we can calculate the lengths in Python and find the lengths for all.
-- Running MAX in Sql for all columns will take a lot of time, so it's better to find the lengths in Python.

drop table dbo.netflix_raw;



create table dbo.netflix_raw (
show_id nvarchar(10) primary key,
type nvarchar(10) null,
title nvarchar(200) null,
director nvarchar(250) null,
cast nvarchar(1000) null,
country nvarchar(150) null,        -- My data contains foreign characters that's why here,  
date_added nvarchar(20) null,      -- I am using nvarchar data type here.
release_year int null,             -- release_year was bigint earlier, now I changed to int
 	                             
rating nvarchar(10) null,
duration nvarchar(10) null,
listed_in nvarchar(100) null,
description nvarchar(500) null
);

select * from netflix_raw;

-- Filter data to get details of a show_id
select * from netflix_raw
where show_id = 's5023';

-- Data Cleaning
select * from netflix_raw;
-- remove duplicates
select show_id, count(*)   -- show_id column is unique, there is no duplicates.
from netflix_raw           -- so, in our create code in show_id instead of using null for show_id,
group by show_id           --  I write their primary key.    
having count(*)>1          -- Now, I drop this table and created this table again.
;                          -- After that, In python, I run all codes again.


-- remove duplicates
select title, count(*)   
from netflix_raw
group by title
having count(*)>1
;

select upper(title), type 
from netflix_raw
group by upper(title), type
having count(*)>1

select * from netflix_raw
where concat(upper(title), type) in (               -- This is the data which has duplicates.
select concat(upper(title), type) 
from netflix_raw
group by upper(title), type
having count(*)>1
)
order by title
; 

-- To remove these duplicates
-- CTE in SQL
-- CTE stands for Common Table Expression.
-- CTE is a result that is used for a short time inside a query.

-- ROW_NUMBER() in SQL
-- ROW_NUMBER() is a window function that gives a unique number to each row.
-- Numbers start from 1
-- Numbering is done row by row.
-- Uses ORDER BY to decide the order
-- Used for ranking, finding duplicates, and top records.

-- OVER() in SQL
-- OVER() tells SQL how a window function should work.
-- Think of it as instructions for calculating rows.
-- It is used with window functions like ROW_NUMBER(), RANK(), SUM()
-- GROUP BY in sql
-- GROUP BY -> combines many rows into fewer rows.
-- Row count becomes less

-- OVER() -> keeps all original rows.
-- OVER() only adds calculated values to each row.
-- Row count remains the same.
-- Useful when we need totals, ranks, or numbers without losing data.
-- PARTITION BY (in CTE)
-- PARTITION BY means dividing data into groups.
-- Calculations run separately for each group.
-- Used with OVER() and window functions.
-- rows stay the same.
-- When we use PARTITION BY, calculations like count, rank, or total 
-- restart for each group separately.
-- rank = 1 -> select only the first row in each group.
-- rank > 1 -> select all the extra rows after the first one.
-- Easy way to remember:
-- rank = 1 -> top rows; rank > 1 -> rest of the rows
with cte as (
select * 
, ROW_NUMBER() over(partition by title, type order by show_id) as rank
from netflix_raw
)
select * 
from cte 
where rank > 1

-- There are columns
-- For example,
-- In director column , for one movie can be directed by multiple directors.
-- They are comma separated values, all directors comes together using commas in one line.
-- It is similar for cast column as well.
-- They are comma separated values, all cast comes together using commas in one line.

-- It is similar for listed_in column as well.
-- They are comma separated values, all movie type comes together using commas in one line.

-- For example,
-- For Movie, it can release in multiple countries.
-- They are comma separated values, all country comes together using commas in one line.
-- We will create separate tables for these data.


-- If a movie has more than one director, show each director on a separate row.
select show_id , value as movie_type
from netflix_raw
cross apply string_split(director,',')







