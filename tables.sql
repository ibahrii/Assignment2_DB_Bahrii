CREATE DATABASE IF NOT EXISTS assignment2;
USE assignment2;
DROP DATABASE assignment2;
CREATE TABLE customers (
  customer_id     BIGINT PRIMARY KEY,
  email           VARCHAR(100),
  first_name      VARCHAR(50),
  last_name       VARCHAR(50),
  phone           VARCHAR(30),
  city            VARCHAR(100),
  country         VARCHAR(100),
  created_at      DATETIME,
  is_active       TINYINT
);

CREATE TABLE products (
  product_id      BIGINT PRIMARY KEY,
  sku             VARCHAR(64),
  name            VARCHAR(200),
  category        VARCHAR(100),
  price           DECIMAL(12,2),
  created_at      DATETIME,
  is_active       TINYINT
);

CREATE TABLE orders (
  order_id        BIGINT PRIMARY KEY,
  customer_id     BIGINT,
  order_date      DATETIME,
  status          VARCHAR(20),
  currency        CHAR(3),
  subtotal_amount DECIMAL(14,2),
  discount_amount DECIMAL(14,2),
  tax_amount      DECIMAL(14,2),
  shipping_amount DECIMAL(14,2),
  total_amount    DECIMAL(14,2),
  KEY (customer_id)
);

CREATE TABLE order_items (
  order_item_id   BIGINT PRIMARY KEY,
  order_id        BIGINT,
  product_id      BIGINT,
  quantity        INT,
  unit_price      DECIMAL(12,2),
  discount        DECIMAL(12,2),
  line_total      DECIMAL(14,2),
  KEY (order_id),
  KEY (product_id)
);
