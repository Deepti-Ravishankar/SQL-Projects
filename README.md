# Retail Sales Analysis using SQL

## Project Overview
This project analyzes retail sales data using **SQL** to practice core data analysis skills such as data cleaning, aggregation, and exploratory querying. The analysis is performed on a single fact table `retail_sales` that captures transaction-level information including customer demographics, product categories, and sales metrics.

The goal is to answer common business questions for a retail store, such as daily sales, category performance, high-value customers, and time-based sales patterns.

## Database & Table Schema

```sql
CREATE DATABASE sql_project_p1;
USE sql_project_p1;

CREATE TABLE retail_sales (
    transactions_id   INT PRIMARY KEY,
    sale_date         DATE,
    sale_time         TIME,
    customer_id       INT,
    gender            VARCHAR(10),
    age               INT,
    category          VARCHAR(20),
    quantiy           INT,
    price_per_unit    FLOAT,
    cogs              FLOAT,
    total_sale        FLOAT
);
```

Key fields:
- `transactions_id`: Unique transaction identifier  
- `sale_date`, `sale_time`: Date and time of sale  
- `customer_id`, `gender`, `age`: Customer information  
- `category`: Product category (e.g., Clothing, Beauty)  
- `quantiy`: Units sold  
- `price_per_unit`, `cogs`, `total_sale`: Revenue and cost metrics  

> Note: The column name is `quantiy` (typo preserved intentionally to match the dataset and code).

## Data Cleaning & Exploration

Initial checks focus on understanding the volume and quality of the data:

- Count total records:
  ```sql
  SELECT COUNT(*) AS total_rows
  FROM retail_sales;
  ```
- Check for null values across key fields:
  ```sql
  SELECT *
  FROM retail_sales
  WHERE
      transactions_id IS NULL OR
      sale_date       IS NULL OR
      sale_time       IS NULL OR
      gender          IS NULL OR
      category        IS NULL OR
      cogs            IS NULL OR
      quantiy         IS NULL OR
      total_sale      IS NULL OR
      customer_id     IS NULL OR
      price_per_unit  IS NULL;
  ```
- (Optional) Delete records with missing critical data using the same condition.

Basic exploration:
- Total number of sales (rows).  
- Number of unique customers:
  ```sql
  SELECT COUNT(DISTINCT customer_id) AS unique_customers
  FROM retail_sales;
  ```
- List of distinct product categories:
  ```sql
  SELECT DISTINCT category
  FROM retail_sales;
  ```

## Business Questions & Analysis

The project answers multiple business-oriented questions using SQL queries.

### 1. Sales on a Specific Date
Retrieve all sales made on `2022-11-05`:
```sql
SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';
```

### 2. High-Quantity Clothing Sales in November 2022
Filter Clothing transactions with quantity > 4 in November 2022:
```sql
SELECT *
FROM retail_sales
WHERE
    category = 'clothing'
    AND quantiy > 4
    AND TO_CHAR(sale_date, 'YYYY-MM') = '2022-11';
```

### 3. Total Sales by Category
Compute total revenue and order count per category:
```sql
SELECT
    category,
    SUM(total_sale) AS total_sales,
    COUNT(*)        AS total_orders
FROM retail_sales
GROUP BY category;
```

### 4. Average Age of Beauty Customers
Find average customer age for the Beauty category:
```sql
SELECT ROUND(AVG(age)) AS avg_age_beauty
FROM retail_sales
WHERE category = 'Beauty';
```

### 5. High-Value Transactions
List transactions where `total_sale` exceeds 1000:
```sql
SELECT *
FROM retail_sales
WHERE total_sale > 1000;
```

### 6. Transactions by Gender and Category
Count transactions by gender within each category:
```sql
SELECT
    gender,
    category,
    COUNT(transactions_id) AS total_transactions
FROM retail_sales
GROUP BY gender, category;
```

### 7. Monthly Average Sales & Best Month per Year
Calculate average sale per month and identify best selling month in each year (conceptually; your current script computes monthly averages and can be extended with window functions for ranking):

```sql
SELECT
    TO_CHAR(sale_date, 'YYYY-MM') AS year_month,
    AVG(total_sale)               AS avg_monthly_sale
FROM retail_sales
GROUP BY TO_CHAR(sale_date, 'YYYY-MM')
ORDER BY avg_monthly_sale DESC;
```

(You can enhance this with window functions to rank months within each year.)

### 8. Top 5 Customers by Sales
Identify top customers by total sales:
```sql
SELECT
    customer_id,
    SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;
```

### 9. Unique Customers per Category
Count distinct customers purchasing from each category:
```sql
SELECT
    category,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales
GROUP BY category;
```

### 10. Sales by Time-of-Day Shift
Classify sales into Morning, Afternoon, and Evening shifts:

```sql
WITH hourly_sale AS (
    SELECT
        *,
        CASE
            WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
            WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
            ELSE 'Evening'
        END AS shift
    FROM retail_sales
)
SELECT
    shift,
    COUNT(*) AS total_orders
FROM hourly_sale
GROUP BY shift;
```

This helps understand when customers are most active across the day.

## Skills Demonstrated

This project highlights:

- Database and table design for transactional retail data.  
- Data quality checks and handling of null values.  
- Use of aggregation (`SUM`, `AVG`, `COUNT`), grouping, and filtering.  
- Time-based analysis using dates, months, and time-of-day segmentation.  
- Customer and category-level performance analysis.  

It is a compact yet complete **SQL data analysis** project suitable for a data analyst or data science portfolio.

## How to Run

1. Create the database and table using the provided SQL script.  
2. Load the dataset into the `retail_sales` table (e.g., via your SQL client’s import tools).  
3. Execute the analysis queries in your SQL environment (MySQL / PostgreSQL / other supported RDBMS).  
4. Review results to interpret customer behavior, category performance, and sales trends.

***
