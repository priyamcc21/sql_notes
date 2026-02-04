
   --CA-2020-152156' Total length = 15 characters here dash also we counted 

	CREATE TABLE Superstore_order_data(
    row_id INT PRIMARY KEY,                            -- row ID is numeric
    order_id VARCHAR(20),                              -- max length = 15
    order_date DATE,                                   
    ship_date DATE,                                    
    ship_mode VARCHAR(20),                             -- max length is "Standard Class" (14 )
    customer_id VARCHAR(15),                           
    customer_name VARCHAR(100),                        
    segment VARCHAR(20),                              
    country VARCHAR(50),                              
    city VARCHAR(50),                                
    state VARCHAR(50),                                 
    postal_code VARCHAR(10),                          
    region VARCHAR(20),                                
    product_id VARCHAR(15),                            
    category VARCHAR(30),                            
    sub_category VARCHAR(30),                          
   product_name VARCHAR(200),
   sales DECIMAL(10, 2),
   quantity INT,
   discount DECIMAL(4, 2),
   profit DECIMAL(10, 2)
);

  INSERT INTO Superstore_order_data(
    row_id, order_id, order_date, ship_date, ship_mode,
    customer_id, customer_name, segment, country, city, state,
    postal_code, region, product_id, category, sub_category,
    product_name, sales, quantity
)
VALUES
(1, 'CA-2020-152156', '2020-11-08', '2020-11-11', 'Second Class', 'CG-12520', 'Claire Gute', 'Consumer', 'United States', 'Henderson', 'Kentucky', '42420', 'South', 'FUR-BO-10001798', 'Furniture', 'Bookcases', 'Bush Somerset Collection Bookcase', 41.9136, 2),
(2, 'CA-2020-152156', '2020-11-08', '2020-11-11', 'Second Class', 'CG-12520', 'Claire Gute', 'Consumer', 'United States', 'Henderson', 'Kentucky', '42420', 'South', 'FUR-CH-10000454', 'Furniture', 'Chairs', 'Hon Deluxe Fabric Upholstered Stacking Chairs', 219.582, 3),
(3, 'CA-2020-138688', '2020-06-12', '2020-06-16', 'Second Class', 'DV-13045', 'Darrin Van Huff', 'Corporate', 'United States', 'Los Angeles', 'California', '90036', 'West', 'OFF-LA-10000240', 'Office Supplies', 'Labels', 'Self-Adhesive Address Labels for Typewriters', 6.8714, 2),
(4, 'US-2019-108966', '2019-10-11', '2019-10-18', 'Standard Class', 'SO-20335', 'Sean O''Donnell', 'Consumer', 'United States', 'Fort Lauderdale', 'Florida', '33311', 'South', 'FUR-TA-10000577', 'Furniture', 'Tables', 'Bretford CR4500 Series Slim Rectangular Table', -383.031, 5),
(5, 'US-2019-108966', '2019-10-11', '2019-10-18', 'Standard Class', 'SO-20335', 'Sean O''Donnell', 'Consumer', 'United States', 'Fort Lauderdale', 'Florida', '33311', 'South', 'OFF-ST-10000760', 'Office Supplies', 'Storage', 'Eldon Fold ''N Roll Cart System', 2.5164, 2),
(6, 'CA-2018-115812', '2018-06-09', '2018-06-14', 'Standard Class', 'BH-11710', 'Brosina Hoffman', 'Consumer', 'United States', 'Los Angeles', 'California', '90032', 'West', 'FUR-FU-10001487', 'Furniture', 'Furnishings', 'Eldon Expressions Wood and Plastic Accessories, Cherry Wood', 14.1694, 7),
(7, 'CA-2018-115812', '2018-06-09', '2018-06-14', 'Standard Class', 'BH-11710', 'Brosina Hoffman', 'Consumer', 'United States', 'Los Angeles', 'California', '90032', 'West', 'OFF-AR-10003056', 'Office Supplies', 'Art', 'Newell 322', 1.9656, 4);



-- 1- write a sql to get all the orders where customers name has "a" as second character and "d" as fourth character 
select * from Superstore_order_data where customer_name like 'a_d%';


-- 2- write a sql to get all the orders placed in the month of dec 2020 
select * from Superstore_order_data where order_date between '2020-12-01' and '2020-12-31';

-- in the month of dec 2020 this means 1st to 31st December,

-- 3- write a query to get all the orders where ship_mode is neither in 'Standard Class' nor in 'First Class' and ship_date is after nov 2020 
select * from Superstore_order_data where ship_mode not in ('Standard Class', 'First Class') and ship_date > '2020-12-01';
-- ship_date is after nov 2020  -> ship_date is  after December 1, 2020.


-- 4- write a query to get all the orders where customer name neither start with "A" and nor ends with "n" 
      select * from Superstore_order_data where customer_name not like 'A%' and customer_name not like '%n';

-- 5- write a query to get all the orders where profit is negative 
      select * from Superstore_order_data where profit < 0;  -- when profit is negative - profit < 0 and when it is positive  - profit > 0

-- 6 write a query to get all the orders where either quantity is less than 3 or profit is 0  
   select * from Superstore_order_data 
   where quantity < 3 or profit = 0;

   
  --- 7- your manager handles the sales for South region and he wants you to create a report of all the orders in his region where some discount is provided to the customers.
     select * from Superstore_order_data 
	 where region = 'South' 
	 and discount > 0;

--8- write a query to find top 5 orders with highest sales in furniture category.
select top 5 order_id, category, sum(sales) as total_sales
from Superstore_order_data 
where category = 'Furniture'
group by order_id, category
order by total_sales desc;

--9- write a query to find all the records in technology and furniture category for the orders placed in the year 2020 only.

select * from Superstore_order_data 
where category in ( ' Furniture' , 'Technology')
and Year(order_date) = 2020;

--10-write a query to find all the orders where order date is in year 2020 but ship date is in 2021.

    select * from Superstore_order_data
	where Year(order_date) = 2020
	and Year(ship_date) = 2021;


-- 11 -  write a query to get total profit, first order date and latest order date for each category.

        select sum(profit) as total_profit,
		Min(order_date) as first_order_date,
		Max(order_date) as latest_order_date
from Superstore_order_data
group by category;


		
-- 12- write a query to find total number of products in each category.
       select category , count(*) as total_number_of_products
	   from  Superstore_order_data
	   group by category;

	 --13- write a query to find top 5 sub categories in west region by total quantity sold.
	      select top 5 sub_category,  sum(quantity) as total_quantity_sold
		  from  Superstore_order_data
		  where region = 'West'
		  group by sub_category
		  order by total_quantity_sold desc;

-- 14- write a query to find total sales for each region and ship mode combination for orders in year 2020.

     select region, ship_mode, sum(sales) as total_sales
	 from Superstore_order_data
	 where Year(order_date) = 2020
	 group by region , ship_mode
	 order by total_sales desc;

-- 15- write a query to get region wise count of return orders.
       select region,count(*) as count_of_return_orders
	   from Superstore_order_data
	   where 


   -- 16- write a query to get category wise sales of orders that were not returned.

         select * from category, sales of orders as total_sales_orders
		 from Superstore_order_data


	--17 - write a query to print sub categories where we have all 3 kinds of returns (others,bad quality,wrong items).
    


	
	-- 18- write a query to find top 3 subcategories by sales of returned orders in east region.



	-- 19-orders table can have multiple rows for a particular order_id when customers buys more than 1 product in an order.


	-- 20.	Create a bar chart which shows total profit by sub category for the month of Jan-2018 and show only subcategories for which the total profit is negative for that month. Verify the result by writing SQL on your database.

	      select sub_category, sum(profit) as total_profit
		  from Superstore
		  where Year(order_date) = 2018
		  and Month(order_date) = 1
		  group by sub_category
		  having sum(profit)<0
		  order by total_profit desc;




		  select distinct customer_id from Superstore_order_data;












 