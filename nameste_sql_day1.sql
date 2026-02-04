-- Database in SQL
-- A database is a place to store and organize data (like a digital filing cabinet).
-- digital filing cabinet :- It stores data safely and lets us find or update it easily using a computer.
-- Data is stored in tables (like Excel sheets).

-- Each table has:
-- Rows -> Each record (example:- one student)
-- Columns → details of each record (example:- Name, Age, Grade)
-- A Primary Key uniquely identifies each record (e.g., StudentID).
-- SQL(Structured Query Language) is used to create, read, update, and delete data in a database.

-- Types of Databases
-- 1. Relational Database (RDBMS)
--  It stores data in tables like in (rows and columns).
--It is use in SQL to manage data.
-- Example: MySQL, Oracle.

-- 2. Object-Oriented Database
-- It stores data as objects like in programming.
-- Example: ObjectDB.

-- 3. Hierarchical Database
-- It stores data in a tree structure like in (parent–child).
-- Example: IBM , IMS.

-- 4. Network Database
-- Data is linked like a graph, where one record can have many connections.
-- Example: IDMS.

-- 5. NoSQL Database
-- Stores data in non-tabular forms like in (documents, key-value pairs).

-- Example: MongoDB.

-- Table in SQL
-- A table stores data in a database in the form of rows and columns (like an Excel sheet).
-- Rows → show records (each entry).
-- Columns → show fields (type of information).
-- Each table has a name (example: Students).
-- A Primary Key is a column that gives a unique ID to each record.


-- creating structure in the database.
-- In sql, there are five types of commands.
-- 1. DDL -> Data Definition Language.

-- This is a Data Definition Language.
-- This is a DDL Command.
-- When we are creating a structure , removing a structure , drop a table,Truncate a table and alter table these are coming in  Data Definition Language.

-- CREATE – create table/database
-- ALTER – used to change the table.
-- DROP – delete structure
-- TRUNCATE – clears all data but keeps the table.
-- we need to store this data
-- Works on tables, databases, columns.
 
create table amazon_orders
(
order_id integer,
order_date date,
product_name varchar(100),
total_price decimal(6,2),
payment_method varchar(20)
);

-- 2. DML -> Data Manipulation Language.
-- When we inserting the data , updating data ,delete data these are coming in Data Manipulation Language.
-- INSERT – add data

-- UPDATE – change data

-- DELETE – remove data
-- Works on data inside the table

insert into amazon_orders values (1, '2022-10-01', 'Baby Milk ', 30.5, 'UPI');
insert into amazon_orders values (2, '2022-10-02', 'Baby Powder ', 130, 'Credit Card');
insert into amazon_orders values (3, '2022-10-01', 'Baby Cream ', 30.5, 'UPI');
insert into amazon_orders values (3, '2022-10-02', 'Baby Soap ', 130, 'Credit Card');

-- 3. DQL -> Data Query Language.
-- when we are writing select * , This is Data Query Language.
-- Works on getting data from the table.
select * from amazon_orders;


-- 4. DCL – Permission Commands

-- Used to give or remove access to users.
-- Works on: Giving or removing user access.
-- Examples: GRANT, REVOKE

-- GRANT – give permission

-- REVOKE – remove permission

-- 5. TCL – Transaction Commands

-- Used to save or undo your work.
-- Works on saving changes or canceling them.
-- Examples: COMMIT, ROLLBACK, SAVEPOINT
-- COMMIT – save changes

-- ROLLBACK – undo changes

-- SAVEPOINT – create a checkpoint































-- limiting columns or selecting specific columns
select order_date from amazon_orders; -- for one column
select order_date,product_name from amazon_orders; -- for two columns
select order_date,product_name, total_price from amazon_orders; -- for three columns

-- limiting rows
select top 2 * from amazon_orders;
select top 5 * from amazon_orders;

-- data sorting
select * from amazon_orders
order by order_date;

-- here, data is sorted in order_date.
-- By default it will sort in ascending order (asc).

-- If we want sort this data in descending order(desc)

select * from amazon_orders
order by product_name desc;

select * from amazon_orders
order by order_date desc;

-- Data is sorted on order_id in descending order.
select order_id, product_name from amazon_orders
order by order_id desc;

-- order_id is not there in the output but data is sorted in the order_id.
select product_name from amazon_orders
order by order_id desc;

-- It will first sort on order_date then it will sort in product_name.
select * from amazon_orders
order by order_date desc, product_name asc;

select * from amazon_orders
order by order_date desc, product_name asc;

select * from amazon_orders
order by order_date desc,product_name desc,payment_method;

select * from amazon_orders;

/*
data types -> 1,2,3,-1,-2
date ->'2020-11-01'
varchar(100) -> 'baby milk'
decimal(5,2) -> 1234.45


dbo. amazon_orders
dbo is schema.
schema is different folders within a database.

*/


-- single line comment.

/*
multiple line comment

*/

-- When we don't want our creating table.
-- Then we can drop the tables.
-- for deleting a table we will use drop table.

-- delete a table
drop table amazon_orders;
-- now this amazon_orders table is not there in the database.

-- delete a data
delete from amazon_orders;

select * from amazon_orders;

-- Importing the excel data in sql.
-- I am importing the data in namestesql database.
-- Go to namestesql database right click on that, select task, then select import data.
-- click on next, select data source, I selected Microsoft Excel.
-- click on browse and select excel file
-- click on next
-- In destination, select sql server native client 11.0
-- click on next
-- select Orders table here, then it will come like this [dbo].[Orders]
-- when we click on edit mappings, there it will show all the data types.
-- click on next, click on next, then click on finish.
-- Now, it is importing all the data.
-- It is showing Success , now close.

-- Using importing order data i created.
select * from orders_demo;


select top 5 * from orders_demo;

-- if we want see only two columns
select order_id, order_date from orders_demo;;

-- Sort the data
select order_id, order_date from orders_demo
order by order_date;

-- Create table in hr schema
create table hr
(
id integer,
name varchar(10)
);

insert into hr
values(1,'Rani');

select * from hr;
-- go to Security right click on that, go to new then select schema
-- Schema Name : - hr , click ok

-- Creating another schema
-- go to Security right click on that, go to new then select schema
-- Schema Name : - sales , click ok

-- Create table in sales schema
create table sales
(
id integer,
name varchar(10)
);

insert into sales
select id, name from hr;


-- ALTER Command in SQL
-- The ALTER command is used to change an existing table's structure.
-- It does not delete the table or it's data, it is only changes its design.
-- Use ALTER to update table design without losing data.
-- ALTER is Modify table design (add, change, rename, or delete columns).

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
alter table amazon_orders alter column order_date date; -- It will through error, The data type should be match the existing data.
-- If table is empty we can change from any date type to any other datatype.
alter table amazon_orders alter column product_name varchar(5); -- It will through error because some product names have more than 5 characters,
-- so reducing the column size to varchar(5) is not allowed.

alter table amazon_orders alter column product_name varchar(20); -- This is correct.

alter table amazon_orders alter column order_date varchar(20); -- VARCHAR() works for any kind of text data, not for numeric or date values.
 
-- VARCHAR only stores text data (letters, numbers as text, symbols).

-- It doesn't work for dates, numbers, or binary data — for those, we use types like DATE, INT, or BLOB.

alter table amazon_orders alter column order_date datetime;

select * from amazon_orders;

-- Using DATETIME data type, we can see both date and time in the order_date output.

insert into amazon_orders values (1, '2022-10-01', 'Baby Milk ', 30.5, 'UPI');
insert into amazon_orders values (2, '2022-10-02', 'Baby Powder ', 130, 'Credit Card');
insert into amazon_orders values (3, '2022-10-01', 'Baby Cream ', 30.5, 'UPI');
insert into amazon_orders values (3, '2022-10-02', 'Baby Soap ', 130, 'Credit Card');


insert into amazon_orders values (5, '2022-10-01 12:05-12', 'Shoes', 132.5, 'UPI');

insert into amazon_orders
values (5, '2022-10-01 12:05:12', 'Shoes', 132.5, 'UPI');


insert into amazon_orders values (6, '2022-10-01 12:05-12', 'null', 132.5, 'UPI','Rani');

insert into amazon_orders (order_id, order_date, product_name, total_price, payment_method)
values (6, '2022-10-01 12:05:12', null, 132.5, 'UPI');

insert into amazon_orders (order_id, order_date, product_name, total_price, payment_method)
values (6, '2022-10-01 12:05:12', 'null', 132.5, 'UPI');

-- here this 'null' is a string.
-- here, product_name is null.
-- This Null is differnt here.


select * from amazon_orders;

-- The ALTER TABLE statement always adds the new column at the last of the table.
-- null means here we don't have any value,
-- When some data is unknown or missing, we store it as NULL.

-- add a column in a existing table.
alter table amazon_orders add user_name varchar(20);
alter table amazon_orders add category varchar(20);
select * from amazon_orders;

-- delete a column in a existing table.
alter table amazon_orders drop column category;
select * from amazon_orders;

drop table amazon_orders;


-- Constraints

create table a_orders
(
order_id integer NOT NULL,     -- -- means this column cannot have NULL values
order_date date,
product_name varchar(100),
total_price decimal(6,2),
payment_method varchar(20)
);

insert into a_orders values (null, '2022-10-01', 'Shoes', 132.5, 'UPI');
-- It will throw an error because we defined that column as NOT NULL.
-- For any other column (which is not defined as NOT NULL), it will accept NULL and run successfully.
insert into a_orders values (1, '2022-10-01', 'Shoes', 132.5, null);

select * from a_orders;

-- delete a table

drop table a_orders;

create table a_orders
(
order_id integer NOT NULL,      -- NOT NULL Constraint means this column cannot have NULL values
order_date date,
product_name varchar(100),
total_price decimal(6,2),
payment_method varchar(20) check (payment_method in ('UPI', 'CREDIT CARD')), -- Check Constraint
discount integer check (discount <= 20) -- Check Constraint
);

insert into a_orders values (1, '2022-10-01', 'Shoes', 132.5, 'UPI');

insert into a_orders values (1, '2022-10-01', 'Shoes', 132.5, 'UPI', 1);

select * from a_orders;

-- Unique Constraint

-- delete a table

drop table a_orders;

create table a_orders
(
order_id integer NOT NULL UNIQUE,      -- NOT NULL Constraint means this column cannot have NULL values
order_date date,
product_name varchar(100),
total_price decimal(6,2),
payment_method varchar(20) check (payment_method in ('UPI', 'CREDIT CARD')), -- Check Constraint
discount integer check (discount <= 20) -- Check Constraint
);


insert into a_orders values (1, '2022-10-01', 'Shoes', 132.5, 'UPI', 20);

select * from a_orders;

insert into a_orders values (1, '2022-10-01', 'Shirts', 132.5, 'UPI', 20); --  It will throw an error because here key is not unique , here 1 repeating two times.

-- default Constraint

drop table a_orders;

create table a_orders
(
order_id integer NOT NULL UNIQUE,      -- NOT NULL Constraint means this column cannot have NULL values
order_date date,
product_name varchar(100),
total_price decimal(6,2),
payment_method varchar(20) check (payment_method in ('UPI', 'CREDIT CARD')), -- Check Constraint
discount integer check (discount <= 20), -- Check Constraint
Category varchar(20) default 'Means Wear' -- default Constraint
);

insert into a_orders values (1, '2022-10-01', 'Shirts', 132.5, 'UPI', 20, 'Kids Wear');


select * from a_orders;

insert into a_orders values (1, '2022-10-01', 'Shirts', 132.5, 'UPI', 20, 'Kids Wear');

insert into a_orders values (1, '2022-10-01', 'Shirts', 132.5, 'UPI', 20, '');  

insert into a_orders (order_id,order_date,product_name,total_price,payment_method)
values(7,'2022-10-01','Shirts', 132.5, 'UPI');

insert into a_orders (order_id,order_date,product_name,total_price)
values(1,'2022-10-01','Shirts', 132.5);

select * from a_orders;


-- Constraints
-- Constraints are rules that protect data quality by stopping wrong, missing, or duplicate data.

-- Types of Constraints:

-- 1. NOT NULL – The column cannot be empty.
-- Example: Name must always be filled.

-- 2. UNIQUE – All values must be different (no duplicates).
-- Example: Each email ID must be unique.

-- 3. PRIMARY KEY – Uniquely identifies each row, it cannot be NULL.
-- Example: Student ID.

-- 4. FOREIGN KEY – Links one table to another.
-- Example: Department ID connects students to their department.

-- 5. CHECK – Sets a condition for valid data.
--  Example: Age must be 18 or more.

-- 6. Gives a default value if none is entered.
-- Example: Status = ‘active’ if not provided.

-- 7. Composite Primary Key
-- A primary key can also be made up of multiple columns.
--This is known as a compound primary key or a composite primary key. 
-- It is used when a single column cannot uniquely identify each row in a table.

-- The combination of columns in a compound primary key must be unique for each row. 
-- The combination of values in the columns must be unique, even if the individual columns are not.

-- Challenge
-- Create a table called orders with the following columns:

order_id of type INTEGER
product_id of type INTEGER
quantity of type INTEGER
A compound primary key consisting of the order_id and product_id columns.


-- Create a table called orders with the following columns:
CREATE TABLE ORDERS (
    ORDER_ID INTEGER,
    PRODUCT_ID INTEGER,
    QUANTITY INTEGER,
    PRIMARY KEY (ORDER_ID, PRODUCT_ID)
);










CREATE TABLE employees (
    department_id INTEGER,
    employee_id INTEGER,
    name TEXT,
    PRIMARY KEY (department_id, employee_id)
);

-- In the example above,
-- the primary key of the employees table is a combination of the department_id and employee_id columns.
-- This means that the combination of values in these two columns must be unique for each row.










-- A primary key is a special column within a table. 
-- It must be unique for each row and cannot contain a NULL value. 
-- In addition, there can only be one primary key in a table.


-- Challenge
-- Create a table called users with the following columns:

id of type INTEGER as the primary key
username of type TEXT
-- Create a table called videos with the following columns:

id of type INTEGER as the primary key
title of type TEXT
owner_id of type INTEGER


CREATE TABLE USERS(
    ID INTEGER PRIMARY KEY,
    USERNAME TEXT
);


CREATE TABLE VIDEOS(
    ID INTEGER PRIMARY KEY,
    TITLE TEXT,
    OWNER_ID INTEGER
);

-- A foreign key is a column or a group of columns in a table that references a column in another table. 
-- It shows a relationship between two tables.

-- A foreign key does not have to be unique, but it must match an existing value in the referenced column.
-- The referenced column must be a primary key or have a unique constraint.


-- Challenge
-- Create a table called departments with the following columns:

id of type INTEGER as the primary key
name of type TEXT
Create a table called employees with the following columns:

-- Create a table called employees with the following columns:

id of type INTEGER as the primary key
name of type TEXT
department_id of type INTEGER that references the id column in the departments table


-- Create a table called departments with the following columns:
CREATE TABLE DEPARTMENTS (
    ID INTEGER PRIMARY KEY,
    NAME TEXT
);


-- Create a table called employees with the following columns:
CREATE TABLE EMPLOYEES (
    ID INTEGER PRIMARY KEY,
    NAME TEXT,
    DEPARTMENT_ID INTEGER REFERENCES DEPARTMENTS (ID)

);


-- Check Constraint
-- A check constraint is a rule that defines valid values for a column. 
-- It allows you to specify a condition that each row in a table must satisfy.

CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    age INTEGER CHECK (age >= 18)


-- Another example of a check constraint is to ensure that a column only accepts values from a specific set.

CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    status TEXT CHECK (status IN ('active', 'inactive'))
);


-- In this example, the status column can only have the values 'active' or 'inactive'.

-- Challenge
-- Create a table called products with the following columns:

id of type INTEGER as the primary key
name of type TEXT
price of type INTEGER with a check constraint that ensures the price is greater than or equal to 0
status of type TEXT with a check constraint that ensures the status is either 'available' or 'out of stock'


CREATE TABLE PRODUCTS (
    ID INTEGER PRIMARY KEY,
    NAME TEXT,
    PRICE INTEGER CHECK (PRICE >= 0),
    STATUS TEXT CHECK (STATUS IN ('available', 'out of stock')

    
));








drop table a_orders;

create table a_orders
(
order_id integer NOT NULL UNIQUE,      -- NOT NULL Constraint means this column cannot have NULL values
order_date date,
product_name varchar(100),
total_price decimal(6,2),
payment_method varchar(20) check (payment_method in ('UPI', 'CREDIT CARD')) default 'UPI', -- Check Constraint
discount integer check (discount <= 20), -- Check Constraint
Category varchar(20) default 'Means Wear' -- default Constraint
);

drop table a_orders;


create table a_orders
(
order_id integer NOT NULL ,      -- NOT NULL Constraint means this column cannot have NULL values
order_date date,
product_name varchar(100),
total_price decimal(6,2),
payment_method varchar(20) check (payment_method in ('UPI', 'CREDIT CARD')) default 'UPI', -- Check Constraint
discount integer check (discount <= 20), -- Check Constraint
Category varchar(20) default 'Means Wear' -- default Constraint
Primary Key(order_id, product_name)
);

insert into a_orders (order_id,order_date,product_name,total_price, payment_method)
values(1,'2022-10-01','Shirts', 132.5, default); -- In order_id value is null.


insert into a_orders values (1, '2022-10-01', 'Shirts', 132.5, 'UPI', 20, 'Kids Wear');

insert into a_orders values (1, '2022-10-01', 'Shirts', 132.5, 'UPI', 20, '');  

insert into a_orders (order_id,order_date,product_name,total_price,payment_method)
values(7,'2022-10-01','Shirts', 132.5, 'UPI');

insert into a_orders (order_id,order_date,product_name,total_price)
values(7,'2022-10-01','Shirts', 132.5);

insert into a_orders (order_id,order_date,product_name,total_price, payment_method)
values(2,'2022-10-01','Shirts', 132.5, default);


insert into a_orders (order_id,order_date,product_name,total_price, payment_method)
values(3,'2022-10-01','Jeans', 132.5, default); -- In order_id value is null.


select * from a_orders;

select * from a_orders order by order_id desc; --  order_id sorted by descending order.

select * from a_orders order by order_id; -- By default ,  order_id sorted by ascending order.

-- Primary Key is similar to Unique key. beacause
-- Both don't allow duplicate values — each value must be unique.
-- Both are used to identify records uniquely in a table.
-- Example:
--If we have a Students table —

-- StudentID (Primary Key) ->  each student has a unique ID.

-- Email (Unique Key) ->  each student has a unique email, no duplicates.

-- Where is filter the data.
-- Where condition is checking row by row.

-- delete with a filter condition.

delete from a_orders where order_id = 2;

select * from a_orders;

delete from a_orders where product_name = 'Jeans';


-- Update all orders to have a discount of 10.
update a_orders
set discount = 10

select * from a_orders;

-- Update discount 10 for order_id 2
update a_orders
set discount = 10
where order_id = 2;

select * from a_orders;

-- Update order_id to 3 for all orders.
update a_orders
set order_id = 3

select * from a_orders;

-- Update product name from 'Shirts' to 'Jeans_1'
update a_orders
set product_name = 'Jeans_1'
where product_name = 'Shirts';


-- Select statement
select * from a_orders;




select * from orders;

select order_id, order_date from orders; -- For checking two columns

select top 5 order_id, order_date from orders; 

-- Sorting the data , by default in ascending order
select top 5 order_id, order_date from orders
order by order_date;

select top 5* 
from orders
order by order_date desc;

-- orders of execution 
-- It will go first orders_demo table then it will do order by on order_date then it will go to top 5 record.

-- To get distinct value of a column
select distinct ship_mode from orders;

select distinct order_date from orders
order by order_date;

-- distinct
-- distinct ensures our results don't repeat the same values.
-- Remove duplicate values from query results.
-- Works on one column or multiple columns.

select distinct ship_mode, segment from orders;

select distinct * from orders;

-- Filter the data using where clause

select * from orders
where ship_mode = 'First Class';


select * from orders
where order_date = '2021-11-10';


select * from orders
where quantity = 5;

select * from orders
where quantity >= 5;

select order_date,quantity from orders
where quantity >= 5
order by quantity;

select top 5 order_date,quantity from orders
where quantity >= 5
order by quantity;

-- orders of execution 
-- It will first read the orders_demo table, then apply the filter, then sort by quantity, and finally pick the top 5 records.


-- Operators in SQL are keywords used to perform actions like calculations, comparisons, and filtering data in queries.

-- Comparison Operators is use to compare values
-- =	Equal to	WHERE age = 18
--  !=	Not equal to	WHERE city != 'Delhi'
-- > Greater than	WHERE salary > 50000
-- < Less than	WHERE marks < 40
-- >= Greater or equal	WHERE age >= 18
-- <= Less or equal	WHERE age <= 60

-- To check NULL values, use IS NULL or IS NOT NULL.

-- Logical Operators  is use to combine conditions

-- AND Both conditions true	WHERE age > 18 AND city = 'Delhi'
-- OR Any one condition true	WHERE age < 18 OR city = 'Delhi'
-- NOT Negative condition WHERE NOT city = 'Delhi'


-- Special Operators – Used for advanced filtering

-- BETWEEN	: - WHERE age BETWEEN 18 AND 30
-- IN	Match from list	WHERE city IN ('Delhi', 'Mumbai')
-- LIKE Pattern match	WHERE name LIKE 'A%' → starts with A
-- IS NULL	Check null values WHERE address IS NULL

select top 5 order_date,quantity from orders
where quantity >= 5
order by quantity desc;

select order_date,quantity 
from orders
where quantity >= 5
order by quantity desc;

select top 5 order_date,quantity from orders
where quantity != 5
order by quantity desc;


select * from orders
where order_date < '2020-12-18'
order by order_date desc;


select * from orders
where order_date between '2020-12-18' and '2020-12-19'
order by order_date desc;

select * from orders
where quantity between 3 and 5
order by quantity desc;

select * from orders
where ship_mode in ( 'First Class', 'Same Day');


select distinct ship_mode from orders
where ship_mode in ( 'First Class', 'Same Day');

-- in() function is used for multiple value.
-- = is used for single values.

select * from orders
where quantity in ( 3, 5);

select * from orders
where quantity in ( 3, 5, 4);


select distinct ship_mode from orders
where ship_mode not in ( 'First Class', 'Same Day');


select distinct ship_mode from orders
where ship_mode > 'First Class';

select distinct ship_mode from orders
where ship_mode > = 'Second Class';

-- The AND operator is used to filter records based on more than one condition.
-- The AND operator displays a record if all the conditions are TRUE.
-- AND filter always decrease rows.
select order_date,ship_mode,segment from orders
where ship_mode = 'First Class' and segment = 'Consumer';

-- The OR operator is used to filter records based on more than one condition.
-- The OR operator displays a record if any of the conditions are TRUE.
--  -- OR filter always increase rows.
select order_date,ship_mode,segment from orders
where ship_mode = 'First Class' or segment = 'Consumer';


select distinct ship_mode from orders
where ship_mode in ('First Class', 'Same Day') ;

select distinct ship_mode from orders
where ship_mode = 'First Class' or ship_mode = 'Same Day';
-- These both conditions are same.

select * from orders_demo where quantity>5 and order_date < '2020-11-08';  

-- CAST() is used to convert a value from one data type to another.
-- Alias is use to make queries easier to read.
-- It does not change the actual table or column name in the database.
select cast(order_date as date) as order_date_new , *
from orders;

select cast(order_date as date) as order_date_new , *
from orders
where cast(order_date as date) = '2020-11-20';

select * from orders;

select *,profit/sales as ratio
from orders;

select *,profit/sales as ratio,profit*sales as total
from orders;

-- getdate() gives the current date.

select *,profit/sales as ratio,profit*sales,GETDATE() as total
from orders;

-- Pattern matching like operator.
-- LIKE operator is used to find words that match a pattern.
-- It helps us to search for parts of words, letters, or numbers instead of the whole exact value.
-- We can use % for any number of characters and _ for a single character.

select order_id, order_date,customer_name
from orders
where customer_name like 'C%'
;

-- 'C%' means customer_name starts with C , % means after C we can have any letters.


-- 'Chris%', Chris means customer_name starts with 'Chris' , % means after Chris we can have any letters.
select order_id, order_date,customer_name
from orders
where customer_name like 'Chris%'
;

-- '%Schild', %  means customer_name starts with any letters ,  Schild means customer_name ending with 'Schild' . 
select order_id, order_date,customer_name
from orders
where customer_name like '%Schild'
;


-- '%Allen', % means customer_name starts with any letters ,  Allen means customer_name ending with Allen . 
select order_id, order_date,customer_name
from orders
where customer_name like '%Allen'
;

-- '%t' , % means customer_name starts with any letters , t means customer_name ending with t
select order_id, order_date,customer_name
from orders
where customer_name like '%t'
;

-- '%even%' means customer_name starts with any letters , It is ending with any letters but somewhere in between it is ven letters.
select order_id, order_date,customer_name
from orders
where customer_name like '%ven%'
;

-- If it is starting with a and it is ending with a.
-- 'A%a' means  customer_name starts with A , % means somewhere in between after A we can have any letters, It is ending with a letters.
select order_id, order_date,customer_name
from orders
where customer_name like 'A%a'
;

-- UPPER() is used to change text into capital letters.

select order_id, order_date,customer_name,UPPER(customer_name) as name_upper
from orders
where customer_name like 'A%a'
;

select order_id, order_date,customer_name,UPPER(customer_name) as name_upper
from orders
where customer_name like 'A%A'
;

select * from orders;

-- _ (underscores) means atleast one character.
-- There should be any one character, then the second letter is l, and after that, any characters can comes.
-- Here, we are using two wildcard characters _ (underscores) and %.
select order_id, order_date,customer_name
from orders
where customer_name like '_l%'
;

-- % means 0 or more characters.
-- _ means one character.

-- Letter starts with c but in square bracket we should have second characters either a or l and then % means after this we can have any letters.

select order_id, order_date,customer_name
from orders
where customer_name like 'c[al]%'
;

-- Letter starts with c but in square bracket we should have second characters either a or l or b and then % means after this we can have any letters.

select order_id, order_date,customer_name
from orders
where customer_name like 'c[alb]%'
;

-- Letter starts with c but in square bracket we should have second characters either a or l or b or o and then % means after this we can have any letters.
select order_id, order_date,customer_name
from orders
where customer_name like 'c[albo]%'
;


-- Letter starts with c but in square bracket The next second characters cannot be a, l, b, or o. and then % means after this we can have any letters.
select order_id, order_date,customer_name
from orders
where customer_name like 'c[^albo]%'
;

-- Inside square brackets [], the ^ means not.


-- Letter starts with c but in square bracket we should have second characters between a and h and then % means after this we can have any letters.
select order_id, order_date,customer_name
from orders
where customer_name like 'c[a-h]%'
order by customer_name
;


select order_id, order_date,customer_name
from orders
where order_id like 'CA-202[1-2]%'
order by customer_name
;



-- 1- write a sql to get all the orders where customers name has "a" as second character and "d" as fourth character. 

-- LIKE is use to search for a pattern in text.
-- _ (underscore) means one character.
-- % means any number of characters comes after that.

-- Like operator is only works for string.



select * from orders
where customer_name like '_a_d%'
;

-- 2. write a sql to get all the orders placed in the month of dec 2020.



select * from orders
where order_date  between '2020-12-01' and '2020-12-31'
;

-- '2020-12-01' means December 1, 2020.
-- '2020-12-31 means December 31, 2020.

-- 3.  write a query to get all the orders where ship_mode is neither in 'Standard Class' nor in 'First Class' and ship_date is after nov 2020.
select * from orders
where ship_mode not in ('Standard Class', 'First Class' )
and ship_date > '2020-11-30'
;

-- '2020-11-30' is November 30, 2020.
-- > means after the given date,
-- so, everything comes after November 30 (that is, December 1, 2020 , December 2, 2020  January 1, 2021, etc.)



 -- 4.  write a query to get all the orders where customer name neither start with "A" and nor ends with "n" 
 select * from orders
 where customer_name not like 'A%n'
 ;

 -- 'A%n' , A , letter starts with A.
 --  % means any number of characters comes after that.
 -- n , letter ends with n.

 -- 5. write a query to get all the orders where profit is negative.

 select * from orders
 where profit < 0
 ;

 -- profit is negative means the value of the profit column is less than 0 (loss).
 -- Profit < 0 -> company lost money on that order (a loss).

-- Profit = 0 -> no gain or loss.

-- Profit > 0 -> company made a profit.


 -- 6. write a query to get all the orders where either quantity is less than 3 or profit is 0.

 select * from orders
 where quantity < 3
 or profit = 0
 ;

 -- 7.  your manager handles the sales for South region and he wants you to create a report of all the orders in his region
 --    where some discount is provided to the customers

 select * from orders
 where region = 'South' and discount > 0
 ;



-- where some discount is given (that means discount is greater than 0),

 -- 8. write a query to find top 5 orders with highest sales in furniture category.

 select top 5 * from orders
 where category = 'Furniture'
 order by sales desc;

 -- ORDER BY is used to sort the result (rows) of a query in ascending or descending order.

 -- 9. write a query to find all the records in technology and furniture category for the orders placed in the year 2020 only.

 -- '2020-01-01' -> 'January'
 -- '2020-12-31' -> 'December'

 select * from orders 
 where category in ('Technology', 'Furniture')
 and order_date between '2020-01-01' and '2020-12-31'
 ;


 -- 10. write a query to find all the orders where order date is in year 2020 but ship date is in 2021.

 select * from orders
 where  order_date between '2020-01-01' and '2020-12-31'
 and ship_date between '2021-01-01' and '2021-12-31'
 ;


 select * from orders;

 update orders 
 set city = null
 where order_id in('CA-2020-161389', 'US-2021-156909');

 -- filter the data
  select * from orders
  where order_id in('CA-2020-161389', 'US-2021-156909');

  -- null means , here we don't have city information.
  -- null means unknown., here we don't know anything here.
  -- filtering null values
  select * from orders
  where city is null;

  select * from orders
  where city is not null;


 -- order_id,customer_name,city,sales
 --  1, 'Rani', 'Bihar', 100
  -- 2, 'Gudiya',, 200  -- for this column city is null.

 --  Aggregation
 -- Aggregation means summarizing data into one value.
 -- It helps to get totals, averages, counts, etc.
--  Done using aggregate functions like:

-- COUNT() -> number of rows

-- SUM() -> total value

-- AVG() -> average value

-- MAX() -> highest value

-- MIN() -> lowest value
-- Used with GROUP BY to show results for each group.

-- Finds average salary for each department.
 -- SELECT department, AVG(salary)
-- FROM employees
-- GROUP BY department;



select * from orders;
  -- Aggregation
  -- It will give me number of records in the table.
  select count(*)
  from orders;

  -- Using allias here.
  select count(*) as count
  from orders;

  select count(*) as count
  , sum(sales) as total_sales
   from orders;

  select count(*) as count
  , sum(sales) as total_sales
  , max(sales) as max_sales
   from orders;

  select count(*) as count
  , sum(sales) as total_sales
  , max(sales) as max_sales
  , min(Profit) as min_profit
   from orders;

   select count(*) as count
  , sum(sales) as total_sales
  , max(sales) as max_sales
  , min(Profit) as min_profit
  , avg(Profit) as avg_profit
   from orders;


   select top 1 * from orders
   order by sales desc;


-- Group by in sql.  
-- Used to group rows that have the same values in one or more columns.
-- It helps us to do calculations (like total, average, count) for each group.
-- Used with aggregate functions like SUM(), COUNT(), AVG(), MIN(), MAX().
-- Each group shows one result row.
-- Example: Group By Region gives results for each region separately.

-- Group by 
Select Region, Sum(Sales) as Total_Sales
from orders
Group by Region;



-- Group by 
 select region, count(*) as count
 , sum(sales) as total_sales
 , max(sales) as max_sales
 , min(Profit) as min_profit
 , avg(Profit) as avg_profit
 from orders
 group by region;


 select region
 from orders
 group by region;

 select distinct region
 from orders;


 select region, sum(sales) as total_sales
 from orders
 group by region;

 select region,city,sum(sales) as total_sales
 from orders
 group by region, city;


 select region,category,sum(sales) as total_sales
 from orders
 group by region,category;


 select region,sum(sales) as total_sales
 from orders
 where profit > 50
 group by region;


 select region,sum(sales) as total_sales
 from orders
 where profit > 50
 group by region
 order by total_sales desc
 ;

 select top 2 region,sum(sales) as total_sales
 from orders
 where profit > 50
 group by region
 order by total_sales desc
 ;

 select sub_category, sum(sales) as total_sales
 from orders
 group by sub_category
 order by total_sales desc
 ;


 -- Having in sql.
 -- HAVING is used to filter the results of groups created by GROUP BY.
 -- It works like WHERE, but for grouped data.
 -- Use HAVING after GROUP BY. 

 select sub_category, sum(sales) as total_sales
 from orders
 group by sub_category
 having sum(sales) > 100000
 order by total_sales desc
 ;


 select sub_category, sum(sales) as total_sales
 from orders
 where profit > 50
 group by sub_category
 having sum(sales) > 100000
 order by total_sales desc
 ;

 -- Show top 5 sub_categories with profit greater than 50
-- Calculate total sales for each sub_category
-- Include only those with total sales above 100000
-- Group the data by sub_category
-- Sort the result by total sales in descending order

 select top 5 sub_category, sum(sales) as total_sales
 from orders
 where profit > 50
 group by sub_category
 having sum(sales) > 100000
 order by total_sales desc
 ;

 -- Show top 5 records for the 'Phones' sub_category
-- Calculate total sales for Phones
-- Group the data by sub_category
-- Sort the result by total sales in descending order
 select top 5 sub_category, sum(sales) as total_sales
 from orders
 where sub_category = 'Phones'
 group by sub_category
 order by total_sales desc
 ;


 -- Show top 5 records for the 'Phones' sub_category
-- Calculate total sales for Phones
-- Group the data by sub_category
-- Sort the result by total sales in descending order
 select top 5 sub_category, sum(sales) as total_sales
 from orders
 where sub_category = 'Phones'
 group by sub_category
 having sub_category = 'Phones'
 order by total_sales desc
 ;

 -- Only max() and min() works for this.
 select max(category)
 from orders;

 select min(category)
 from orders;

  -- Show each sub_category with total sales
-- Include only sub_categories having max order after Jan 1, 2020
-- Group the data by sub_category
-- Sort the result by total sales in descending order
  select sub_category, sum(sales) as total_sales
 from orders
 group by sub_category
 having max(order_date) > '2020-01-01'
 order by total_sales desc
 ;

 -- Show each sub_category with total sales and max order date
-- Only include sub_categories where the max order date is after Jan 1, 2020
-- Group the data by sub_category
-- Sort the result by total sales in descending order
 select sub_category, sum(sales) as total_sales -- max(order_date) as max_order_date
 from orders
 group by sub_category
 having max(order_date) > '2020-01-01'
 order by total_sales desc
 ;


 -- Show each sub_category with total sales and max order date after Jan 1, 2020
-- Group data by sub_category
-- Sort the result by total sales in descending order.
 select sub_category, sum(sales) as total_sales --max(order_date) as max_order_date
 from orders
 where order_date > '2020-01-01'
 group by sub_category
order by total_sales desc
 ;


 select sub_category, min(order_date) as min_order_date , sum(sales) as total_sales -- max(order_date) as max_order_date
 from orders
 group by sub_category
 having max(order_date) > '2020-01-01'
 order by total_sales desc
;
 select * from orders;

 -- count()
 select count(*) as count
 from orders
 ;

 select count(category) as count
 from orders
 ;

 select count(distinct category) as count
 from orders
 ;

 select count(distinct category) as count
 , count(0)
 from orders
 ;

 select count(distinct category) as count
 , count(0)
 , count(city)
 , sum(sales)
 from orders
 ;

 -- region, sales
 --'east' , 100
 -- 'east' , null
 -- 'east' , 200


 -- any aggregate() just ignore null values.
 select region, avg(sales) as avg_sales -- 300/2    
 from orders
 group by region
 ;

  select region, avg(sales) as avg_sales -- 300/2    
 ,sum(sales)/count(region) -- 100
 from orders
 group by region
 ;

 -- average() -> sum(sales)/count(sales)
 -- 2, 3 -> 2+3/2




 
-- 1- write a update statement to update city as null for order ids :  CA-2020-161389 , US-2021-156909.




Update  orders set city = null 
from orders where order_id in('CA-2020-161389' , 'US-2021-156909')
;


--  2- write a query to find orders where city is null.

select * from orders
where city is null;



-- 3- write a query to get total profit, first order date and latest order date for each category.




select category, sum(profit) as total_profit
, min(order_date) as  first_order_date 
, max(order_date) as  latest_order_date 
from orders
group by category;






-- 4- write a query to find sub-categories where average profit is more than the half of the max profit in that sub-category.


select sub_category from orders
group by sub_category
having avg(profit) > max(profit)/2
;


-- 5. create the exams table.
create table exams(student_id int, subject varchar(50), marks int)
;

insert into exams (student_id, subject, marks)
values(101, 'Physics', 85),
(101, 'Chemistry', 85),
(102, 'Physics', 78),
(102, 'Chemistry', 80),
(103, 'Physics', 90),
(103, 'Chemistry', 90),
(104, 'Physics', 70),
(104, 'Chemistry', 65)
;



select * from exams;

-- 6. write a query to find students who have got same marks in Physics and Chemistry.

select student_id, marks 
from exams 
where subject in('Physics', 'Chemistry')
group by student_id, marks 
having count(marks) = 2
;


-- 7. write a query to find total number of products in each category.

    select category,count(distinct product_id) as number_of_products
	from orders
	group by category
	;



	select * from orders;



-- 8.  write a query to find top 5 sub categories in west region by total quantity sold.

select top 5 sub_category, sum(quantity) as total_quantity 
from orders
where region = 'West'
group by sub_category
order by total_quantity desc
;

-- 9.  write a query to find total sales for each region and ship mode combination for orders in year 2020.

      select region,ship_mode
	  ,sum(sales) as total_sales
	  from orders 
	  where order_date
	  between '2020-01-01' and '2020-12-31'
	  group by region,ship_mode
	  ;

-- '2020-01-01' → January 1, 2020
-- '2020-12-31' → December 31, 2020


create table returns
(
order_id varchar(20),
return_reason varchar(50)
);

INSERT INTO returns (Order_Id, Return_Reason) VALUES
('CA-2020-104689', 'Wrong Items'),
('CA-2020-105081', 'Wrong Items'),
('CA-2020-105291', 'Wrong Items'),
('CA-2020-105585', 'Wrong Items'),
('CA-2020-106950', 'Wrong Items'),
('CA-2020-109806', 'Wrong Items'),
('CA-2020-109869', 'Wrong Items'),
('CA-2020-111682', 'Wrong Items'),
('CA-2020-112123', 'Wrong Items'),
('CA-2020-112340', 'Wrong Items'),
('CA-2020-113341', 'Wrong Items'),
('CA-2020-114307', 'Wrong Items'),
('CA-2020-114727', 'Wrong Items'),
('CA-2020-115917', 'Wrong Items'),
('CA-2020-116547', 'Wrong Items'),
('CA-2020-116736', 'Wrong Items'),
('CA-2020-118311', 'Wrong Items'),
('CA-2020-118500', 'Wrong Items'),
('CA-2020-118899', 'Wrong Items'),
('CA-2020-120873', 'Wrong Items'),
('CA-2020-123526', 'Wrong Items'),
('CA-2020-124527', 'Wrong Items'),
('CA-2020-126529', 'Wrong Items'),
('CA-2020-126732', 'Wrong Items'),
('CA-2020-128671', 'Wrong Items'),
('CA-2020-130477', 'Wrong Items'),
('CA-2020-130638', 'Wrong Items'),
('CA-2020-130680', 'Wrong Items'),
('US-2020-115952', 'Wrong Items'),
('US-2020-119046', 'Wrong Items'),
('US-2020-127425', 'Wrong Items'),
('US-2020-131149', 'Wrong Items'),
('US-2020-135720', 'Wrong Items'),
('US-2020-140172', 'Wrong Items'),
('US-2020-144057', 'Wrong Items'),
('US-2020-148957', 'Wrong Items'),
('US-2020-151827', 'Wrong Items'),
('US-2020-152051', 'Wrong Items'),
('US-2020-156986', 'Wrong Items'),
('US-2020-157490', 'Wrong Items'),
('US-2021-103247', 'Wrong Items'),
('US-2021-103828', 'Wrong Items'),
('US-2021-105046', 'Wrong Items'),
('US-2021-107888', 'Wrong Items'),
('US-2021-109253', 'Wrong Items'),
('US-2021-118087', 'Wrong Items'),
('US-2021-123834', 'Others'),
('US-2021-136679', 'Others'),
('US-2021-147886', 'Others'),
('US-2021-147998', 'Wrong Items'),
('US-2021-151127', 'Wrong Items'),
('US-2021-155999', 'Wrong Items');



select * from orders;



-- Joins in SQL
-- A JOIN is used to combine data from two or more tables based on a common column (key) like customer_id.

-- JOIN works because it matches rows from two or more tables using a common column (key). 
-- Only related rows are combined, so we can see connected data in a single result.

-- Example : -

-- Customers Table 

--customer_id  name
-- 1            Rani
-- 2            Teeka



--Orders  Table
-- order_id	 customer_id	 product
-- 101          1	         Laptop
-- 102         	2	         Phone

-- Using Join,
-- I use customer_id because it is common in both tables.

-- customer_id  name  order_id  product 
--   1          Rani   101      Laptop 
--   2          Gudiya  102      Phone 

-- JOIN combines rows from two tables where the key (customer_id) matches.

-- Only related rows are combined, so we can see connected data in a single result.






-- Types of Joins 
-- 1. INNER JOIN
-- INNER JOIN shows only rows that have matching values in both tables.
-- INNER JOIN works because it looks for rows that have the same value in the common column of both tables.
-- If a row does not have a match, it is ignored.
-- It helps to show only the common data between the tables.


-- Example

-- Customers Table 

--customer_id  name
-- 1            Rani
-- 2            Teeka


--Orders  Table
-- order_id	 customer_id	 product
-- 101          1	         Laptop
-- 102         	2	         Phone


-- INNER JOIN (Only matching rows)

-- Shows only rows where customer_id is present in both tables.

 -- customer_id  name   order_id  product 
 
--   1           Rani   101         Laptop  
 --  2           Teeka  102         Phone   




-- 2. LEFT JOIN or (LEFT OUTER JOIN)

--  LEFT JOIN Shows all rows from the left table and matches rows from the right table.
-- LEFT JOIN works because it keeps every row from the left table and tries to find matching rows in the right table.
-- If there is no match, it shows NULL for right table columns.

-- Example

-- Customers left table 

--customer_id  name
-- 1            Rani
-- 2            Teeka


--Orders  right table
-- order_id	 customer_id	 product
-- 101          1	         Laptop
-- 102         	2	         Phone


-- Shows all rows from Customers table (left).
-- If no matching order → NULL.

-- In our example, both customers have orders, so no NULL rows.

-- customer_id  name   order_id  product 
-- 1            Rani   101       Laptop  
-- 2            Teeka  102       Phone   


-- 3. RIGHT JOIN or (RIGHT OUTER JOIN)

-- RIGHT JOIN Shows all rows from the right table and matches rows from the left table.

-- RIGHT JOIN works because it keeps every row from the right table and looks for matching rows in the left table. 

--  If there is no match, it shows NULL for left table columns.

-- Example

-- Customers left table 

--customer_id  name
-- 1            Rani
-- 2            Teeka


--Orders  right table
-- order_id	 customer_id	 product
-- 101          1	         Laptop
-- 102         	2	         Phone


-- 4. FULL JOIN or (Full Outer Join) both are same

-- FULL JOIN Shows all rows from both tables.
-- even if there is no match between them.
-- FULL JOIN works because it keeps every row from both tables and tries to match them using the common column. 
-- Helps to see all data, even when some records don't match.
-- FULL JOIN Works to give a complete view of all data from both tables.



-- 5. CROSS JOIN

-- CROSS JOIN Combines every row from the first table with every row from the second table.
-- No need for a matching column.
-- Result is called a Cartesian product.
-- A Cartesian product happens when we combine every row of one table with every row of another table.
-- Total rows = rows in Table1 × rows in Table2.
-- Useful to create all possible combinations of two tables.

-- CROSS JOIN works by taking every row from the first table and combining it with every row from the second table, without needing any matching column. 
-- This produces all possible combinations, called a Cartesian product.



-- Easy Table to Remember
-- Join Type	What It Shows
-- INNER JOIN	Only matching rows
-- LEFT JOIN	All from left + matches from right
-- RIGHT JOIN	All from right + matches from left
-- FULL JOIN	All from both tables
-- CROSS JOIN	All combinations


-- Inner Join
-- Select order ID, order_date and return reason from both tables
Select o.order_id, o.order_date,r.return_reason
-- From the 'orders' table (short name o)
from orders o
-- Join it with the 'returns' table (short name r) , it is like allias. 
inner join returns r 
-- Match rows where order_id is the same in both tables
on o.order_id = r.order_id;

-- Get unique order ID's from orders.
select distinct o.order_id
from orders o   -- o is alias for orders table.
inner join dbo.returns r -- connect orders to returns table
on o.order_id = r.order_id;  -- match orders with returns using order_id.

-- Show all orders with their return details.
select * from 
orders o
inner join returns r 
on o.order_id = r.order_id
;


-- o.* selects all columns from the orders table.
select o.* from 
orders o
inner join returns r
on o.order_id = r.order_id
;

-- Show all return orders
-- r.* selects all columns from the returns table.
select r.* from 
orders o
inner join returns r 
on o.order_id = r.order_id
;


-- left join
-- Select order_id, product_id and return reason from orders and returns tables.
select o.order_id,o.product_id,r.return_reason
,r.order_id as return_order_id
-- Select data from the orders table.
from orders o
-- Add return info for each order, if it exists.
left join returns r 
on o.order_id = r.order_id;



select o.order_id,o.product_id,r.return_reason
,r.order_id as return_order_id
from orders o
left join returns r 
on o.order_id = r.order_id
where r.return_reason is null;

-- Shows total sales for each return reason.
-- Joins orders with returns table using order_id
select r.return_reason ,sum(sales) as total_sales
from orders o
left join returns r 
on o.order_id = r.order_id
group by r.return_reason; 



select r.return_reason ,sum(sales) as total_sales
from orders o
inner join returns r 
on o.order_id = r.order_id
group by r.return_reason; 


create table employee(
    emp_id int,
    emp_name varchar(20),
    dept_id int,
    salary int,
    manager_id int,
    emp_age int
);


insert into employee values(1,'Ankit',100,10000,4,39);
insert into employee values(2,'Mohit',100,15000,5,48);
insert into employee values(3,'Vikas',100,10000,4,37);
insert into employee values(4,'Rohit',100,5000,2,16);
insert into employee values(5,'Mudit',200,12000,6,55);
insert into employee values(6,'Agam',200,12000,2,14);
insert into employee values(7,'Sanjay',200,9000,2,13);
insert into employee values(8,'Ashish',200,5000,2,12);
insert into employee values(9,'Mukesh',300,6000,6,51);
insert into employee values(10,'Rakesh',500,7000,6,50);
insert into employee values(11,'Rakesh',300,8000,6,52);

select * from employee;


create table dept(
    dep_id int,
    dep_name varchar(20)
);


insert into dept values(100,'Analytics');
insert into dept values(200,'IT');
insert into dept values(300,'HR');
insert into dept values(400,'Text Analytics');


select * from dept;

-- This query shows all rows from both tables (employee and dept)
select * from
employee,dept
;

-- Show all rows from employee and dept tables, sorted by employee ID
select * from
employee,dept
order by employee.emp_id
;

-- cross join -> shows every row of employee with every row of dept.
-- Inner join joins tables using a matching condition.
-- on 1=1 means all rows match.
-- Then sorts the result by employee_id
select * from
employee
inner join dept on 1=1
order by employee.emp_id
;

-- Inner join connects rows from both tables when the Id is match.
-- e and d are short names (aliases) for the tables
select * from
employee e
inner join dept d
on e.dept_id = d.dep_id
;

-- Show employee id, emp_name, dept_id, and department name.
-- Inner join connects employee and dept tables where dept_id matches dep_id.
-- e and d are short names (aliases) for the tables.
select e.emp_id,e.emp_name,e.dept_id,d.dep_name
from employee e
inner join dept d
on e.dept_id = d.dep_id
;



-- Show employee id, name, dept id, and department name
-- left join shows all departments, even if they have no employees
-- d and e are short names (aliases) for the tables
select e.emp_id,e.emp_name,e.dept_id,d.dep_id,d.dep_name
from dept d
left join employee e
on e.dept_id = d.dep_id
;

-- Show employee id, name, dept id, and department name
--right join Shows all departments, even if they have no employees
-- e and d are short names (aliases) for the tables
select e.emp_id,e.emp_name,e.dept_id,d.dep_name
from employee e
right join dept d
on e.dept_id = d.dep_id
;

-- full outer join show all employees and all departments, even if they don't match.
select e.emp_id,e.emp_name,e.dept_id,d.dep_id,d.dep_name
from dept d
full outer join employee e
on e.dept_id = d.dep_id
;

select * from employee;
select * from dept;


select o.order_id,o.product_id,r.return_reason
from orders o
inner join returns r
on o.order_id = r.order_id
;

create table people
(
manager varchar(20),
region varchar(10)
);

insert into people
values('Rani', 'West')
, ('Gudiya', 'East')
, ('Teeka', 'Central')
,('Salman', 'South')
;

select * from people;

-- Select order_id, product_id , return reason and manager
select o.order_id,o.product_id,r.return_reason,p.manager
from orders o
-- Join the returns table
inner join returns r
-- Match rows where order_id is the same in both tables
on o.order_id = r.order_id
-- Join the people table 
inner join people p
-- Match rows where region is the same in both tables
on p.region = o.region
;

-- Interview questions.
-- number of records with different kinds of joins when there are duplicate key values.

create table t1(id_1 int);
create table t2(id_2 int);

-- Insert duplicate values in t1
insert into t1 values(1), (1), (2);

-- Insert duplicate values in t2
insert into t2 values(1), (1), (3);

select * from t1;
select * from t2;

-- inner join
select * from t1 
inner join t2 
on t1.id_1= t2.id_2;

-- inner join shows only matching rows from both tables.
-- Duplicates create multiple rows for matching values (all combinations are included).

create table t3(id_3 int);
create table t4(id_4 int);

-- Insert duplicate values in t3 (left table)
insert into t3 values (1), (1), (2);

-- Insert duplicate values in t4 (right table)
insert into t4  values (1), (1), (3);


-- left join
select * from t3
left join t4
on t3.id_3 = t4.id_4;

-- left join show all rows from the left table t3.
-- It tries to find matching rows in the right table t4.
-- If there is no match, it shows null for right table columns.
-- t3.id_3 = 1 matches t4.id_4 = 1
-- so, both values are showing here.
-- duplicates create multiple rows for matching values.
-- t3.id_3 = 2 has no matching value in t4.id_4
-- so in that row, t4.id_4 , it shows null for right table columns.



create table t5(id_5 int);
create table t6(id_6 int);

-- Insert duplicate values in t5 (left table)
insert into t5 values (1), (2);

-- Insert duplicate values in t6 (right table)
insert into t6 values (1), (1), (3);



-- right join
select * from t5
right join t6
on t5.id_5 = t6.id_6
;

-- right join show all rows from the right table t6.
-- It tries to find matching rows in the left table t5.
-- If there is no match, it shows null for left table columns.
-- t6.id_6 = 1 matches t5.id_5 = 1
-- so, both values are showing here.
-- duplicates create multiple rows for matching values
-- t6.id_6 = 3 has no matching value in t5.id_5
-- so in that row, t5.id_5 shows null for the left table columns.


create table t7(id_7 int);
create table t8(id_8 int);

-- Insert duplicate values in t7 (left table)
insert into t7 values (1), (1), (3);

-- Insert duplicate values in t8 (right table)
insert into t8 values (1), (1), (2);


-- full join or full outer join
select * from t7
full join t8
on t7.id_7 = t8.id_8
;


-- full join shows all rows from both tables.
-- even if there is no match between them, , it shows NULL for missing columns.
-- t7.id_7 = 1 matches t8.id_8 = 1, so here it is showing in the table.
-- Duplicates create multiple rows for matching values.
-- t7.id_7 = 3 has no match. so, t8.id_8 shows NULL.
-- t8.id_8 = 2 has no match. so, t7.id_7 shows NULL.
-- Full Join = Left Join + Right Join




create table t9(id_9 int);
create table t10(id_10 int);

-- Insert duplicate values in t9 (first table)
insert into  t9 values (1), (1), (3);

-- Insert duplicate values in t10 (second table)
insert into  t10 values (1), (2), (2);


-- cross join
select * from t9
cross join t10;

-- cross join combines every row from the first table with every row from the second table.
-- No matching column is needed.
-- The result is called a Cartesian product.
-- Duplicates create multiple combinations.
-- Total rows = -- Total rows = 3 × 3 = 9
-- Useful to generate all possible combinations of two tables.
-- (1, 1)
-- (1, 2)
-- (1, 2)
-- (1, 1)
-- (1, 2)
-- (1, 2)
-- (3, 1)
-- (3, 2)
-- (3, 2)

drop table orders;
drop table returns;




-- 1. write a query to get region wise count of return orders

select o.region, count(*) count_of_return_orders
from orders o
inner join returns r
on o.order_id = r.order_id  
group by region;





select * from orders;
select * from returns;

-- 2- write a query to get category wise sales of orders that were not returned.
select o.category , sum(sales) as total_sales
from orders o
left join returns r
on o.order_id = r.order_id
where r.order_id is null
group by o.category;




-- 3- write a query to print dep name and average salary of employees in that dep 
select * from employee;
select * from dept;

select d.dep_id , avg(salary) as average_salary
from employee e
right join dept d
on e.dept_id = d.dep_id
group by dep_id;




-- 4- write a query to print dep names where none of the emplyees have same salary.
select d.dep_id
from employee e
full join dept d 
on e.dept_id = d.dep_id
group by d.dep_id
having count(salary) = count(distinct salary)
;



-- 5- write a query to print sub categories where we have all 3 kinds of returns (others,bad quality,wrong items)
select o.sub_category 
from orders o
left join returns r
on o.order_id = r.order_id
where r.return_reason in ('others', 'bad quality', 'wrong items')
group by  o.sub_category 
having count( distinct r.return_reason) = 3
;




-- 6- write a query to find cities where not even a single order was returned.
select o.city
from orders o
left join returns r
on o.order_id = r.order_id 
where r.order_id is null
group by o.city
;




-- 7- write a query to find top 3 subcategories by sales of returned orders in east region
select top 3
p.sub_category,
sum(sales) as total_sales
from orders o
inner join products p
on o.product_id = p.product_id
where o.region = 'East'
group by p.sub_category
order by total_sales desc;


select * from orders;
select * from products;

-- 8- write a query to print dep name for which there is no employee
select d.dep_name
from dept d
left join employee e
on d.dep_id = e.dept_id
where e.dept_id is null;


-- 9- write a query to print employees name for dep id is not avaiable in dept table
select e.emp_name
from employee e
left join dept d
on e.dept_id = d.dep_id
where d.dep_id is null;








-- string aggregrate function()
-- STRING_AGG() is used to join multiple row values into one single string, with a separator like a comma, space, dash, etc.

-- We can think of it like this:

-- We have many values in different rows -> STRING_AGG() combines them -> gives one row with all values joined together.

-- Example : -
-- We have a table.
--id	name
--1	    Priya
--2	    Rahul
--3	    Sneha


-- select STRING_AGG(name, ', ') as names
-- from students;

-- Output:
-- Priya, Rahul, Sneha


select dept_id,STRING_AGG(emp_name,',') as list_of_employees
from employee
group by dept_id
;

-- | -> Pipe Operator

select dept_id,STRING_AGG(emp_name,'|') as list_of_employees
from employee
group by dept_id
;



select dept_id,STRING_AGG(emp_name,';') as list_of_employees
from employee
group by dept_id
;



-- string aggregate function using sorting in SQL.
-- We can sort the values before combining using the WITHIN GROUP (ORDER BY column name).


select dept_id,STRING_AGG(emp_name,';')  within group(order by salary) as list_of_employees   -- by default it is sorted by ascending order.
from employee
group by dept_id
;



select dept_id,STRING_AGG(emp_name,';')  within group(order by salary desc) as list_of_employees   -- it is sorted by descending order.
from employee
group by dept_id
;


-- Date Functions in SQL 
-- Date functions make it easier to process and get useful information from our data without writing complex code.
-- Date Functions can combine multiple functions in one query.
-- It is useful for formatting, calculations, and aggregations.
-- It is work on columns or expressions in queries.




select * from orders;

-- DATEPART()
-- DATEPART() is a function in SQL that extracts a part of a date.
-- Like Year, Month, Day, Week.
-- Helps in filtering and grouping based on date parts.
-- Works on date, datetime, timestamp values.

-- Select order id, order date, and the year part of the order date.
select order_id, order_date,
datepart(year, order_date) as year_of_order_date   
from orders;
       

-- Select order_id and order_date where the year of order_date is 2020.
select order_id, order_date,
DATEPART(year, order_date) as year_of_order_date   
from orders
where DATEPART(year, order_date) = 2020
;
 
-- Select order id, order date, the year part of the order date and the month part of the order date.
select order_id, order_date,
DATEPART(year, order_date) as year_of_order_date
,DATEPART(month, order_date) as month_of_order_date
from orders;
       


-- Select order id, order date, the year part of the order date, the month part of the order date and week part of the order date.
select order_id, order_date,
DATEPART(year, order_date) as year_of_order_date
,DATEPART(month, order_date) as month_of_order_date
,DATEPART(week, order_date) as week_of_order_date
from orders;


-- For year , we can use 
-- Year, YYY, YY.
-- For quarter , we can use
-- quater, qq, q. 

-- GETDATE() in sql.
-- Returns the current date and time.
-- Shows the exact moment when the query runs.
-- Used for timestamps, logging, or inserting today's date.

-- Why GETDATE() works?
-- SQL Server has it's own system clock.
-- GETDATE() simply reads the current date and time from that clock.
-- It works because SQL Server continuously tracks time internally.
-- No input needed —> the server already knows the current time.
-- That's why GETDATE() always returns the current moment when the query runs.

select order_id, order_date,
DATEPART(year, getdate()) as year_of_order_date
,DATEPART(month, order_date) as month_of_order_date
,DATEPART(week, order_date) as week_of_order_date
from orders;


-- DATENAME() in sql.
-- DATENAME() gives the name of a date part (not number).
-- Used for month names (example :- "November") and day names (example :- "Tuesday").
-- Returns the result as text/string.
-- Helpful for reports, labels, and readable date formats.
-- We must specify which part (month, weekday, year, etc.).

select order_id, order_date,
DATEPART(year, order_date) as year_of_order_date
,DATEPART(month, order_date) as month_of_order_date
,DATEPART(week, order_date) as week_of_order_date
,DATENAME(month, order_date) as month_name
,DATENAME(year, order_date) as year_name
,DATENAME(weekday, order_date) as week_name
from orders;



select order_id, order_date
DATEADD(day, 5, order_date) as order_date_5
from orders;


-- Add 5 more days to the order date
select
    order_id, 
    order_date,
    DATEADD(day, 5, order_date) as order_date_5
from orders;


-- Add 5 more weeks to the order date
select
    order_id, 
    order_date,
    DATEADD(week, 5, order_date) as order_date_week_5
from orders;



-- Subtract 5 weeks from the order date
select
    order_id, 
    order_date,
    DATEADD(week, -5, order_date) as order_date_week_5_minus
from orders;



-- DATEADD() in sql.
-- DATEADD() is used to add or subtract time from a date.

-- We can add or subtract:
-- days
-- months
-- years
-- hours
-- minutes
-- seconds

-- SQL returns the new updated date.
-- Useful for expiry dates, due dates, past/future calculations.
-- Works with positive numbers (add) and negative numbers (subtract).
-- It works because SQL Server knows how to calculate dates correctly.


-- DATEDIFF() in sql

-- DATEDIFF() tells us	 the difference between two dates usually in days, months, or years.
-- DATEDIFF(interval, start_date, end_date)
-- interval -> what difference you want (days, months, years)
-- start_date -> beginning date
-- end_date -> ending date

-- What DATEDIFF() is useful for

-- Age -> find how many years between birthdate and today.

-- Tenure -> how long someone has worked in a company.

-- Duration -> how many days/months between start and end dates.

-- Time gaps -> difference between two events (e.g., order date vs. delivery date).


-- Show order ID and number of days between order date and ship date.
Select order_id, DATEDIFF(day, order_date, ship_date) as date_diff_days
from orders;


-- Show order ID and number of weeks between order date and ship date
Select order_id, DATEDIFF(week, order_date, ship_date) as date_diff_days
from orders;



-- if profit < 100 then 'low profit' elseif profit > 100 then profit else end.
-- case when condition it is like if else condition in sql.
-- WHEN → condition to check
-- THEN → result if condition is true
select order_id , profit,
case 
when profit < 100 then 'low Profit'
when profit < 250 then 'Medium Profit'
when profit < 400 then 'High Profit'
else 'Very High Profit'
end as profit_category
from orders;



select order_id , profit,
case 
when profit < 100 then 'low Profit'
when profit < 250 then 'Medium Profit'
when profit < 400 then 'High Profit'
else 'Very High Profit'
end as profit_category
,case 
when profit >= 100 and profit < 250 then 'Medium Profit'
when profit < 100 then 'Low Profit'
when profit >= 250 and profit < 400 then 'High Profit'
else 'Very High Profit'
end as profit_category
from orders;



-- WHEN -> the condition you check




-- Types of Date Functions:

-- Types of Date Functions	
-- 1. String	Work with text	UPPER(), LOWER(), CONCAT(), SUBSTRING(), TRIM()
-- 2. Numeric	Work with numbers	ROUND(), CEILING(), FLOOR(), ABS()
-- 3. Date/Time	Work with dates & time	GETDATE(), DATEADD(), DATEDIFF(), YEAR(), MONTH()
-- 4. Conversion	Change data type	CAST(), CONVERT()

alter table  employee add dob date;


update employee set dob = dateadd(year,-1*emp_age,getdate());


-- 1.write a query to print emp name , their manager name and diffrence in their age (in days) 
-- for employees whose year of birth is before their managers year of birth

select e.emp_name as Employee,
m.emp_name as Manager,
datediff(day,e.dob, m.dob) as diffrence_in_their_age_in_days
from employee e
inner join employee m
on e.manager_id = m.emp_id
where DATEPART(year,e.dob)< DATEPART(year,m.dob)
;

 -- 2. write a query to find subcategories who never had any return orders in the month of november (irrespective of years)

 select sub_category 
 from orders o
 left join returns r
 on o.order_id = r.order_id
 where month(order_date) = 11      -- November -> 11
 group by sub_category 
 having count(r.order_id) = 0;  -- there were no returns for that subcategory in November.




 -- orders table can have multiple rows for a particular order_id when customers buys more than 1 product in an order.
-- 3. write a query to find order ids where there is only 1 product bought by the customer.
select order_id 
from orders 
group by order_id 
having count(*) = 1
;

-- 4. write a query to print manager names along with the comma separated list(order by emp salary) of all employees directly reporting to him.
select m.emp_name as Manager,
STRING_AGG(e.emp_name, ',' ) within group (order by e.salary) as Employees
from employee e 
left join employee m
on e.manager_id = m.emp_id
group by m.emp_name
;



-- 5- write a query to get number of business days between order_date and ship_date (exclude weekends). 
-- Assume that all order date and ship date are on weekdays only
select order_id,order_date,ship_date ,
-- Total days between order_date and ship_date
datediff(day,order_date,ship_date)
-- Each full week has 2 weekend days (Saturday and Sunday)
-- So we subtract 2 days for every full week between the dates
-- 2 × 1 = 2 weekend days
-2*datediff(week,order_date,ship_date) as no_of_business_days
from orders
;



-- 6- write a query to print 3 columns : category, total_sales and (total sales of returned orders)
select o.category,sum(o.sales) as total_sales
,sum(case when r.order_id is not null then sales end) as return_orders_sales
from orders o
left join returns r 
on o.order_id=r.order_id
group by category
;

-- case when condition it is like if else condition in sql.
-- WHEN → condition to check
-- THEN → result if condition is true


-- 7- write a query to print below 3 columns
-- category, total_sales_2019(sales in year 2019), total_sales_2020(sales in year 2020)

select category
,sum(case when datepart(year,order_date)=2019 then sales end) as total_sales_2019
,sum(case when datepart(year,order_date)=2020 then sales end) as total_sales_2020
from orders 
where DATEPART(year, order_date) in (2019,2020)
group by category
;




-- 8- write a query print top 5 cities in west region by average no of days between order date and ship date.
select top 5 city, avg(datediff(day,order_date,ship_date)) as average_no_of_days
from orders
where region='West'
group by city
order by average_no_of_days desc
;



-- 9- write a query to print emp name, manager name and senior manager name (senior manager is manager's manager)

select e1.emp_name
,e2.emp_name as manager_name
,e3.emp_name as senior_manager_name
from employee e1
inner join employee e2 
on e1.manager_id=e2.emp_id
inner join employee e3
on e2.manager_id=e3.emp_id
;



-- String functions
--  LEN() in sql

-- len() is use to count number of characters in a string.

-- Helps in validation (mobile number length, ID length, etc.).

-- Example: LEN('Priya') -> 5.


select order_id,customer_name
,len(customer_name) as len_name
from orders
;


 -- left() is use to extract characters from the left side of a string.

-- LEFT() helps us to get the starting part of a text -> like the first letter, first two letters, or first few characters.

-- Example: LEFT('Priya', 3) -> 'Pri'.

select order_id,customer_name
,left(customer_name,4) as name_4
from orders
;

-- RIGHT() in sql.
-- It takes characters from the right side of a text.
-- Useful for getting last digits, file extensions, or ending part of any string.
-- Example: RIGHT('Priya', 2) → 'ya'.

select order_id,customer_name
,right(customer_name,5) as name_5
from orders
;


-- SUBSTRING() in SQL

-- SUBSTRING() extracts a part of the text from any position (start, middle, or end).

-- We choose where to start and how many characters we want.

-- Example: SUBSTRING('Priya', 2, 3) → 'riy'.


-- SUBSTRING(text, start_position, length)

-- start_position = the position where we start cutting (counting begins from 1).

-- length = how many characters we want.

-- Example:
-- SUBSTRING('Priya', 2, 3) → riy
-- (Start at 2 -> take 3 letters)



select order_id,customer_name
,substring(customer_name,4,5) as substring_4_5
from orders
;

-- substring(customer_name, 4, 5)
-- Start at 4th character
-- Take 5 characters
-- The output shows that small text piece for each name.

select order_id,customer_name
,substring(order_id,4,5) as order_year
from orders
;
-- substring(order_id, 4, 5)
-- Start reading from 4th character
-- Take 5 characters

select order_id,customer_name
,substring(order_id,4,4) as order_year
from orders
;

-- substring(order_id, 4, 4)
-- Start reading from the 4th character in order_id
-- Take 4 characters


select order_id,customer_name
,substring(order_id,4,5) as order_year
from orders
;
-- substring(order_id, 4, 5)
-- Start from 4th character of the order_id
-- Take 5 characters



-- CHARINDEX()
-- charindex() searches for a character inside a string.
-- It returns a number showing where the match starts.
-- If not found, it returns 0.

select order_id,customer_name
,charindex(' ',customer_name) as space_position
from orders
;

--Ann Blume
--1234
--   space
-- CHARINDEX finds the position of the first space in the name.

select order_id,customer_name
,charindex('n',customer_name) as n_position
from orders
;



select order_id,customer_name
,charindex('c',customer_name) as c_position
from orders
;


select order_id,customer_name
,charindex('n',customer_name,1) as n_position
from orders
;

-- charindex() -> looks for a letter.
-- 'n' -> the letter we are searching.
-- customer_name -> where we are searching.
-- 1 -> Start searching from the first letter of the name.

select order_id,customer_name
,charindex('n',customer_name,2) as n_position
from orders
;

-- charindex() -> looks for a letter.
-- 'n' -> the letter we are searching.
-- customer_name -> where we are searching.
-- 2 -> Start searching from the second letter of the name.


select order_id,customer_name
,charindex('n',customer_name,3) as n_position
from orders
;



-- CONCAT()
-- Joins two or more strings
-- Used to combine text values

-- Example use: Full name creation

-- SELECT CONCAT('Hello', ' ', 'World');
-- Output: Hello World

select order_id,customer_name
,concat(order_id,' ',customer_name) 
from orders
;

select order_id,customer_name
,concat(order_id,'-',customer_name) 
from orders
;

select order_id,customer_name
,(order_id+customer_name) 
from orders
;

select order_id,customer_name
,concat(order_id,'-'customer_name) 
order_id,'-'+customer_name
from orders
;

select order_id,customer_name
,left(customer_name,charindex(' ',customer_name)) as first_name
from orders
;


-- REPLACE()
-- Replaces a word or text with another
-- Works on complete strings
-- Used to correct or update text

-- Example : -
-- REPLACE() – Change word
-- SELECT REPLACE('I like tea', 'tea', 'coffee');
-- Output: I like coffee

select order_id,customer_name
,replace(order_id,'CA','PB') as replace_ca
from orders
;

select order_id,customer_name
,replace(customer_name,'A','B') as replace_AB
from orders
;

select order_id,customer_name
,replace(customer_name,' ','') as replace_space
from orders
;

 -- TRANSLATE()
-- Replaces characters one-by-one.
-- Changes multiple characters at once.
-- Used to change characters to hide data.

-- Example : -
-- TRANSLATE() – Change letters
-- SELECT TRANSLATE('123', '123', 'ABC');
-- Output: ABC
select order_id,customer_name
,translate(customer_name,'AG','TP') as replace_AG
from orders
;


-- TRIM()
-- Removes extra spaces from text.
-- Removes extra spaces at the start and end of text.
-- Helps in data cleaning.

-- Example : -
-- TRIM() – Remove spaces
-- SELECT TRIM('   SQL   ');
-- Output: SQL
select order_id,customer_name
,trim(' priya ')
from orders
;
select order_id,customer_name
,translate(customer_name,'AGC','TPO') as replace_AG
from orders
;

-- null handling function
-- ISNULL() in SQL
-- Replaces NULL with a given value.
-- Used to avoid empty (NULL) results
-- Helps in calculations and clean output.

select order_id,isnull(city,'unknown') as new_city
from orders
;

select order_id,city,isnull(city,'unknown') as new_city
from orders
where city is null
;

select order_id,city,isnull(city,'unknown') as new_city
from orders
order by city	
;

SELECT *
FROM orders
WHERE city IS NULL;

SELECT *
FROM orders
WHERE city = '';

UPDATE orders
SET city = NULL
WHERE city = '';


-- coalesce() in sql
-- coalesce() is used to replace NULL values.
-- It returns the first value that is NOT NULL from a list.
-- Can check multiple values.
-- Helps us to show a default value instead of NULL.
-- Commonly used in SELECT queries
-- Simple way to remember.
-- Pick the first available value.


-- Select order_id and city from orders table
-- If city is NULL, replace it with 'unknown'
-- isnull() and coalesce() both do the same thing here
select order_id,city,isnull(city,'unknown') as new_city   -- Replace NULL city with 'unknown' using isnull()
,coalesce(city,'unknown') as new_city                     -- Replace NULL city with 'unknown' using coalesce()
from orders
order by city
;


-- Select order id and city from orders table
select order_id,city,isnull(city,'unknown') as new_city   -- If city is NULL, replace it with 'unknown'
,coalesce(city,state,region,'unknown') as new_city        
-- Take the first value that is NOT NULL from city, state, or region
-- If all are NULL, then use 'unknown'             
from orders
-- Sort the result by city name
order by city
;


-- Select order id and city from orders table
select order_id,city,isnull(city,'unknown') as new_city   -- If city is NULL, replace it with 'unknown'
,state,coalesce(city,state,region,'unknown') as neww_city        
-- Takes the first value that is NOT NULL in this order:
-- city -> state -> region -> 'unknown'
-- If all are NULL, then use 'unknown'             
from orders
-- Sort the result by city name
order by city
;


-- Select order id and city from orders table
select order_id,city,isnull(city,'unknown') as new_city   -- If city is NULL, replace it with 'unknown'
,isnull(sales,1) as new_city                              -- If sales is NULL, replace it with 1
,state,coalesce(city,state,region,'unknown') as neww_city        
 -- Takes the first value that is NOT NULL:
-- city -> state -> region -> 'unknown'
-- If all are NULL, then use 'unknown'             
from orders
-- Sort the result by city name
order by city
;



-- CAST() in SQL
-- CAST() is used to change the data type of a value or column.
-- Think of it as converting data from one form to another.
-- Simple idea
-- Number -> Text
-- Text -> Number
-- Date -> Text
-- Syntax: CAST(value AS datatype)
-- Helps to avoid errors.


-- Why CAST() is useful?
-- Fix type mismatch errors -> Converts data so SQL can process it.
-- Make data comparable -> Allows comparing text with numbers or dates.
-- Format data for reports -> Displays data in readable format.
 
-- Selects the first 5 orders
-- Show sales and sales as integer
select top 5 order_id,sales,cast(sales as int) as sales_int from orders;

-- ROUND() in SQL
-- ROUND() -> rounds a number to fewer decimals.
-- Syntax: ROUND(number, decimals)
-- Example:
-- ROUND(12.345, 2) → 12.35
-- Basic idea
-- Make numbers simpler or cleaner.
-- Can round up or down based on decimal value.

-- Why use it:
-- Make numbers simple.
-- Show fewer decimals.
-- Easy for reports and calculations.

-- Select top 5 orders
-- Show original sales, sales as integer, and sales rounded to 1 decimal
select top 5 order_id,sales,cast(sales as int) as sales_int  -- Convert sales to integer
,round(sales,1) as sales_int                                  -- Round sales to 1 decimal
from orders;

-- Set Functions in SQL
-- Set functions combine many rows into one result.
-- Used to summarize data in reports and analysis.
-- Used with GROUP BY to calculate results for each group. 

-- Common Set Functions:
-- COUNT() -> counts rows
-- SUM() -> adds values
-- AVG() -> finds average
-- MIN() -> smallest value
-- MAX() -> largest value


-- UNION in SQL
-- UNION combines results of multiple SELECT queries into one list.
-- UNION removes duplicate rows.

-- Rules:
-- Same number of columns.
-- Same data type.
-- Same column order.

-- Why we use UNION?
-- To merge data from different tables.
-- To get a unique list (no duplicates).
-- Use UNION when we do not want repeated rows.

-- Example:
-- List of unique cities from two tables.

create table orders_west
(
order_id int,
region varchar(10),
sales int
);


create table orders_east
(
order_id int,
region varchar(10),
sales int
);

insert into orders_west values(1,'west',100),(2,'west',200)
insert into orders_east values(3,'east',100),(4,'east',300);
insert into orders_west values(3,'east',100);
insert into orders_west values(1,'west',100);

select * from orders_west;
select * from orders_east;

-- Join data from orders_west and orders_east.
-- Shows all rows, including duplicate records.
select * from orders_west
union all
select * from orders_east;

-- UNION combines rows from both tables and removes duplicate rows.
select * from orders_west
union
select * from orders_east;




-- UNION ALL in SQL
-- UNION ALL joins all query results and keeps duplicate rows.
-- Faster than UNION.
-- Rules:
-- Same number of columns.
-- Same data type.
-- Same column order.

-- Why we use UNION ALL? 

-- To merge data faster.

-- To keep all rows, even duplicates.

-- Use it when duplicate values are important.

-- Example:

-- Counting total orders from different years.

-- Combine all orders from West and East, keeping duplicates.
select distinct * from orders_west
union all
select distinct * from orders_east;


-- INTERSECT in SQL 

-- INTERSECT is used to find common rows between two SELECT queries.
-- Removes duplicate rows.
-- Used to find matching data.
select * from orders_east
intersect
select * from orders_west;

select order_id from orders_east
intersect
select order_id from orders_west;

select order_id,sales as sale from orders_east
intersect
select order_id,sales from orders_west;

select sales,order_id as sale from orders_east
union all
select order_id,sales from orders_west;

-- EXCEPT in SQL
--Except shows data present in the first query but not in the second.
-- Returns rows from first query only.
-- Removes rows that appear in second query.
-- Removes duplicate rows
-- Order matters (first to second)


-- Rules:
-- Same number of columns.
-- Same data type
-- Same column order


select * from orders_east
except
select * from orders_west;


select * from orders_west
except
select * from orders_east;


(select * from orders_east
except
select * from orders_west)
union all
(select * from orders_west
except
select * from orders_east);

select * from orders_east
union all
select * from orders_east;

select * ,null from orders_east
intersect
select * ,null from orders_east;











-- Data Definition Language (DDL) -> Define the database structure
-- create, alter,drop,truncate
-- create a table
-- alter change structure of an existing table.
-- drop delete a table
-- truncate remove all rows from a table but keeps structure.


-- Data Manipulation Language (DML) – Work with data inside tables.
-- select,insert, update,delete
-- select get data from table
-- insert add new records
-- update change existing data.
-- delete remove records.


-- 1. SQL stands for:
-- Structured Query Language

-- 2. Which of the following is NOT a type of SQL command?
-- HTML

-- 3. Which of the following is a DDL command?
-- Create

-- 4. What will this SQL command do? CREATE TABLE employees ( id INT PRIMARY KEY, name VARCHAR(50), salary DECIMAL(10,2) );
-- Create a new table named employees.

-- 5. What does this command do? ALTER TABLE employees ADD COLUMN email VARCHAR(100);
-- Adds a new column called email

-- 6. Which of the following SQL statements removes all rows but keeps the table structure?
-- TRUNCATE TABLE table_name;

-- 7. Which SQL command permanently removes both the data and structure of a table?
-- Drop table table_name;

-- 8. Which command can be used to change a column’s data type?
-- Alter table modify column

-- 9. Which of the following is NOT a DDL command?
-- insert

-- 10. Which of the following is true about DDL commands?
-- They define structure and schema.


-- 11. You created a table: CREATE TABLE students ( id INT PRIMARY KEY, name VARCHAR(50), age INT ); 
-- Now you want to add a new column email to this table. Which command will you use?

-- Alter table students
--Add column email VARCHAR(100);

-- 12. You need to rename column name to student_name in the students table. Which SQL statement is correct?

--  Alter table students
-- rename column name to student_name;

-- 13. To enforce that no student’s age should be less than 5, you should use:

-- Alter table students
-- Add check (age >= 5);

-- 14. You want to delete all employees who earn less than 30000. Which query is correct?

-- delete from employees
-- where salary < 30000;

-- 15. To update the department name from Sales to Business Development:
-- update employees
-- set department = 'Business Development'
-- where department = 'Sales';

-- 16. You have a constraint: CHECK (salary > 20000) What happens if you run: 
-- INSERT INTO employees (id, name, salary) VALUES (1, 'Neha', 18000)

-- Row rejected due to constraint.

-- 17. What does a FOREIGN KEY constraint do?
-- Links two tables together.

-- 18. Which constraint ensures that a column cannot have NULL values?
-- not null.

-- 19. What does the DEFAULT constraint do?
-- Specifies a default value when no value is provided.

-- 20. What is the difference between DELETE and TRUNCATE?
-- DELETE removes specific rows.
-- TRUNCATE removes all rows.

-- 21. Which of the following is the correct syntax of a basic SELECT statement?
-- Select column_name from table_name;

-- 22. Which of the following is correct to get only name and salary columns from a table named staff?
-- Select name, salary from staff;

-- 23. What does this query return? SELECT name FROM students WHERE marks BETWEEN 70 AND 90;
-- Students with marks between 70 and 90 (inclusive).

-- 24. Which query returns employees whose department is NOT “Finance”?
-- 
























select * from orders;
select * from products;
select * from customers;

-- inner join
select p.category, sum(sales) as total_sales
from orders o
inner join products p
on o.Product_ID = p.product_id
group by p.category
;



create table icc_world_cup
(
team_1 Varchar(20),
team_2 Varchar(20), 
winner Varchar(20)
);
INSERT INTO icc_world_cup values('India','SL','India');
INSERT INTO icc_world_cup values('SL','Aus','Aus');
INSERT INTO icc_world_cup values('SA','Eng','Eng');
INSERT INTO icc_world_cup values('Eng','NZ','NZ');
INSERT INTO icc_world_cup values('Aus','India','India');

-- 1- write a query to produce below output from icc_world_cup table.
-- team_name, no_of_matches_played , no_of_wins , no_of_losses

select team_1 as team_name,winner
,case when team_1 = winner
then 1 else 0
end as win
from icc_world_cup;


-- team_name     no_of_matches_played     no_of_wins  no_of_losses
-- India         2                        2            0

select * from icc_world_cup;

-- Show all unique team names from both team_1 and team_2 columns.
select team_1 as team_name from icc_world_cup
union
select team_2 as team_name from icc_world_cup;

-- Show all team names from team_1 and team_2 columns, including duplicates.
select team_1 as team_name from icc_world_cup
union all
select team_2 as team_name from icc_world_cup;


-- Select team_1 and rename it as team_name
select team_1 as team_name 
 -- Check if team_1 is the winner
,case when team_1 = winner
-- If yes, give 1 (win), otherwise give 0 (loss)
then 1 else 0 end as win_flag
from icc_world_cup
union all
select team_2 as team_name
,case when team_2 = winner
then 1 else 0 end as win_flag
-- Take data from ICC World Cup table
from icc_world_cup;


select team_1 as team_name from icc_world_cup;
select team_2 as team_name from icc_world_cup;


-- 2. write a query to print first name and last name of a customer using orders table(everything after first space can be considered as last name)
-- customer_name, first_name,last_name
-- Find first name and last name from customer_name
select customer_name
,left(customer_name, CHARINDEX(' ', customer_name) -1) as first_name
,right(customer_name, len(customer_name) -charindex(' ', customer_name)) as last_name
from orders
where customer_name like '% %';

-- like '% %' -> selects only names that contain a space.



create table drivers(id varchar(10), start_time time, end_time time, start_loc varchar(10), end_loc varchar(10));
insert into drivers values('dri_1', '09:00', '09:30', 'a','b'),('dri_1', '09:30', '10:30', 'b','c'),('dri_1','11:00','11:30', 'd','e');
insert into drivers values('dri_1', '12:00', '12:30', 'f','g'),('dri_1', '13:30', '14:30', 'c','h');
insert into drivers values('dri_2', '12:15', '12:30', 'f','g'),('dri_2', '13:30', '14:30', 'c','h');

select * from drivers;


-- 3- write a query to print below output using drivers table.
-- Profit rides are the no of rides where end location of a ride is same as start location
-- of immediate next ride for a driver

-- Get total rides and profit rides for each driver.
select d1.id as driver_id,
-- Total rides done by the driver
count(1) as total_rides,
count(d2.id) as profit_rides
from drivers d1
left join drivers d2
on d1.id = d2.id
-- Match end location of first trip with start location of next trip
and d1.end_loc=d2.start_loc
-- Match end time of first trip with start time of next trip
and d1.end_time=d2.start_time
group by d1.id
;

-- d1.* -> all columns only from d1.
-- d2.* -> all columns only from d2.


-- 5-write a query to print below output from orders data. example output
--hierarchy type,hierarchy name ,total_sales_in_west_region,total_sales_in_east_region
--category , Technology, 2000, 1500
--category, Office Supplies, 2000, 1500

-- sub_category, Arts, 100, 200
-- ship_mode, second_class, 1500, 100 


select 'category' as hierarchy_type, category as hierarchy_name, 
sum(case when region = 'West' then sales end) as total_sales_in_west_region,
sum(case when region = 'East' then sales end) as total_sales_in_east_region,
sum(case when region = 'South' then sales end) as total_sales_in_south_region
from orders
group by category
-- UNION ALL joins all query results and keeps duplicate rows.
union all
select 'sub_categories' as hierarchy_type_1, sub_category as hierarchy_name_1,
sum(case when region = 'West' then sales end) as total_sales_in_west_region_1,
sum(case when region = 'East' then sales end) as total_sales_in_east_region_1,
sum(case when region = 'South' then sales end) as total_sales_in_south_region
from orders
group by sub_category
union all

select 'ship_mode' as hierarchy_type, ship_mode as hierarchy_name_3,
sum(case when region = 'West' then sales end) as total_sales_in_west_region,
sum(case when region = 'East' then sales end) as total_sales_in_east_region,
sum(case when region = 'South' then sales end) as total_sales_in_south_region
from orders
group by ship_mode;




select 'category' as hierarchy_type, category as hierarchy_name, 
sum(case when region = 'West' then sales end) as total_sales_in_west_region,
sum(case when region = 'East' then sales end) as total_sales_in_east_region,
sum(case when region = 'South' then sales end) as total_sales_in_south_region
from orders
group by category
-- UNION ALL joins all query results and keeps duplicate rows.
union all
select 'sub_categories' as hierarchy_type_1, sub_category as hierarchy_name_1,
sum(case when region = 'West' then sales end) as total_sales_in_west_region_1,
sum(case when region = 'East' then sales end) as total_sales_in_east_region_1,
sum(case when region = 'South' then sales end) as total_sales_in_south_region
from orders
group by sub_category
union all

select 'ship_mode' as hierarchy_type, ship_mode as hierarchy_name_3,
sum(case when region = 'West' then sales end) as total_sales_in_west_region,
sum(case when region = 'East' then sales end) as total_sales_in_east_region,
sum(case when region = 'South' then sales end) as total_sales_in_south_region
from orders
group by ship_mode;




select * from orders;



select 'category' as hierarchy_type, category as hierarchy_name, 
sum(case when region = 'West' then sales end) as total_sales_in_west_region,
sum(case when region = 'East' then sales end) as total_sales_in_east_region,
null as total_sales_in_south_region
from orders
group by category
-- UNION ALL joins all query results and keeps duplicate rows.
union all
select 'sub_categories' as hierarchy_type_1, sub_category as hierarchy_name_1,
sum(case when region = 'West' then sales end) as total_sales_in_west_region_1,
sum(case when region = 'East' then sales end) as total_sales_in_east_region_1,
null as total_sales_in_south_region
from orders
group by sub_category
union all

select 'ship_mode' as hierarchy_type, ship_mode as hierarchy_name_3,
sum(case when region = 'West' then sales end) as total_sales_in_west_region,
sum(case when region = 'East' then sales end) as total_sales_in_east_region,
sum(case when region = 'South' then sales end) as total_sales_in_south_region
from orders
group by ship_mode;


-- Views in sql.
-- A View is a saved SQL query that acts like a virtual table.
-- It does not store data.
-- It shows data from one or more tables.
-- Can be used like a normal table in SELECT.

-- A virtual table is a table that does not store data physically.
-- It only shows data from original tables.
-- Created using a SQL query

create view orders_vw as
select * from orders;


select * from orders_vw;

-- Go to views
-- right click on dbo.orders_vw
-- select script view as
-- select create to
-- select clipboard
-- press ctrl+ v and paste this.

USE [namestesql]
GO



create view [dbo].[orders_vw] as  -- This the definition of the views.
select * from orders;
GO






-- Category and Sub_Category both in the same row.
-- I want sales in the combination of sub_category and category.
select 'category' as hierarchy_type, category as hierarchy_name, 
sum(case when region = 'West' then sales end) as total_sales_in_west_region,
sum(case when region = 'East' then sales end) as total_sales_in_east_region
from orders
group by category;







-- Creates a view to show total sales summary by category, sub-category, and ship mode.
create view orders_summary_vw as
-- Category-level sales summary.
select 'category' as hierarchy_type, category as hierarchy_name, 
sum(case when region = 'West' then sales end) as total_sales_in_west_region,
sum(case when region = 'East' then sales end) as total_sales_in_east_region,
null as total_sales_in_south_region
from orders
group by category
-- UNION ALL joins all query results and keeps duplicate rows.
union all
-- Sub-category-level sales summary.
select 'sub_categories' as hierarchy_type_1, sub_category as hierarchy_name_1,
sum(case when region = 'West' then sales end) as total_sales_in_west_region_1,
sum(case when region = 'East' then sales end) as total_sales_in_east_region_1,
null as total_sales_in_south_region
from orders
group by sub_category
union all
-- Ship-mode-level sales summary
select 'ship_mode' as hierarchy_type, ship_mode as hierarchy_name_3,
sum(case when region = 'West' then sales end) as total_sales_in_west_region,
sum(case when region = 'East' then sales end) as total_sales_in_east_region,
sum(case when region = 'South' then sales end) as total_sales_in_south_region
from orders
group by ship_mode;

-- This query displays all records from the orders_summary_vw view
select * from  orders_summary_vw;

-- Create a view for all orders from the South region
create view orders_south_vw as
select * from orders where region = 'South';
 
select * from orders_south_vw;
   
user_name, region
rani     , south
chiku    , east

-- Create a view named emp_master_vw
create view emp_master_vw as
-- Select all columns and Get data from the emp table in master database
select * from master.dbo.emp;

-- here .dbo is schema name
-- Schema is like a folder inside a database that stores tables, views.


-- Referential Integrity Constraint
-- A referential integrity constraint ensures that relationships between tables are correct.
-- It is used with foreign keys.
-- Makes sure that a value in one table exists in another table.
-- Every reference must exist in the related table.
 
 select * from employee;
 select * from dept;
drop table dept;
 
 create table dept
(
 dept_id int not null,
 dept_name varchar(20)
);


alter table dept alter column dept_id int not null;

alter table dept add constraint primary_key primary key (dept_id);

insert into dept (dept_id, dept_name)
values (500, 'Operations');


create table emp
(
emp_id integer,
emp_name varchar(10),
dept_id int references dept(dept_id)
);



insert into emp
values(1, 'Rani', 100);

insert into emp
values(1, 'Rani', 500);


insert into emp
values(1, 'Rani', null);



select * from employee;
select * from dept;

alter table dept alter column dept_id int not null;

alter table dept add constraint primary_key primary key (dept_id);



drop table emp;


create table emp
(
emp_id integer,
emp_name varchar(10),
dept_id int not null references dept(dept_id)
);

insert into emp
values(1, 'Rani', null);


create table dept1
(
id int identity(1,1),
dept_id int,
dep_name varchar(10)
);



insert into dept1 (dept_id, dep_name)
values (100, 'HR');

insert into dept1 (dept_id, dep_name)
values (200, 'Analytics');

Alter Table dbo.Content
Add Constraint Fk_Content_Libraries
Foreign Key(Library_Id, Application)
References dbo.Libraries(Id, Application)



-- Booleans

-- Booleans are a type of data that can only be true or false, similar to most programming languages.

CREATE TABLE users (
    is_active BOOLEAN
);

-- Insert true values --
INSERT INTO users (is_active) VALUES 
  (TRUE),
  (true),
  ('t'),
  ('y'),
  ('YES'),
  ('on'),
  ('1');

-- Insert false values --
INSERT INTO users (is_active) VALUES 
  (FALSE),
  (false),
  ('f'),
  ('N'),
  ('no'),
  ('OFF'),
  ('0');

-- In the above example, the is_active column can only have the values true or false.
-- We use INSERT INTO to insert the values into the table.

-- Notice that there are many different ways to represent a boolean value in SQL.

--For example, true can be represented as TRUE, true, t, y, or 1.
-- Similarly, false can be represented as FALSE, false, f, n, or 0.

-- SQL, using either TRUE or FALSE, or true or false.


-- Challenge
-- Create a table called three_column_table with the following columns:

id of type INTEGER as the primary key
is_active of type BOOLEAN
is_admin of type BOOLEAN



-- Create a table called three_column_table with the following columns:
CREATE TABLE THREE_COLUMN_TABLE (
    ID INTEGER PRIMARY KEY,
    IS_ACTIVE BOOLEAN,
    IS_ADMIN BOOLEAN
);


-- Numbers

-- Integers

-- SMALLINT stores a 2 byte signed integer from -32768 to 32767.
-- INTEGER stores a 4 byte signed integer from -2147483648 to 2147483647.
-- BIGINT stores an 8 byte signed integer from -9223372036854775808 to 9223372036854775807.

-- Floating-point numbers

-- FLOAT stores a 4 byte floating-point number.
-- DOUBLE PRECISION stores an 8 byte floating-point number.
-- DECIMAL stores a fixed-point number, where the precision is specified.
-- NUMERIC is identical to DECIMAL.


CREATE TABLE numbers_table (
  small_int_column SMALLINT,
  int_column INTEGER,
  big_int_column BIGINT,
  float_column FLOAT,
  double_column DOUBLE PRECISION,
  decimal_column DECIMAL(10, 2),
  numeric_column NUMERIC(10, 1)
);


INSERT INTO numbers_table 
  (small_int_column, int_column, big_int_column, float_column, double_column, decimal_column, numeric_column)
  VALUES 
  (1, 1, 1, 1.0, 1.0, 100.23, 100.2),
  (2, 2, 2, 2.0, 2.0, 200.23, 200.2),
  (3, 3, 3, 3.0, 3.0, 300.23, 300.2),
  (4, 4, 4, 4.0, 4.0, 12345678.91, 12345678.9),
  (5, 5, 5, 5.0, 5.0, 12345678.1, 123456789);


  -- For example, the DECIMAL(10, 2) column can store numbers with up to 10 digits total,
  -- and up to 2 digits to the right of the decimal point.
  -- This means it can store up to 8 digits to the left of the decimal point, like 12345678.90.


 
-- The NUMERIC(10, 1) column can store numbers with up to to 10 digits total,
-- and up to 1 digit to the right of the decimal point.

-- Reminder: The DECIMAL and NUMERIC data types. WE should only use one of them.


-- Challenge
-- Create a table called bank_accounts with the following columns:

id of type BIGINT as the primary key
balance of type NUMERIC with up to 20 digits total and 2 digits to the right of the decimal point
interest_rate of type NUMERIC with up to 5 digits total and 2 digits to the right of the decimal point
number_of_owners of type SMALLINT


-- Create a table called bank_accounts with the following columns:
CREATE TABLE BANK_ACCOUNTS(
ID BIGINT PRIMARY KEY,
BALANCE NUMERIC(20, 2),
INTEREST_RATE NUMERIC(5, 2),
NUMBER_OF_OWNERS SMALLINT 

);


-- DROP
-- DROP -> Deletes entire table.
-- Data and table structure removed permanently.
-- This is a DDL command.
-- Here, WHERE clause is not allowed.


-- DELETE
-- DELETE -> Deletes specific rows.
-- table structure stays.
-- This is a DML command.
-- Here, WHERE clause is allowed.


-- Delete Where
-- It's more common to only delete certain rows from a table.
-- We can specify which rows to delete using a WHERE clause.


-- Challenge
-- You are given a table called students with the following columns:

-- id of type INTEGER
-- name of type TEXT
-- age of type INTEGER
-- Your task is to delete all rows from the students table 
-- where the age column is less than 18 or the 
-- name column starts with a capital A character.

-- delete from students
-- where age < 18 or name like 'A%';


-- Delete Returning
-- Just like with UPDATE statements, 
-- we can also use the RETURNING clause to return the rows that were deleted.

-- DELETE FROM users
-- WHERE username = NULL;
-- RETURNING *;
-- The above statement deletes all rows from the users table 
-- where the username column is NULL and returns all rows that were deleted.

-- Challenge
-- You are given a table called bank_accounts with the following columns:

-- id of type INTEGER
-- name of type TEXT
-- balance of type INTEGER
-- last_transaction_date of type DATE
-- Your task is to delete all rows from the bank_accounts table 
-- where the balance column is less than 0 
-- and the last_transaction_date column is before '2024-01-01'. 
-- Return the id and name columns for all rows that were deleted.



-- Delete Constraints
-- Table constraints, such as the UNIQUE, NOT NULL, and PRIMARY KEY constraints
-- also apply when we delete rows from a table.

-- For example, if we had three tables with this structure:



CREATE TABLE classes (
    id INTEGER PRIMARY KEY,
    name TEXT
);

CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT
);

CREATE TABLE enrollments (
    id INTEGER PRIMARY KEY,
    student_id INTEGER REFERENCES students(id),
    class_id INTEGER REFERENCES classes(id)
);

INSERT INTO classes (id, name) VALUES (1, 'Math');
INSERT INTO students (id, name) VALUES (1, 'Alice');
INSERT INTO enrollments (id, student_id, class_id) VALUES (1, 1, 1);



-- Challenge
-- You are given three tables: students, classes, and enrollments.

-- We are currently trying to delete all of the tables, 
-- but currently, we violate a foreign key constraint.
-- Reorder the three DELETE statements so that the DELETE statements are executed
-- in the correct order.

-- delete from enrollments;
-- delete from classes;
-- delete from students;


-- TRUNCATE
-- TRUNCATE -> Deletes all rows but table structure stays.
-- This is a DDL command.
-- faster than delete.
-- Here, WHERE clause is not allowed.


-- Like Operator
-- LIKE operator to filter strings based on patterns.

-- The LIKE operator uses the following wildcard characters:

-- %: Matches any sequence of characters.
-- _: Matches any single character.

-- For example,
-- if we want to return all rows from the comments table where the author column
-- starts with an N, we can use the following query:

-- SELECT * FROM comments
-- WHERE author LIKE 'N%'




-- This will return all rows where the author column starts with N,
-- where the % wildcard matches any sequence of characters.
-- The comparison is case-sensitive,
-- so it will only return rows where the author column starts with N and not an n.

-- If we want to return all rows where the author column starts with an N 
-- and has at least 3 characters, we can use the following query:

-- SELECT * FROM comments
-- WHERE author LIKE 'N__%';

-- The N__% has three components:

-- N: The first character must be N.
-- __%: The second and third characters can be any characters.
-- %': The rest of the string can be any characters, or nothing at all.

-- Challenge
-- You are given a table called cities. 
-- Return the name of all cities where the name column contains the substring ai.

-- SELECT name from cities
-- where name like '%ai%';

-- IN() operator 
-- IN() operator to filter rows based on a list of values.

-- Challenge
-- You are given a table called cities.
-- Return only the names of the cities that are in the following countries: 
-- USA, Canada, and Mexico.

-- select name from cities
-- where country in('USA', 'Canada', 'Mexico');


-- Between operator 
-- We can use the BETWEEN keyword to filter rows based on a range of values.

-- Challenge
-- You are given a table called cities. Return all unique countries from the country column
-- that have a population between 1,000,000 and 10,000,000 inclusive.

-- select distinct country from cities
-- where population between 1000000 and 10000000;

-- Logical Operators
-- We can combine multiple conditions using the AND and OR logical operators.

-- Challenge
-- You are given a table called cities. 
-- Return all names from the cities table 
-- where the population is less than 1,000,000 or greater than 10,000,000,
-- and the name of the city does not start with an uppercase C.

-- Select name from cities
-- where (population < 1000000 or population > 10000000)
-- and name not like 'C%';

-- Order By
-- We can use the ORDER BY clause to sort the results of a query in ascending
-- or descending order.

-- Challenge
-- You are given a table called comments. Return all author, 
-- body and created_at columns sorted by the created_at column in descending order.

-- select author, body , created_at
-- from comments
-- order by created_at desc;


-- Limit

-- It can be costly and often unnecessary to return all rows from a table.
-- We can use the LIMIT keyword to return a subset of rows.

-- SELECT name FROM cities
-- LIMIT 10;
-- The above query will return the first 10 rows from the cities table.


-- The LIMIT clause can also be combined with the WHERE and ORDER BY clauses.

-- SELECT name FROM cities
-- WHERE population > 1000000
-- ORDER BY population DESC
-- LIMIT 5;


-- The above query will return the first 5 rows from the cities table 
-- where the population is greater than 1000000, ordered by the population
-- in descending order.

-- You can think of it as a 3 step process:

-- Filter the rows using the WHERE clause.
-- Order the rows using the ORDER BY clause.
-- Limit the rows using the LIMIT clause.

-- Challenge
-- You are given a table called flights. 
-- Return the 2 cheapest flights, ordered by the price column in ascending order,
-- where the origin is 'London' and the destination is 'Paris'. 
-- You should return all columns.

-- select * from flights
-- where origin = 'London' and destination = 'Paris'
-- order by price ASC
-- limit 2;


-- Update All
-- In addition to reading and adding data to a table, 
-- we can also update existing rows in a table using the UPDATE statement.

-- UPDATE users
-- SET username = 'anonymous';

-- The above statement updates all rows in the users table, 
-- setting the username column to anonymous.

-- We can also update multiple columns at once.

-- UPDATE users
-- SET username = 'anonymous', email = 'unavailable', last_login = CURRENT_TIMESTAMP;

-- The above statement updates all rows in the users table,
-- setting the username column to anonymous, 
-- the email column to unavailable, and the last_login column to the current timestamp.

-- Challenge
-- You are given a table called students with the following columns:

-- id of type INTEGER
-- name of type TEXT
-- age of type INTEGER
-- Your task is to update all rows in the students table, 
-- setting the age column to NULL. 
-- You may assume that there is no constraint that would prevent updating the age column.

-- Update students
-- set age = NULL;

-- Update Where
-- We can also specify which rows to update using a WHERE clause.
-- It works similarly to the WHERE clause in a SELECT statement.

-- Challenge
-- You are given a table called users with the following columns:

-- id of type INTEGER
-- username of type TEXT
-- Your task is to update the username column to anonymous for the rows
-- where the username is NULL.

-- update users
-- set username = 'anonymous'
-- where username is null;

-- Update Returning
-- Within an UPDATE statement, we can use the RETURNING clause to return the rows 
-- that were updated. This is useful if we want to see the results of the update.

-- UPDATE users
-- SET username = 'anonymous'
-- WHERE username IS NULL
-- RETURNING *;
-- The RETURNING * clause returns all columns for the rows that were updated.

-- We can also specify which columns to return by listing them in the clause.

-- UPDATE users
-- SET username = 'anonymous'
-- WHERE username IS NULL
-- RETURNING id, username;

-- Challenge
-- You are given a table called bank_accounts with the following columns:

-- id of type INTEGER
-- balance of type INTEGER
-- name of type TEXT
-- status of type TEXT
-- Your task is to update the status column to VIP for all rows
-- where the balance is greater than 10000 and less than 100000. 
-- Return the id, balance and status columns for the rows that were updated

-- update bank_accounts
-- set status = 'VIP'
-- where balance > 10000 and balance < 100000
-- returning id, balance, status;


-- Update Constraints
-- Solved Earlier in the course,
-- we learned about constraints, such as the UNIQUE, NOT NULL, and PRIMARY KEY constraints.

-- These constraints apply not only when we insert new rows, 
-- but also when we update existing rows.

-- Challenge
-- You are given a table called bank_accounts with the following columns:

-- id of type INTEGER
-- balance of type INTEGER
-- name of type TEXT
-- account_status of enum type status
-- There is an existing UPDATE statement, but it has a bug.
-- It currently updates 3 columns, but it violates a constraint for one of them.
-- Fix the bug by changing the statement so that it only updates 2 columns,
-- and does not violate any constraints.

-- Update bank_accounts
-- set balance = 0, name = 'Anonymous'
-- returning *;


 -- Truncate
 -- Challenge
-- You are given a table called students. 
-- Use the TRUNCATE statement to delete all rows from the students table.

-- Truncate table students;


