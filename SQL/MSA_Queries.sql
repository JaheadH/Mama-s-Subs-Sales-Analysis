Select *
From mamas_subs_sales;
                                      
                                      
                                      
                                                 -- KPIs --
-- Total Revenue KPI
Select Sum(total_price) as Total_Revenue
From mamas_subs_sales; 


-- Total Subs Sold KPI
Select sum(quantity) as Total_Subs_Sold
From mamas_subs_sales;

-- Total Orders KPI
Select Count (Distinct(order_id)) as Total_Orders
From mamas_subs_sales;

-- Average Order Value KPI
Select Sum(total_price) / Count(Distinct order_id) as Average_Order_Value
From mamas_subs_sales;
-- Divide total revenue made by sales, by each distinct order - since some order id's repeat



-- Average Subs Per Order KPI
Select Sum(Quantity) / Count(Distinct order_id) as Average_Subs_Per_Order
From mamas_subs_sales; 
-- This gives a rounded value, a decimal value is wanted

-- Average Subs Per Order KPI - From rounded to decimals using cast:

Select Cast(Sum(Quantity) as Decimal(10,2)) / 
Cast(Count(Distinct order_id) as Decimal(10,2)) as Avg_Subs_Per_Order
From mamas_subs_sales;
-- Using cast each part of the equation, Numerator and Denominator is turned into a decimal
-- (10,2) - 10 means return 10 integers after decimal and the 2 means show 2 integers after the decimal

-- The returned result will not return 2 integers after the decimal, to see this the whole equation needs to be casted
Select Cast(Cast(Sum(Quantity) as Decimal(10,2)) / 
Cast(Count(Distinct order_id) as Decimal(10,2)) as Decimal(10,2)) Avg_Subs_Per_Order
From mamas_subs_sales


                                              -- Queries For Charts --
-- Daily Trend for Total Orders: Bar Chart
-- Display sales for each day of the week to see trends ie which days have the most sales

Select DATENAME (dw,order_date) as Order_Day, Count (Distinct(order_id)) as Total_Orders
From mamas_subs_sales
Group By DATENAME (dw,order_date) 
Order BY Total_Orders DESC;
-- Group By is used to group the days of the week since Order_Day is a created categorical column, the function will not work with out it
-- DATENAME is a function to allow categorisng date into days of the week
--  DW is used to derive day of the week and to split dates into each day of the week

-- Monthly Trend for Total Orders: Line Chart
-- Display the monthly trend of total orders throughout each month

Select DATENAME (Month,order_date) as Order_Month, Count (Distinct(order_id)) as Total_Orders
From mamas_subs_sales
Group By DATENAME (Month,order_date) 
Order BY Total_Orders DESC;
-- Same as above query but dw is replaced by month to display months
-- To note: distinct order id is used throughout to get each unique order since order id has duplicates


-- Percentage of Sales by Subs Category: Pie Chart
-- Display the distribution of sales across different Subs categories from a 100% total
-- Get the total revenue and divide by the

Select Distinct sub_category 
From mamas_subs_sales; -- Identify categories

Select sub_category,Sum(total_price)as Total_Sales,Cast(Sum(total_price) * 100 / 
(Select Sum(total_price)From mamas_subs_sales) as Decimal(10,2)) as Sales_Percentage
From mamas_subs_sales
Group By sub_category
Order BY Sales_Percentage DESC;
-- Nested Select was used the outer query with sales data for each category is used with
-- The inner query which selects the total revenue across all

-- Sales in December only
Select sub_category,Sum(total_price)as Total_Sales, Cast(Sum(total_price) * 100 / 
(Select Sum(total_price)From mamas_subs_sales Where Month(order_date) = 12 ) as Decimal (10,2))as Sales_Percentage
From mamas_subs_sales
Where Month(order_date) = 12
Group By sub_category
Order BY Sales_Percentage DESC;
-- Added the where clause to filter in the outer query and the inner query
-- Filtering within the inner query, will filter the overall revenue to only december
-- Whenever using a nested select, the where clause used should also be used in the outer, to allow continunity of filters



--Percentage of Sales by Sub Size: Pie Chart
-- Display the percentage of sales attributed to different Sub sizes.

Select sub_size, Cast(sum(total_price) as Decimal(10,2)) as total_revenue, Cast(Sum(total_price) * 100 / (Select sum(total_price) from mamas_subs_sales) as Decimal(10,2)) as Size_Percentage_Sold
From mamas_subs_sales
Group By sub_size
Order By Size_Percentage_Sold DESC;
-- addest cast for a cleaner result
-- Logic and structure is basically the same as above query

-- Percentage of Sales per size for Q2
Select sub_size, Cast(sum(total_price) as Decimal(10,2)) as total_revenue, Cast(Sum(total_price) * 100 / 
(Select sum(total_price) from mamas_subs_sales WHERE DATEPART(Quarter,order_date) = 2) as Decimal(10,2)) as Size_Percentage_Sold
From mamas_subs_sales
WHERE DATEPART(Quarter,order_date) = 2
Group By sub_size
Order By Size_Percentage_Sold DESC;
-- Added WHERE DATEPART(Quarter,order_date) = 2 - DATEPART function allows to select year quarters from order date, = 2 to represent Q2
-- Remeber to add this where clause into inner query, so both parts are pointing to the same quarter



-- Total Subs Sold by Sub-Sandwich Category: Funnel Chart
-- Display the total number of Subs sold for each Sub category

Select sub_category, Sum(quantity) as Subs_Sold
From mamas_subs_sales
Group By sub_category
Order By Subs_Sold DESC;

-- Top 5 Best Sellers by Revenue, Total Quantity and Total Orders: Bar Chart
-- Identify the top 5 best-selling Subs based on Revenue, Total Quantity, Total Orders

-- Top 5 in Total Revenue Made
Select TOP 5 sub_name, Cast(sum(total_price)as Decimal(10,2)) as Total_Revenue
From mamas_subs_sales
Group By sub_name
ORDER BY Total_Revenue DESC;
-- Top 5 in Total Quantity Sold
Select TOP 5 sub_name, sum(quantity) as Total_Quantity
From mamas_subs_sales
Group By sub_name
ORDER BY Total_Quantity DESC;
-- Top 5 Ordered Subs
Select TOP 5 sub_name, count(Distinct order_id) as Total_Orders
From mamas_subs_sales
Group By sub_name
ORDER BY Total_Orders DESC;


-- Bottom 5 worst  Sellers by Revenue, Total Quantity and Total Orders: Bar Chart
-- Identify the Bottom 5 worst-selling Subs based on Revenue, Total Quantity, Total Orders

-- Bottom 5 in Total Revenue Made
Select TOP 5 sub_name, Cast(sum(total_price)as Decimal(10,2)) as Total_Revenue
From mamas_subs_sales
Group By sub_name
ORDER BY Total_Revenue ASC;
-- Bottom 5 in Total Quantity Sold
Select TOP 5 sub_name, sum(quantity) as Total_Quantity
From mamas_subs_sales
Group By sub_name
ORDER BY Total_Quantity ASC;
-- Bottom 5 Ordered Subs
Select TOP 5 sub_name, count(Distinct order_id) as Total_Orders
From mamas_subs_sales
Group By sub_name
ORDER BY Total_Orders ASC;
-- Cannot switch Top in select with bottom, instead switch order by from DESC to ASC - Smallest Value to Largest