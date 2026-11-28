USE olist_ecommerce;

-- 1. Top 10 product categories by revenue


SELECT
    COALESCE(ct.product_category_name_english,
             p.product_category_name) AS product_category,
    ROUND(SUM(oi.price), 2) AS product_revenue
FROM orders AS o
INNER JOIN order_items AS oi
ON o.order_id = oi.order_id
INNER JOIN products_clean AS p
ON oi.product_id = p.product_id
LEFT JOIN category_translation AS ct
ON p.product_category_name = ct.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY product_category
ORDER BY product_revenue DESC
LIMIT 10;

-- 2. Top 10 product categories by units sold
select
   coalesce(ct.product_category_name_english,
			p.product_category_name) as product_category,
	count(oi.order_item_id) as total_units_sold
from orders as o
inner join order_items as oi
on o.order_id = oi.order_id
inner join products_clean as p
on oi.product_id = p.product_id
left join category_translation as ct
on p.product_category_name = ct.product_category_name
where o.order_status = 'delivered'
group by product_category 
order by total_units_sold desc
limit 10;

-- 3. Top 10 categories by average selling price
select
   coalesce(ct.product_category_name_english,
			p.product_category_name) as product_category,
	round(avg(oi.price), 2) as average_selling_price
from orders as o
inner join order_items as oi
on o.order_id = oi.order_id
inner join products_clean as p
on oi.product_id = p.product_id
left join category_translation as ct
on p.product_category_name = ct.product_category_name
where o.order_status = 'delivered'
group by product_category 
order by average_selling_price desc
limit 10;

-- 4. Revenue contribution percentage by category

WITH category_revenue AS (
    SELECT
    COALESCE(ct.product_category_name_english,
             p.product_category_name) AS product_category,
    ROUND(SUM(oi.price), 2) AS product_revenue
FROM orders AS o
INNER JOIN order_items AS oi
ON o.order_id = oi.order_id
INNER JOIN products_clean AS p
ON oi.product_id = p.product_id
LEFT JOIN category_translation AS ct
ON p.product_category_name = ct.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY product_category
)
SELECT
    product_category,
    ROUND(product_revenue, 2) AS product_revenue,
    ROUND(SUM(product_revenue) OVER (), 2) AS total_revenue,
    ROUND(
        product_revenue / SUM(product_revenue) OVER () * 100,
        2
    ) AS revenue_percentage

FROM category_revenue
ORDER BY product_revenue DESC;

-- 5. Top 10 individual products by revenue

SELECT
oi.product_id,
COALESCE(ct.product_category_name_english,
         p.product_category_name) AS product_category,
COUNT(oi.order_item_id) AS units_sold,
ROUND(SUM(oi.price), 2) AS total_revenue
FROM orders AS o
inner join order_items as oi
on o.order_id = oi.order_id
inner join products_clean as p
on oi.product_id = p.product_id
left join category_translation as ct
on p.product_category_name = ct.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY oi.product_id, product_category
ORDER BY total_revenue DESC
LIMIT 10;

-- 6. Customer ratings by product category

WITH order_ratings AS (
    SELECT
        order_id,
        AVG(review_score) AS average_review_score
    FROM order_reviews_clean
    GROUP BY order_id
),
order_categories AS (
    SELECT DISTINCT
        o.order_id,
        COALESCE(ct.product_category_name_english,
                 p.product_category_name) AS product_category
    FROM orders AS o
    INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
    INNER JOIN products_clean AS p
    ON oi.product_id = p.product_id
    LEFT JOIN category_translation AS ct
    ON p.product_category_name = ct.product_category_name
    WHERE o.order_status = 'delivered'
)
SELECT
    oc.product_category,
    COUNT(*) AS total_reviewed_orders,
    ROUND(AVG(r.average_review_score), 2) AS average_rating
FROM order_categories AS oc
INNER JOIN order_ratings AS r
ON oc.order_id = r.order_id
GROUP BY oc.product_category
HAVING COUNT(*) >= 100
ORDER BY average_rating ASC;

/*
PRODUCT AND CATEGORY ANALYSIS - KEY FINDINGS

1. Health and Beauty leads category revenue
   with R$1,233,131.72.

2. Bed Bath Table leads sales volume
   with 10,953 units sold.

3. Computers has the highest average
   selling price of R$1,098.92.

4. The highest-revenue category contributes
   9.33% of total merchandise revenue.

5. The highest-revenue individual product
   generated R$63,560 from 194 units.

6. Office Furniture has the lowest average
   order rating of 3.64 across 1,244 reviewed orders.

7. Books General Interest has the highest
   average order rating of 4.53.

NOTE:
Rating comparisons include delivered orders
and categories with at least 100 reviewed orders.
Ratings represent order-level satisfaction.
*/