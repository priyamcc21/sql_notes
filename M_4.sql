?--Region in columns, Sub Category in columns , sum(sales) in rows
-- For creating side by side bar chart.
-- Here we are using two dimensions and one measure.
-- dimensions are Region and Sub Category.
-- Measure is sum(sales).
-- side by side bar chart giving us for 4 panes here.
-- Central is first pane.
-- East is second pane.
-- South is third pane.
-- West is fourth pane.
-- It is Region wise Sub Category.

-- Why we are creating side by side bar chart in tableau?
-- We use side-by-side bar charts in Tableau to compare different items next to each other in the same group.
-- It helps us to see which one has more or less easily.

 
 --  Sub Category in columns, sum(sales) in rows , Region in colour
 --  For creating stacked bar chart.
 -- Here we are using two dimensions and one measure.
 -- dimensions are Region and Sub Category.
 -- Measure is sum(sales).
 -- It is  Sub Category wise sum(sales).


 -- Why we are creating stacked bar chart in tableau?
 -- We use stacked bar charts in Tableau to see the total value and how it's divided into parts.
 -- Each bar shows the total, and the colored sections show each category?s share.

 -- For creating Line Chart
 -- I drag (Order Date) in columns -> I converted this to May Month(Order Date)
 -- Region in rows, sum(sales) in rows.
 -- marks type is line.

 -- Why we are creating line chart in tableau?
 -- We use line charts in Tableau to show how data changes over time. 
 -- The line helps us easily see trends like increases or decreases.


 --  For creating Area Chart
 --  I drag (Order Date) in columns -> I converted this to May Month(Order Date)
 -- sum(sales) in rows.
 -- marks type is area.

  -- Why we are creating area chart in tableau?
  -- We use area charts in Tableau to show how values change over time and to see the total amount clearly.
  -- They are like line charts but with color filled  to make trends easier to understand.

   --  For creating Pie Chart
  -- Category in column, Category in text, sum(sales) in size, sum(sales) in text. show filter for sum(sales).

  -- Why we are creating pie chart in tableau?
  -- We use pie charts in Tableau to show how different parts make up a whole. They are good for quickly seeing which parts are bigger or smaller, but work best when there are only a few parts.
  -- For more details, bar charts are better.


  
   --  For creating Highlight table.
   -- Region in columns,Category in rows, sum(sales) in colour,  sum(sales) in text.
   -- marks type is square.


    -- Why we are creating Highlight table in tableau?
	-- We use highlight tables in Tableau to quickly find important values or patterns.
	-- They show data in a grid, and colors help highlight the key numbers.
	-- We can change the legends colours like sum(sales) right click on that and go to edit colours.
	-- sum(sales) right click on that and use separate legends.

	  
   --  For creating Bubble Chart
   -- sum(sales) in size, Category in text,  Category in colour.
   --  marks type is circle.

   -- Why we are creating  Bubble Chart in tableau?
   -- We use bubble charts in Tableau to compare values using circles.
   -- Bigger bubbles mean bigger values, making it easy to see which items have higher or lower amounts.


   --  For creating Dual Axis Chart
   --  I drag (Order Date) in columns -> I converted this to May Month(Order Date).
   -- sum(sales) in rows, sum(profit) in rows
   -- we have marks type here for both sum(sales) and sum(profit)
   -- for sum(sales) marks type is bar
   -- for sum(profit) marks type is line
   -- It is showing , It has more Profit than the Sales, but this is not possible.
   -- sum(profit) axis right click on that select Synchronize Axis.
   -- Now everything perfectly showing.
   -- In dual axis chart we have two axis but one here we hided.
   -- I right clik on Profit axis and unchecked show header option.

   -- Why we are creating Dual Axis Chart in tableau?
   -- A Dual Axis Chart in Tableau is used to compare two related measures (like Sales and Profit) in one chart, using two axes.
   -- It helps you see trends together and understand relationships clearly.

   -- For creating Combine Axis Chart.
   --  I drag sum(sales) in columns,Sub Category in rows, drag profit in axis
   -- then it is showing Measure Values in columns, Sub Category in rows, Measure Names in rows, 
   --  Measure Names in filter , In Measure Values we selected sum(sales), sum(profit)
   -- I drag Measure Names in colour.
   -- In same axis we have two bars one for profit , one for sales.
   -- For different Sub Category we have two bars.
  
   -- Why we are creating Combine Axis Chart in tableau?
   -- We use combined axis charts in Tableau to compare two or more values (like sales and profit) on the same chart.
   -- It helps see the relationship between them in one view.

   -- What is font in tableau>
   -- A font is the style or design of letters, numbers, and symbols used in text.

   -- Histogram
   -- A graphical distribution of data arranged into discrete groups.
   -- Although similar in appearance to a bar graph, a histogram deals with continuous data.
   -- Histogram  is used for only continuous data to see the distribution.
   -- Go to quantity data right click on that go to create then select Bins.
   -- It will show Edit Bins Quantity
   -- New field name : Quantity (bin)
   -- Size of bins : 1.77  -> It is suggested bin size.
   -- In Size of bins we have two options 
   -- 1. Enter a value.
   -- 2. Create a new parameter.
   -- It is showing range of values:
   -- Min : 1 , Diff : 13, Max : 14, CntD : 14
   -- I write Size of bins : 1.77
   -- now in tableau data Quantity (bin) is created.
   -- I converted Quantity (bin) to continuous.
   -- drag OrderId in rows , I go to Measure then i selected Count(Distinct). 
   -- It is created histogram.
   -- Creating histogram using show me.
   -- I went to show me histogram there showing it need only one measure.
   -- I went to tableau data, I choose quantity there then histogram visible for me in show me.
   
   -- Scatter Plot
   -- A  Scatter Plot (scatter chart, scatter graph) uses dots to represent values for two 
   -- different numeric variables. The position of each dot on the horizontal and vertical
   -- axis indicates values for an idividual data point.
   --  Scatter plots are used to observe relationships between variables.


   -- For creating scatter plot
   -- I drag Sales in columns, Profit in rows. then it is showing Sum(Sales) in columns, Sum(Profit) in rows
   -- Then it is created scatter plot for me for one point.
   -- Here if we don't want to show sum(sales) , sum(profit) then we can go on the top
   -- there Analysis option is showing click on that and uncheck Aggregate Measures.
   -- Then it will show Sales in columns and Profit in rows.
   -- Then it is created scatter plot for me for each points.
   -- we can change marks type.
   -- marks type is circle.

   -- Now I check the Aggregate Measures.
   -- I drag Sales in columns, Profit in rows. then it is showing Sum(Sales) in columns, Sum(Profit) in rows.
   -- I drag Customer Name in detail
   -- Now for each point it is showing  different Customer Name , Profit and Sales.
   -- When we go to Scatter Plot chart and right click on that and choose drop lines then select show drop lines.
   --  drop lines gives me exact value for each points in scatter plot chart.
   -- If we want to show labels on droplines then right click on the scatter plot go to drop lines
   -- then select edit drop lines , in labels select Automatic click ok.

   -- Now I am creating Dual Axis Chart 2
   -- I drag Sub Category in Columns, Sales in rows, Quantity in rows, Profit in rows.
   -- then it is showing Sum(Sales) in rows, Sum(Profit) in rows , Sum(Quantity) in rows
   -- Right click on the Profit and select Dual Axis Chart 
   -- So here we can't create Dual Axis Chart for three measures.
   -- Here we create Dual Axis Chart only for two measures.
   -- Here Dimension is Sub Category and Measures are Sum(Sales) , Sum(Profit).
   

 --Calculated fields 
-- 1. Row label calculations
-- For create calculated field we have three places options for this.
-- 1. Near Search on the right side one drop down is showing click on that there we will get create calculated field option.
-- 2. Go to Analysis tab on the top click on that create calculated field option is showing there.
-- 3. Go to tableau data like in my example I choose customer name right click on that select create then select calculated field.
-- Here all create calculated field is same.


-- Row label calculated field
-- Here I create Calculated fields.
-- 1. First_Name this is the formula -> SPLIT([Customer Name], ' ', 1)
-- click ok.

-- 2. Second_Name this is the formula -> SPLIT([Customer Name], ' ', 2)
-- click ok.

-- 3. Customer_4  this is the formula -> LEFT([Customer Name], 4)
-- click ok.

-- Contains_Functions this is the formula -> CONTAINS([Customer Name], 'Aa')
-- click ok.

-- I drag Customer Name in rows,  First_Name in rows,  Second_Name in rows,
-- Customer_4 in rows, Contains_Functions in rows.

-- Sales in text

-- Go to Contains_Functions right click on that and select show filter.

-- Boolean_Filter
-- I create calculated field Boolean_Example this is the formula -> [Category] = 'Technology' or [Region] = 'West'.
-- clcik ok.
-- I drag Region in columns, category in rows, sales in text
-- Go to Boolean_Example  right click on that then select show filter.


-- Calculate date diff
-- I create calculated field this is the formula -> DATEDIFF('day',[Order Date],[Ship Date])
-- click ok.

-- I drag Order Date in rows right click on that and select exact date.
-- Go to order date and right click on that then select discrete.
-- I drag Ship Date in rows right click on that and select exact date.
-- Go to order date and right click on that then select discrete.
-- Date_diff in text.

-- What is DATEDIFF() in Tableau?
-- DATEDIFF() is a function used to calculate the difference between two dates.
-- It returns a number that represents the amount of time between them, 
-- based on the unit we choose (like day, month, or year).

-- DATEDIFF('day',[Order Date],[Ship Date])
-- Calculates the number of days between Order Date and Ship Date.
-- 'day' is the time unit (we can also use 'month', 'year', etc.).
-- Returns a whole number (example:- 4 days).
-- DATEDIFF counts how many full days changed, not the actual time passed in hours or minutes.
-- Useful to track delivery time or shipping delays.


--  What is Split() in Tableau?
-- Breaks a text into parts using a separator (e.g., space, comma, hyphen).
-- Returns a specific part based on the part number.
-- Useful for extracting pieces of text like first names, domains, or codes.

-- SPLIT([Customer Name], ' ', 1)
-- Splits the customer name by space (' ').
-- Returns the first part (usually the first name).
-- Example: "John Smith" ? returns "John".
-- Useful to extract the first word from full names.

-- What is LEFT() in Tableau?
-- LEFT() gets a number of characters from the start (left side) of a text.
-- Syntax: LEFT(text, number)
--text: the full string.
--number: how many characters to return from the start.
--Example: LEFT("Customer123", 8) ? returns "Customer"

-- LEFT([Customer Name], 4):- returns the first 4 characters of the customer name.

-- Example: "David Lee" ? "Davi"

-- Use: Helpful to extract the beginning part of a name or ID.


-- Parameters
-- Parameters can take values from user.

-- I drag Customer Name in rows.
-- Sum(Sales) in rows.
-- I sort Customer Name descending order by Sales.
-- I drag Customer Name in filter, right click on that 
-- I select Top , by field , Top 10 by
-- Sales -> Sum
-- Click ok.
-- I will create parameter here  to do this.
-- There are two ways to create parameters.
-- Both are same.
-- 1. Go to Customer Name filter right click on that select edit filter.
-- Select Top go to Top value option and select create a new parameter.

-- 2. Go to Search option there one drop down is there click on that,
-- select create parameter.
-- To creating this
-- Name - Top N  (We can write any names here according to our question).
-- Data Types (We have 6 options here for data types)
-- Data Type -> Integer
-- Current Value -> 5   (We can write any values here according to our question).
-- Allowable values
-- All, List, Range
-- Allowable values -> All
-- click ok.
-- Now parameter is created it is showing  # Top N like this.
-- Go to Customer Name filter right click on that
-- Select by field -> Top -> Top N
-- Go to Top N and select show parameter.
-- In show parameter Here, showing Top N -> 5
-- We can change this values directly here
-- like i write , In show parameter, Top N -> 10





-- Create Parameter
-- Name -> Top N
-- Current Value -> 5
-- Allowable values
-- All, List, Range
-- Select All 
-- click ok.
-- Now parameter is created it is showing  # Top N like this.


-- Creating Parameter for dimensions
-- Parameter -> Choose Dimension
-- Data Type -> String
-- Current Value -> Category
-- Go to Customer Name filter right click on that
-- Select by field -> Top -> Top N
-- Sales -> Sum
-- click ok.
-- Go to Top N and select show parameter.
-- In show parameter Here, showing Top N -> 5
-- We can change this values directly here
-- like i write , In show parameter, Top N -> 10

-- Allowable values
-- All, List, Range
-- List
-- Value
-- Click to add -> Click on that and write Category press enter 
-- Click to add -> Click on that and write Region press enter .
-- Click to add -> Click on that and write State press enter .
-- click ok.

-- Create calculated field
-- Write Choosen Dimension
-- Using conditional statement
-- This is the formula
-- If[Choose Dimension] = 'Category' then [Category]
-- ELSEIF [Choose Dimension] = 'Region' then [Region]
-- else [State]
-- END
-- click ok.

-- I drag Sales in columns
-- Choose Dimension in rows
-- Go to Choose Dimension right click on that and select show parameter.
-- In Choose Dimension Category is showing.
-- We can change this , Choose Dimension Region.

-- Go to Choose Dimension chart right click on that and select hide field labels for rows.
-- Now it is looks cleaner.

-- Creating Parameter.
-- Name -> Region
-- Data Type -> String
-- Allowable values
-- All, List, Range
-- List
-- Value
-- Click to add -> Click on that and write Region press enter 

-- We have another option to do this
-- Fixed
-- Add values from go to dropdown option and select Region
-- All Region names will directly comes here.
-- click ok.


-- Creating Parameter.
-- Name -> Enter a number
-- Data Type -> Integer
-- Allowable values
-- All, List, Range
-- Range
-- Range Values
-- Minimum -> 1
-- Maximum -> 100
-- click ok.

-- Go to Enter a number right click on that and select show parameter.
-- Here, we can choose any number from 1 to 100.


--  Creating Parameter.
-- Name -> Top_N
-- Data Type -> Integer
-- Allowable values
-- All, List, Range
-- List
 -- Click to add
-- Value -> 2 , Display as Top 2
-- Value -> 4 , Display as Top 4
-- Fixed
-- click ok.

-- Go to Top_N right click on that and select show parameter.
-- We can choose Top 2, Top 4 here.

