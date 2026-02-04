-- ALTER TABLE – Practical Questions
-- Add a new column email to the customers table.
-- Change data type of column salary from INT to DECIMAL.
-- Rename a column dob to date_of_birth.
-- Drop a column middle_name from a table.
-- Add a NOT NULL constraint to an existing column phone.
-- Rename a table emp to employees.

select * from customers;

-- Add a new column email to the customers table.
-- The email column already exists in my table.
-- so, I added a new column called personal_email to the customers table.
alter table customers
add personal_email varchar(50);


-- Change data type of column salary from INT to DECIMAL.
alter table employees
alter column salary decimal(10,2);

