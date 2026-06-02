/*
============================================
PROJECT: Olist E-Commerce SQL Analysis
AUTHOR: Manasa
DATE: June 2026
TOOL: SQL Server Management Studio (T-SQL)
============================================
*/


CREATE DATABASE OlistEcommerce
USE OlistEcommerce

SELECT TOP 5 * FROM olist_customers_dataset;
SELECT TOP 5 * FROM olist_orders_dataset;
SELECT TOP 5 * FROM olist_order_items_dataset;
SELECT TOP 5 * FROM olist_products_dataset;
SELECT TOP 5 * FROM olist_order_payments_dataset;
SELECT TOP 5 * FROM olist_sellers_dataset;


-- Check total rows in each table
SELECT COUNT(*) AS customers FROM olist_customers_dataset;
SELECT COUNT(*) AS orders FROM olist_orders_dataset;
SELECT COUNT(*) AS order_items FROM olist_order_items_dataset;
SELECT COUNT(*) AS products FROM olist_products_dataset;
SELECT COUNT(*) AS payments FROM olist_order_payments_dataset;


/*
--------------------------
PROBLEM STATEMENT 1
Total Revenue Generated
--------------------------
*/

Select
	round(sum(olist_order_payments_dataset.payment_value),2) as total_revenue
From olist_order_payments_dataset


/*
--------------------------
PROBLEM STATEMENT 2
Revenue by payment type along with total transactions
--------------------------
*/

Select
	payment_type,
	round(sum(olist_order_payments_dataset.payment_value),2) as total_revenue
From olist_order_payments_dataset
group by payment_type;


/*
--------------------------
PROBLEM STATEMENT 3
Total number of orders by status
--------------------------
*/

Select
	order_status,
	count(*) as total_orders
From olist_orders_dataset
group by order_status;


/*
--------------------------
PROBLEM STATEMENT 4
Top 5 product categories by total revenue
--------------------------
*/

SELECT top 5
    p.product_category_name,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM olist_order_items_dataset oi
JOIN olist_products_dataset p 
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_revenue DESC;


/*
--------------------------
PROBLEM STATEMENT 5
Average delivery days across all orders
--------------------------
*/

Select
	round(avg(datediff(day, replace(order_purchase_timestamp,'T',''),replace(order_delivered_customer_date,'T',''))),2) as avg_delivery_time
From olist_orders_dataset
Where order_purchase_timestamp is not null
and order_delivered_customer_date is not null;


/*
--------------------------
PROBLEM STATEMENT 6
Total orders per month grouped by year
--------------------------
*/

Select
	DATEPART(year, convert(datetime, order_purchase_timestamp)) as year,
	DATEPART(month,convert(datetime, order_purchase_timestamp)) as month,
	count(order_id) as total_orders,
	sum(count(order_id)) over(partition by DATEPART(year, convert(datetime, order_purchase_timestamp))) as total_orders_year 
from olist_orders_dataset
group by DATEPART(year, convert(datetime,order_purchase_timestamp)),
	DATEPART(month, convert(datetime,order_purchase_timestamp))
order by year, month;


/*
--------------------------
PROBLEM STATEMENT 7
Top 5 customers by total spending along with their state
--------------------------
*/

Select top 5 
	c.customer_id,
	c.customer_state,
	round(sum(oi.price),2) as total_revenue
from olist_customers_dataset c
join olist_orders_dataset o
	on c.customer_id = o.customer_id
join olist_order_items_dataset oi
	on o.order_id = oi.order_id
group by c.customer_id, c.customer_state
order by total_revenue desc;


/*
--------------------------
PROBLEM STATEMENT 8
Top 10 sellers by total revenue along with their state
--------------------------
*/

Select top 10
	s.seller_id,
	s.seller_state,
	round(sum(price),2) as total_revenue
from olist_sellers_dataset s
join olist_order_items_dataset oi
	on s.seller_id = oi.seller_id
group by s.seller_id, s.seller_state
order by total_revenue desc;


/*
--------------------------
PROBLEM STATEMENT 9
Average delivery days per year
--------------------------
*/

Select
	Datepart(year, order_purchase_timestamp) as year,
	avg(datediff(day,order_purchase_timestamp, order_delivered_customer_date)) as avg_delivery_date
From olist_orders_dataset
Where order_purchase_timestamp is not null
and order_delivered_customer_date is not null
group by DATEPART(year, order_purchase_timestamp)
order by year;


/*
--------------------------
PROBLEM STATEMENT 10
Top 5 product categories by average order value
--------------------------
*/

Select top 5
	product_category_name,
	round(avg(price),2) as avg_order_value
from olist_products_dataset p
join olist_order_items_dataset oi
	on p.product_id = oi.product_id
group by product_category_name
order by avg_order_value desc;


/*
--------------------------
PROBLEM STATEMENT 11
Rank all sellers based on total revenue using window functions
--------------------------
*/

Select
	s.seller_id,
	s.seller_state,
	round(sum(price),2) as total_revenue,
	rank() over(order by sum(price) desc) as rank
From olist_order_items_dataset as oi
join olist_sellers_dataset as s
	on oi.seller_id = s.seller_id
group by s.seller_id,s.seller_state;


/*
--------------------------
PROBLEM STATEMENT 12
Find customers who spent above average using CTE
--------------------------
*/

With avg_value as (
Select
	round(avg(payment_value),2) as avg_payment_value
from olist_order_payments_dataset
),
total as (
Select
	c.customer_id,
	c.customer_state,
	round(sum(payment_value),2) as total_payment_value
from olist_customers_dataset c
join olist_orders_dataset o
	on c.customer_id = o.customer_id
join olist_order_payments_dataset p
	on o.order_id = p.order_id
group by c.customer_id, c.customer_state
)
Select
	customer_id,
	customer_state,
	total_payment_value
From total t
cross join avg_value a
where total_payment_value>avg_payment_value
order by total_payment_value desc;


/*
--------------------------
PROBLEM STATEMENT 13
Find orders with payment value above average using Subquery
--------------------------
*/

Select
	order_id,
	payment_type,
	round(sum(payment_value),2) as total_payment_value
from olist_order_payments_dataset
group by order_id, payment_type
having round(sum(payment_value),2)>(
Select
	avg(payment_value) as avg_value
from olist_order_payments_dataset
)
order by total_payment_value desc;


/*
--------------------------
PROBLEM STATEMENT 14
Categorize orders into High, Medium and Low value segments using CASE WHEN
--------------------------
*/

Select
	order_id,
	round(payment_value,2),
	case 
	when payment_value>500 then 'High Value'
	when payment_value between 200 and 500 then 'Medium Value'
	else 'Low Value'
	end as payment_segment
from olist_order_payments_dataset
order by payment_value desc;


/*
--------------------------
PROBLEM STATEMENT 15
Compare monthly orders with previous month using LAG window function
--------------------------
*/

Select
	datepart(year,order_purchase_timestamp) as year,
	datepart(month,order_purchase_timestamp) as month,
	count(order_id) as total_orders,
	lag(count(order_id)) over (
		partition by datepart(year,order_purchase_timestamp) 
		order by datepart(month,order_purchase_timestamp)
	) as previous_month_orders
from olist_orders_dataset
group by datepart(year,order_purchase_timestamp),
		 datepart(month,order_purchase_timestamp)
order by year, month asc;

--There are missing months in the data, so we need to fill those
--November 2016 had zero orders — business may not have launched fully until late 2016

/*
Total revenue — ₹1,60,08,872
Credit card dominates in revenue
Most of the orders were delivered successfully
Health & Beauty is top revenue category
Average delivery time is 12 days
2018 had the most orders
São Paulo dominates — most top sellers are from SP
Home appliances have highest average order value
Business grew from 4 orders in Sept 2016 to thousands by 2017
November 2016 had zero orders — early stage business
*/
