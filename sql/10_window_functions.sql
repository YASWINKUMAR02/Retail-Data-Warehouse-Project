-- Running Total

SELECT
date_key,
sales,
SUM(sales) OVER(ORDER BY date_key) running_total
FROM fact_sales;

-- Rank Products

SELECT
product_key,
SUM(sales) total_sales,
RANK() OVER(ORDER BY SUM(sales) DESC) product_rank
FROM fact_sales
GROUP BY product_key;

-- Dense Rank

SELECT
product_key,
SUM(sales) total_sales,
DENSE_RANK() OVER(ORDER BY SUM(sales) DESC) 'dense_rank'
FROM fact_sales
GROUP BY product_key;

-- Row Number

SELECT
customer_key,
sales,
ROW_NUMBER() OVER(ORDER BY sales DESC) row_num
FROM fact_sales;