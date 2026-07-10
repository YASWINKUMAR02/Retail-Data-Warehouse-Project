USE retail_staging;

SELECT COUNT(*) FROM stg_orders;

SELECT *
FROM stg_orders
WHERE `Order ID` IS NULL;

SELECT
SUM(`Order ID` IS NULL) AS order_id_nulls,
SUM(`Customer ID` IS NULL) AS customer_id_nulls,
SUM(`Product ID` IS NULL) AS product_id_nulls,
SUM(Sales IS NULL) AS sales_nulls
FROM stg_orders;

SELECT
MIN(Sales),
MAX(Sales),
AVG(Sales)
FROM stg_orders;