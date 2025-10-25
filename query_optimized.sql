USE assignment2;

CREATE INDEX idx_customers_is_active ON customers(is_active);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id); -- create indexes to improve filtering and JOIN performance

-- store intermediate results in memory
WITH /*+ SUBQUERY(MATERIALIZATION) */  -- CTE #1: aggregate number of orders and total spending per customer
order_summary AS (
    SELECT 
        o.customer_id,
        COUNT(DISTINCT o.order_id) AS total_orders, -- total number of distinct orders
        SUM(oi.line_total) AS total_spent           -- total spending per customer
    FROM orders o
    LEFT JOIN order_items oi ON o.order_id = oi.order_id  -- include all orders even if no items exist
    GROUP BY o.customer_id                                -- aggregate for every customer
    ORDER BY total_spent DESC
    LIMIT 1000                                          
),
favorite_products AS (                                    -- CTE #2: aggregate favorite ptoduct
    SELECT 
        o.customer_id,
        oi.product_id,
        ROW_NUMBER() OVER (PARTITION BY o.customer_id ORDER BY oi.line_total DESC) AS rn    -- window function 
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id 
)

SELECT c.customer_id, c.first_name, c.last_name , os.total_orders,os.total_spent, p.name AS favorite_product
FROM customers c
INNER JOIN order_summary os ON c.customer_id = os.customer_id
LEFT JOIN favorite_products fp ON fp.customer_id = c.customer_id AND fp.rn = 1 # join table 'favorite_products', but only column where rn = 1 (the most expensive product)
LEFT JOIN products p ON p.product_id = fp.product_id    # to have product_name instead of product id
WHERE c.is_active = 1                                   # only for active users
ORDER BY os.total_spent DESC;


