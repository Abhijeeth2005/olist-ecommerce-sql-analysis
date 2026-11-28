USE olist_ecommerce;

-- 1. Calculate total unique purchasing customers

select count(distinct c.customer_unique_id) as total_unique_customers
from orders as o
inner join  customers as c
on o.customer_id = c.customer_id
where o.order_status = 'delivered';

-- 2. Identify repeat customers
SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS number_of_orders
FROM orders AS o
INNER JOIN customers AS c
ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_unique_id
HAVING number_of_orders > 1
ORDER BY number_of_orders DESC;

-- 3 — Count total repeat customers
WITH repeat_customers AS (
    SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS number_of_orders
FROM orders AS o
INNER JOIN customers AS c
ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_unique_id
HAVING number_of_orders > 1
)
SELECT COUNT(*) AS total_repeat_customers
FROM repeat_customers;

-- 4. Calculate repeat purchase rate

WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS number_of_orders
    FROM orders AS o
    INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT
    COUNT(*) AS total_unique_customers,

    COUNT(CASE WHEN number_of_orders > 1 THEN 1 END)
        AS total_repeat_customers,

    ROUND(
        COUNT(CASE WHEN number_of_orders > 1 THEN 1 END)
        / NULLIF(COUNT(*), 0) * 100, 2
    ) AS repeat_purchase_rate

FROM customer_orders;

-- 5. Top 10 highest-spending customers

SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_spendings
FROM orders AS o
INNER JOIN customers AS c
ON o.customer_id = c.customer_id
INNER JOIN order_items AS oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_unique_id
ORDER BY total_spendings DESC
LIMIT 10;

-- 6. Revenue contribution by customer type

WITH customer_summary AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(oi.price) AS total_spendings
    FROM orders AS o
    INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
    INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT
    CASE
        WHEN total_orders > 1 THEN 'Repeat'
        ELSE 'One-time'
    END AS customer_type,
    COUNT(*) AS total_customers,
    ROUND(SUM(total_spendings), 2) AS total_revenue
FROM customer_summary
GROUP BY customer_type;

-- FINAL CUSTOMER ANALYSIS FINDINGS
-- Total unique customers: 93,358
-- One-time customers: 90,557
-- Repeat customers: 2,801
-- Repeat purchase rate: 3.00%
-- One-time customer revenue: BRL 12,493,089.36
-- Repeat customer revenue: BRL 728,408.75
-- Repeat customer revenue contribution: 5.51%
-- Average repeat customer spending is 1.88 times
-- higher than one-time customer spending.

-- BUSINESS RECOMMENDATION:
-- Test targeted retention campaigns, loyalty programs
-- and personalized offers to encourage repeat purchases.