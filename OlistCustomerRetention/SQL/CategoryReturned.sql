SELECT e.product_category_name_english AS category,
       COUNT(*) AS customers,
       SUM(CASE WHEN f.order_count > 1 THEN 1 ELSE 0 END) AS returned
FROM first_orders f
JOIN olist_order_items_dataset i ON i.order_id = f.order_id
JOIN olist_products_dataset p ON p.product_id = i.product_id
JOIN product_category_name_translation e
  ON e.product_category_name = p.product_category_name
GROUP BY category
HAVING COUNT(*) >= 500
ORDER BY category;