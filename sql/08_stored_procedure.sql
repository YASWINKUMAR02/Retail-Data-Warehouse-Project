DELIMITER $$

CREATE PROCEDURE refresh_fact_sales()
BEGIN

DELETE FROM fact_sales;

INSERT INTO fact_sales
(order_id, customer_key, product_key, region_key, date_key, sales, quantity, discount, profit)

SELECT
s.`Order ID`,
c.customer_key,
p.product_key,
r.region_key,
DATE_FORMAT(STR_TO_DATE(s.`Order Date`,'%m/%d/%Y'),'%Y%m%d'),
s.Sales,
s.Quantity,
s.Discount,
s.Profit

FROM retail_staging.stg_orders s
JOIN dim_customer c
ON s.`Customer ID`=c.customer_id
JOIN dim_product p
ON s.`Product ID`=p.product_id
JOIN dim_region r
ON s.Country=r.country
AND s.State=r.state
AND s.City=r.city;

END $$

DELIMITER ;