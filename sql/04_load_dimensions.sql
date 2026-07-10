USE retail_dwh;

INSERT INTO dim_customer (customer_id, customer_name, segment)
SELECT DISTINCT
`Customer ID`,
`Customer Name`,
Segment
FROM retail_staging.stg_orders;

INSERT INTO dim_product (product_id, category, sub_category, product_name)
SELECT
`Product ID`,
MIN(Category),
MIN(`Sub-Category`),
MIN(`Product Name`)
FROM retail_staging.stg_orders
GROUP BY `Product ID`;

INSERT INTO dim_region (country, state, city, region, postal_code)
SELECT DISTINCT
Country,
State,
City,
Region,
`Postal Code`
FROM retail_staging.stg_orders;

INSERT INTO dim_date
(date_key, full_date, day, month, month_name, quarter, year)
SELECT DISTINCT
DATE_FORMAT(STR_TO_DATE(`Order Date`,'%m/%d/%Y'),'%Y%m%d'),
STR_TO_DATE(`Order Date`,'%m/%d/%Y'),
DAY(STR_TO_DATE(`Order Date`,'%m/%d/%Y')),
MONTH(STR_TO_DATE(`Order Date`,'%m/%d/%Y')),
MONTHNAME(STR_TO_DATE(`Order Date`,'%m/%d/%Y')),
QUARTER(STR_TO_DATE(`Order Date`,'%m/%d/%Y')),
YEAR(STR_TO_DATE(`Order Date`,'%m/%d/%Y'))
FROM retail_staging.stg_orders;