
USE olist_ecommerce;

-- 1. Calculate total delivered sales revenue
SELECT ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items AS oi
INNER JOIN orders AS o
ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';

-- 2. Calculate total delivered orders
SELECT COUNT(*) AS total_delivered_orders
FROM orders
WHERE order_status = 'delivered';

-- 3. Calculate average order value
SELECT ROUND(
    SUM(oi.price) / COUNT(DISTINCT o.order_id),
    2
) AS average_order_value
FROM order_items AS oi
INNER JOIN orders AS o
ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';

-- 4. Monthly revenue analysis
SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS sales_month,
    ROUND(SUM(oi.price), 2) AS monthly_revenue
FROM order_items AS oi
INNER JOIN orders AS o
ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY sales_month
ORDER BY sales_month ASC;

-- Top 5 revenue-generating months
SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS sales_month,
    ROUND(SUM(oi.price), 2) AS monthly_revenue
FROM order_items AS oi
INNER JOIN orders AS o
ON oi.order_id = o.order_id
where o.order_status = 'delivered'
group by sales_month
order by monthly_revenue desc
limit 5;

-- 6. Monthly revenue, order volume and AOV
SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS sales_month,
    ROUND(SUM(oi.price), 2) AS monthly_revenue,
    COUNT(DISTINCT o.order_id) AS monthly_orders,
    ROUND(SUM(oi.price) / COUNT(DISTINCT o.order_id), 2) AS average_order_value
FROM order_items AS oi
INNER JOIN orders AS o
ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY sales_month
ORDER BY sales_month ASC;

-- 7. Compare monthly revenue with previous month
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS sales_month,
        ROUND(SUM(oi.price), 2) AS monthly_revenue
    FROM order_items AS oi
    INNER JOIN orders AS o
    ON oi.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY sales_month
)
SELECT
    sales_month,
    monthly_revenue,
    LAG(monthly_revenue) OVER (ORDER BY sales_month) AS previous_revenue
FROM monthly_sales
ORDER BY sales_month;

-- 8. Month-over-month revenue growth
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS sales_month,
        ROUND(SUM(oi.price), 2) AS monthly_revenue
    FROM order_items AS oi
    INNER JOIN orders AS o
    ON oi.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY sales_month
),
revenue_comparison AS (
    SELECT
        sales_month,
        monthly_revenue,
        LAG(sales_month) OVER (ORDER BY sales_month) AS previous_month,
        LAG(monthly_revenue) OVER (ORDER BY sales_month) AS previous_revenue
    FROM monthly_sales
)
SELECT
    sales_month,
    monthly_revenue,
    previous_revenue,
    CASE
        WHEN PERIOD_DIFF(
            REPLACE(sales_month, '-', ''),
            REPLACE(previous_month, '-', '')
        ) = 1
        THEN ROUND(
            (monthly_revenue - previous_revenue)
            / NULLIF(previous_revenue, 0) * 100, 2
        )
        ELSE NULL
    END AS mom_growth_percentage
FROM revenue_comparison
ORDER BY sales_month;