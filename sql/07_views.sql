CREATE VIEW vw_customer_360 AS
SELECT
c.customer_id,
c.customer_name,
c.segment,
COUNT(DISTINCT f.order_id) total_orders,
SUM(f.sales) total_sales,
SUM(f.profit) total_profit
FROM fact_sales f
JOIN dim_customer c
ON f.customer_key=c.customer_key
GROUP BY
c.customer_id,
c.customer_name,
c.segment;

CREATE VIEW vw_product_sales AS
SELECT
p.product_id,
p.product_name,
p.category,
p.sub_category,
SUM(f.sales) total_sales,
SUM(f.quantity) total_quantity,
SUM(f.profit) total_profit
FROM fact_sales f
JOIN dim_product p
ON f.product_key=p.product_key
GROUP BY
p.product_id,
p.product_name,
p.category,
p.sub_category;

CREATE VIEW vw_region_sales AS
SELECT
r.region,
r.state,
r.city,
SUM(f.sales) total_sales,
SUM(f.profit) total_profit,
SUM(f.quantity) total_quantity
FROM fact_sales f
JOIN dim_region r
ON f.region_key=r.region_key
GROUP BY
r.region,
r.state,
r.city;