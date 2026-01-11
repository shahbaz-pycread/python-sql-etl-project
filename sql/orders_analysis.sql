SELECT
	TOP 10 *
FROM
	df_orders;

-- 1. Find top 10 highest revenue generating products

SELECT 
	TOP 10 
	do.product_id,
	SUM(do.sale_price * do.quantity) total_revenue
FROM 
	df_orders do
GROUP BY
	do.product_id 
ORDER BY
	total_revenue DESC;

-- 2.Find top 5 highest selling products in each region

WITH highest_selling_products AS(
	SELECT
	do.product_id product,
	do.region region,
	SUM(do.sale_price) total_selling_price,
	DENSE_RANK()OVER(PARTITION BY do.region ORDER BY SUM(do.sale_price) DESC) rk
FROM
	df_orders do
GROUP BY
	do.product_id,
	do.region
)
SELECT
	product,
	region,
	total_selling_price
FROM
	highest_selling_products
WHERE
	rk <= 5;

-- 3.Find month-over-month growth comparison for 2022 and 2023 sales. eg: Jan 2022 vs Jan 2023

WITH total_sales AS(
	SELECT
	year(do.order_date) order_year,
	month(do.order_date) order_month,
	SUM(do.sale_price) total_sale_price
FROM
	df_orders do
GROUP BY
	year(do.order_date),
	month(do.order_date)

)
SELECT
	order_month,
	SUM(CASE WHEN order_year = 2022 THEN total_sale_price ELSE 0 END) AS sales_2022,
	SUM(CASE WHEN order_year = 2023 THEN total_sale_price ELSE 0 END) AS sales_2023
FROM
	total_sales
GROUP BY
	order_month
ORDER BY 
	order_month;
-- 4.For each category, which month had highest sales

WITH month_highest_sales AS(
	SELECT
		do.category category,
		FORMAT(do.order_date,'yyyy-MM') order_year_month,
		SUM(do.sale_price) total_sale_price,
		DENSE_RANK()OVER(PARTITION BY do.category ORDER BY SUM(do.sale_price) DESC) rk
	FROM
		df_orders do
	GROUP BY
		do.category,
		FORMAT(do.order_date,'yyyy-MM')
)
SELECT
	category,
	order_year_month,
	total_sale_price
FROM
	month_highest_sales
WHERE
	rk = 1;

-- 5.Which sub category had highest growth by profit in 2023 compare to 2022

WITH total_sales AS(
	SELECT
	do.sub_category sub_category,
	year(do.order_date) order_year,
	SUM(do.sale_price) total_sale_price
FROM
	df_orders do
GROUP BY
	do.sub_category,
	year(do.order_date)
),
total_sales_by_year AS(
SELECT
	sub_category,
	SUM(CASE WHEN order_year = 2022 THEN total_sale_price ELSE 0 END) AS sales_2022,
	SUM(CASE WHEN order_year = 2023 THEN total_sale_price ELSE 0 END) AS sales_2023
FROM
	total_sales
GROUP BY
	sub_category
)
SELECT
	TOP 1
	*,
	(sales_2023 - sales_2022) * 100 / sales_2022 growth_percentage
FROM
	total_sales_by_year
ORDER BY
	growth_percentage desc;
