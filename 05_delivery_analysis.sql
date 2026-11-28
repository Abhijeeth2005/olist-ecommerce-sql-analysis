use olist_ecommerce

-- 1. Average delivery duration

SELECT
    COUNT(*) AS total_valid_orders,
    ROUND(AVG(DATEDIFF(
        order_delivered_customer_date,
        order_purchase_timestamp
    )), 2) AS average_delivery_days
FROM orders
WHERE order_status = 'delivered'
AND NULLIF(TRIM(order_delivered_customer_date), '') IS NOT NULL
AND order_delivered_customer_date >= order_purchase_timestamp;

-- 2. On-time and late delivery counts

SELECT
    CASE
        WHEN DATE(order_delivered_customer_date)
             <= DATE(order_estimated_delivery_date)
        THEN 'On Time'
        ELSE 'Late'
    END AS delivery_status,
    COUNT(*) AS total_orders
FROM orders
WHERE order_status = 'delivered'
AND NULLIF(TRIM(order_delivered_customer_date), '') IS NOT NULL
AND NULLIF(TRIM(order_estimated_delivery_date), '') IS NOT NULL
AND order_delivered_customer_date >= order_purchase_timestamp
GROUP BY delivery_status
ORDER BY total_orders DESC;

-- 3. Late delivery percentage

SELECT
    COUNT(*) AS total_orders,

    COUNT(CASE
        WHEN DATE(order_delivered_customer_date)
             > DATE(order_estimated_delivery_date)
        THEN 1
    END) AS late_orders,

    ROUND(
        COUNT(CASE
            WHEN DATE(order_delivered_customer_date)
                 > DATE(order_estimated_delivery_date)
            THEN 1
        END) / COUNT(*) * 100,
        2
    ) AS late_delivery_percentage

FROM orders
WHERE order_status = 'delivered'
AND NULLIF(TRIM(order_delivered_customer_date), '') IS NOT NULL
AND NULLIF(TRIM(order_estimated_delivery_date), '') IS NOT NULL
AND order_delivered_customer_date >= order_purchase_timestamp;


-- 4. Impact of delivery delays on customer ratings

WITH order_ratings AS (
    SELECT
        order_id,
        AVG(review_score) AS average_review_score
    FROM order_reviews_clean
    GROUP BY order_id
)
SELECT
    CASE
        WHEN DATE(o.order_delivered_customer_date)
             <= DATE(o.order_estimated_delivery_date)
        THEN 'On Time'
        ELSE 'Late'
    END AS delivery_status,
    COUNT(*) AS total_reviewed_orders,
    ROUND(AVG(r.average_review_score), 2) AS average_rating
FROM orders AS o
INNER JOIN order_ratings AS r
ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
AND NULLIF(TRIM(o.order_delivered_customer_date), '') IS NOT NULL
AND NULLIF(TRIM(o.order_estimated_delivery_date), '') IS NOT NULL
AND o.order_delivered_customer_date >= o.order_purchase_timestamp
GROUP BY delivery_status;

-- 5. Delivery performance by customer state

SELECT
    c.customer_state,
    COUNT(*) AS total_orders,

    ROUND(AVG(DATEDIFF(
        o.order_delivered_customer_date,
        o.order_purchase_timestamp
    )), 2) AS average_delivery_days,

    COUNT(CASE
        WHEN DATE(o.order_delivered_customer_date)
             > DATE(o.order_estimated_delivery_date)
        THEN 1
    END) AS late_orders,

    ROUND(
        COUNT(CASE
            WHEN DATE(o.order_delivered_customer_date)
                 > DATE(o.order_estimated_delivery_date)
            THEN 1
        END) / COUNT(*) * 100,
        2
    ) AS late_delivery_percentage

FROM orders AS o
INNER JOIN customers AS c
ON o.customer_id = c.customer_id

WHERE o.order_status = 'delivered'
AND NULLIF(TRIM(o.order_delivered_customer_date), '') IS NOT NULL
AND NULLIF(TRIM(o.order_estimated_delivery_date), '') IS NOT NULL
AND o.order_delivered_customer_date >= o.order_purchase_timestamp

GROUP BY c.customer_state
ORDER BY late_delivery_percentage DESC;

-- 6. Delivery performance by product category

WITH order_categories AS (
    SELECT DISTINCT
        o.order_id,
        COALESCE(ct.product_category_name_english,
                 p.product_category_name) AS product_category,
        o.order_purchase_timestamp,
        o.order_delivered_customer_date,
        o.order_estimated_delivery_date
    FROM orders AS o
    INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
    INNER JOIN products_clean AS p
    ON oi.product_id = p.product_id
    LEFT JOIN category_translation AS ct
    ON p.product_category_name = ct.product_category_name
    WHERE o.order_status = 'delivered'
    AND NULLIF(TRIM(o.order_delivered_customer_date), '') IS NOT NULL
    AND NULLIF(TRIM(o.order_estimated_delivery_date), '') IS NOT NULL
    AND o.order_delivered_customer_date >= o.order_purchase_timestamp
)
SELECT
    product_category,
    COUNT(*) AS total_orders,

    ROUND(AVG(DATEDIFF(
        order_delivered_customer_date,
        order_purchase_timestamp
    )), 2) AS average_delivery_days,

    COUNT(CASE
        WHEN DATE(order_delivered_customer_date)
             > DATE(order_estimated_delivery_date)
        THEN 1
    END) AS late_orders,

    ROUND(
        COUNT(CASE
            WHEN DATE(order_delivered_customer_date)
                 > DATE(order_estimated_delivery_date)
            THEN 1
        END) / COUNT(*) * 100,
        2
    ) AS late_delivery_percentage

FROM order_categories
GROUP BY product_category
HAVING COUNT(*) >= 100
ORDER BY late_delivery_percentage DESC;

/*
DELIVERY AND CUSTOMER SATISFACTION - KEY FINDINGS

1. Average delivery duration is 12.50 calendar days.

2. Out of 96,470 valid delivered orders:
   - 89,936 were delivered on time.
   - 6,534 were delivered late.

3. The overall late delivery rate is 6.77%.

4. On-time deliveries received an average rating
   of 4.29, compared to 2.27 for late deliveries.

5. Alagoas recorded the highest late delivery
   rate at 21.41%.

6. Sao Paulo and Rio de Janeiro together account
   for approximately 50.73% of all late deliveries.

7. Audio recorded the highest category-level
   late delivery rate at 11.78%.

8. Office Furniture recorded an average delivery
   duration of 20.59 days and a customer rating
   of 3.64.

BUSINESS RECOMMENDATIONS:

- Improve logistics performance in high-volume states.
- Investigate delivery issues in Audio and Furniture.
- Introduce proactive delivery delay notifications.
- Monitor seller dispatch and carrier performance.
- Track delivery performance alongside customer ratings.

LIMITATIONS:

- Eight delivered orders with missing delivery dates
  were excluded from delivery calculations.
- Category comparisons require at least 100 orders.
- Orders may belong to multiple product categories.
- Delivery delays and ratings show an association,
  not necessarily causation.
*/
