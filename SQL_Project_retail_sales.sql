-- SQL retails sales Analysis - Project 1
Create database sql_projects

-- Create Table retail_sales 
create table retail_sales (
	transactions_id int primary key,	
	sale_date date,
	sale_time time,	
	customer_id int,	
	gender varchar(15),
	age int, 	
	category varchar(25), 	
	quantiy	int,
	price_per_unit float,	
	cogs float,	
	total_sale float
);

-- Show Data
select * from retail_sales
limit 10

-- Checking Nulls
select * from retail_sales
where transactions_id is null
or sale_date is null
or sale_time is null
or customer_id is null
or gender is null
or age is null
or category is null
or quantiy is null
or price_per_unit is null
or cogs is null
or total_sale is null

-- Dropping nulls ( Data Cleaning )
delete from retail_sales
where transactions_id is null
or sale_date is null
or sale_time is null
or customer_id is null
or gender is null
or age is null
or category is null
or quantiy is null
or price_per_unit is null
or cogs is null
or total_sale is null

-- Data Exploration
-- Q. How much orders we got?

select count(*) 
from retail_sales

-- Q. How much customers we have?

select count(distinct customer_id) as total_custumers
from retail_sales

-- Q. How much categories we have?

select count(distinct category) as total_category
from retail_sales

-- Key Problems and Answers

-- Q1. Write a SQL query to retrieve all columns for sales made on '2022-11-05:

select * 
from retail_sales
where sale_date = '2022-11-05'

-- Q2. Write a SQL query to retrieve all transactions where the category is 'Clothing' and 
--	the quantity sold is more than 4 in the month of Nov-2022:

Select * 
from retail_sales 
where category = 'Clothing'
and quantiy >= 4 
and to_char(sale_date, 'yyyy-mm') = '2022-11'

-- Q3. Write a SQL query to calculate the total sales (total_sale) and orders for each category

select category, sum(total_sale) as total_sale, count(*) as total_order
from retail_sales
group by category

-- Q4. Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category

select round(avg(age),2)
from retail_sales
where category = 'Beauty'

-- Q5. Write a SQL query to find all transactions where the total_sale is greater than 1000

select * 
from retail_sales
where total_sale > 1000 

-- Q6. Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category

select gender, category, count(*)
from retail_sales
group by gender, category

-- Q7. Write a SQL query to calculate the average sale for each month. Find out best selling month in each year

select year, month, total_orders
from (
select extract (YEAR from sale_date) as year , 
extract (MONTH from sale_date) as month,
count(*) as total_orders,
rank() over (partition by extract (YEAR from sale_date) order by count(*) desc) as rank
from retail_sales
group by year, month) t 
where rank = 1

-- Q8. Write a SQL query to find the top 5 customers based on the highest total sales

select customer_id, sum(total_sale) as kull_sales
from retail_sales
group by customer_id
order by kull_sales desc
limit 5

-- Q9. Write a SQL query to find the number of unique customers who purchased items from each category

select category,
count(distinct customer_id) as customers
from retail_sales
group by category  

-- Q10. Write a SQL query to create each shift and number of orders 
-- (Example Morning <12, Afternoon Between 12 & 17, Evening >17):

select Shift, count(*)
from (
select sale_time,
	case 
		when extract(hour from sale_time) < 12 then 'Morning' 
		when extract(hour from sale_time) between 12 and 17 then 'Afternoon'
	else 'Evening'
	end as Shift
from retail_sales ) t
group by Shift

-- End Of Project