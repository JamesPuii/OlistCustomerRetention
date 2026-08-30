SELECT
    CASE WHEN julianday(order_estimated_delivery_date)
            - julianday(order_delivered_customer_date) < 0 THEN '1. Late'
         ELSE '2. On time' END AS delivery_timing,
    COUNT(*) AS customers,
    SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) AS returned
FROM first_orders
WHERE order_delivered_customer_date IS NOT NULL
GROUP BY delivery_timing;