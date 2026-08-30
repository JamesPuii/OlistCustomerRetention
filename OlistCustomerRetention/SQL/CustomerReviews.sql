SELECT r.review_score,
       COUNT(*) AS customers,
       SUM(CASE WHEN f.order_count > 1 THEN 1 ELSE 0 END) AS returned
FROM first_orders f
JOIN olist_order_reviews_dataset r ON r.order_id = f.order_id
GROUP BY r.review_score
ORDER BY r.review_score;