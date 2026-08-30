WITH customer_orders AS (
    SELECT c.customer_unique_id,
           COUNT(*) AS order_count
    FROM olist_orders_dataset o
    JOIN olist_customers_dataset c ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
)

SELECT
    CASE WHEN order_count = 1 THEN '1 order'
         WHEN order_count = 2 THEN '2 orders'
         WHEN order_count = 3 THEN '3 orders'
         ELSE '4+ orders' END AS order_bucket,
    COUNT(*)                  AS customers,
    SUM(order_count)          AS orders
FROM customer_orders
GROUP BY order_bucket
ORDER BY MIN(order_count);