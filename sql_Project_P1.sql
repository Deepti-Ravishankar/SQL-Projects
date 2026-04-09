-- sql retail sales analysis.
create database sql_project_p1;
use sql_project_p1;

create table retail_sales(transactions_id int primary key,
sale_date date,
sale_time time,
customer_id int,
gender varchar(10),
age int,
category varchar(20),
quantiy int,
price_per_unit float,
cogs float,
total_sale float);

select * from retail_sales;

-- data cleaning
select count(*) from retail_sales;

select * from retail_sales where transactions_id is NULL;
select * from retail_sales where sale_date is NULL;
select * from retail_sales
where
transactions_id is null or
sale_date is null or
sale_time is null or
gender is null or
category is null or
cogs is null or
quantiy is null or
total_sale is null or
customer_id is null or
price_per_unit is null;

-- if null value present delete them with same where condition

-- number of sales
select count(*) as total_sales from retail_sales;

-- number of uniqu customer
select count(distinct customer_id) from retail_sales;
select distinct category from retail_sales;

-- Data analysis

-- My Analysis & Findings
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
select * from retail_sales where sale_date='2022-11-05';

-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022
select * from retail_sales where category='clothing' and quantiy> 4 and to_char(sale_date,'yyyy-mm')='2022-11';

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
select category, sum(total_sale) as total_sales from retail_sales group by category;
select category, sum(total_sale) as total_sales,count(*) as total_orders from retail_sales group by 1 ;

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
select round(avg(age)) from retail_sales where category='Beauty';

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
select * from retail_sales where total_sale>1000;

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
select gender, category, count(transactions_id) from retail_sales group by gender, category;

-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
select to_char(sale_date,'MM'),avg(total_sale) from retail_sales group by total_sale order by avg(total_sale) desc;
select * from retail_sales;
select Count(*) from retail_sales;
select round(avg(total_sale)) from retail_sales;

-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
select customer_id,sum(total_sale) from retail_sales group by customer_id order by sum(total_sale) limit 5;

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
select count(distinct customer_id), category from retail_sales group by category;

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)
WITH hourly_sale
AS
(
SELECT *,
    CASE
        WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END as shift
FROM retail_sales
)
SELECT 
    shift,
    COUNT(*) as total_orders    
FROM hourly_sale
GROUP BY shift
