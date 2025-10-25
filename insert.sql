USE assignment2;

TRUNCATE TABLE orders;
TRUNCATE TABLE customers;
TRUNCATE TABLE products;
TRUNCATE TABLE order_items;

SET autocommit = 0;
SET unique_checks = 0;
SET foreign_key_checks = 0;


LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.4/Uploads/products.csv'
REPLACE INTO TABLE products
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(product_id, sku, name, category, price, created_at, is_active);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.4/Uploads/customers.csv'
REPLACE INTO TABLE customers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(customer_id, email, first_name, last_name, phone, city, country, created_at, is_active);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.4/Uploads/orders.csv'
REPLACE INTO TABLE orders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, customer_id, order_date, status, currency, subtotal_amount, discount_amount, tax_amount, shipping_amount, total_amount);

LOAD DATA  INFILE 'C:/ProgramData/MySQL/MySQL Server 8.4/Uploads/order_items.csv'
REPLACE INTO TABLE order_items
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_item_id, order_id, product_id, quantity, unit_price, discount, line_total);


COMMIT;
SET unique_checks = 1;
SET foreign_key_checks = 1;
SET autocommit = 1;







