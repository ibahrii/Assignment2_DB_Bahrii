SELECT
    c.customer_id, CONCAT(c.first_name, ' ',c.last_name) AS name,
    (SELECT COUNT(*) 
     FROM orders o 
     WHERE o.customer_id = c.customer_id) AS total_orders,
    (SELECT SUM(oi.line_total) 
     FROM order_items oi 
     JOIN orders o2 ON o2.order_id = oi.order_id
     WHERE o2.customer_id = c.customer_id) AS total_spent,
    (SELECT name 
     FROM products p 
     WHERE p.product_id = (
         SELECT product_id 
         FROM order_items oi2 
         JOIN orders o3 ON o3.order_id = oi2.order_id
         WHERE o3.customer_id = c.customer_id
         ORDER BY oi2.line_total DESC
         LIMIT 1)
    ) AS favorite_product
FROM customers c
WHERE c.is_active = 1
ORDER BY total_spent DESC
LIMIT 1000; 
