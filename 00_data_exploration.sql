use olist_ecommerce;
show TABLES;
--
DESCRIBE orders;
--
SELECT *
FROM orders
LIMIT 10;
--
SELECT COUNT(*)
FROM orders;
--
SELECT DISTINCT order_status
FROM orders;
--
DESCRIBE customers;
--
SELECT *
FROM customers
LIMIT 10;
--

SELECT COUNT(*) AS total_customer_records
FROM customers;
--

SELECT COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM customers;
--

SELECT
count(distinct customer_city) as total_citys
FROM customers;
--

select customer_state,
count(*) as total_customer_records
from customers
group by customer_state
order by total_customer_records desc
