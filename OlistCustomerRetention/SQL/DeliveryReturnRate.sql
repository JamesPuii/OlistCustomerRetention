WITH customer_orders AS (
    SELECT c.customer_unique_id,
           COUNT(*) AS order_count,
           MIN(o.order_purchase_timestamp) AS first_order_ts
    FROM olist_orders_dataset o
    JOIN olist_customers_dataset c ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
),
first_order AS (
    SELECT co.customer_unique_id,
           co.order_count,
           julianday(o.order_estimated_delivery_date)
             - julianday(o.order_delivered_customer_date) AS days_early
    FROM customer_orders co
    JOIN olist_customers_dataset c
      ON c.customer_unique_id = co.customer_unique_id
    JOIN olist_orders_dataset o
      ON o.customer_id = c.customer_id
     AND o.order_purchase_timestamp = co.first_order_ts
    WHERE o.order_delivered_customer_date IS NOT NULL
)

SELECT
    CASE WHEN days_early <  0 THEN '1. Late'
         WHEN days_early <  8 THEN '2. 0-7 days early'
         WHEN days_early < 15 THEN '3. 8-14 days early'
         ELSE '4. 15+ days early' END AS first_delivery_timing,
    COUNT(*)                                            AS customers,
    SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END)    AS returned,
    ROUND(SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 2)                        AS return_rate_pct
FROM first_order
GROUP BY first_delivery_timing
ORDER BY first_delivery_timing;