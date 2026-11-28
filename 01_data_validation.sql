USE olist_ecommerce;

-- 1. Check for duplicate orders
SELECT order_id, COUNT(*) AS occurrences
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 2. Check for missing customer IDs
SELECT COUNT(*) AS missing_customer_ids
FROM orders
WHERE customer_id IS NULL;

-- 
SELECT COUNT(*) AS unmatched_customers
FROM orders AS o
LEFT JOIN customers AS c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;
--
-- 4. Check for unmatched order items
SELECT COUNT(*) AS unmatched_order_items
FROM order_items AS oi
LEFT JOIN orders AS o
ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;
--
-- 5. Check for invalid financial values
SELECT COUNT(*) AS invalid_values
FROM order_items
WHERE price < 0 OR freight_value < 0;
--

-- 6. Check for unmatched product references
SELECT COUNT(*) AS unmatched_products
FROM order_items AS oi
LEFT JOIN products_clean AS p
ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;
--

-- 7. Check for invalid payment values
SELECT COUNT(*) AS invalid_payments
FROM order_payments
WHERE payment_value < 0 OR payment_value is null;

-- 8. Validate payment relationships
select count(*) as unmatched_payments
from order_payments as op
left join orders as o
on op.order_id = o.order_id
where o.order_id is null;

-- 9. Check for invalid review scores
SELECT COUNT(*) AS invalid_reviews
FROM order_reviews_clean
WHERE review_score < 1 OR review_score > 5  OR review_score is null;

-- 10. Check for invalid delivery dates
SELECT COUNT(*) AS invalid_delivery_dates
FROM orders
WHERE order_status = 'delivered'
AND (
    order_delivered_customer_date < order_purchase_timestamp
    OR order_delivered_customer_date IS NULL
);

-- Inspect invalid delivery dates
SELECT
    order_id,
    order_status,
    order_purchase_timestamp,
    order_delivered_customer_date
FROM orders
WHERE order_status = 'delivered'
AND (
    order_delivered_customer_date < order_purchase_timestamp
    OR order_delivered_customer_date IS NULL
);

-- DATA QUALITY FINDINGS
-- 8 delivered orders have missing delivery dates.
-- Affected records represent 0.0083% of delivered orders.
-- Retain these records for sales and customer analysis.
-- Exclude them from delivery duration calculations.
-- Original data remains unchanged.

-- FINAL DATA VALIDATION SUMMARY
-- Total validation checks: 10
-- Checks passed without issues: 9
-- Delivered orders with missing delivery dates: 8
-- Retain affected records for sales and customer analysis.
-- Exclude affected records from delivery duration analysis.
-- Original dataset remains unchanged.