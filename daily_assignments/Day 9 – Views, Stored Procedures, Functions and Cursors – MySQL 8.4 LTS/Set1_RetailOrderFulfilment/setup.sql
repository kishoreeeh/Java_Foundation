CREATE DATABASE IF NOT EXISTS order_fulfilment_db;
USE order_fulfilment_db;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(80) NOT NULL,
    supplier_name VARCHAR(80) NOT NULL,
    cost_price DECIMAL(10, 2) NOT NULL,
    selling_price DECIMAL(10, 2) NOT NULL,
    stock_qty INT NOT NULL,
    reorder_level INT NOT NULL DEFAULT 10
) ENGINE=InnoDB;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL,
    email VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_no VARCHAR(20) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

CREATE TABLE order_lines (
    line_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    qty INT NOT NULL,
    line_total DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=InnoDB;

CREATE TABLE order_followups (
    followup_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    followup_note VARCHAR(120) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO products (product_name, supplier_name, cost_price, selling_price, stock_qty, reorder_level) VALUES
('Wireless Mouse', 'Apex Tech', 450.00, 800.00, 40, 10),
('USB-C Cable', 'Bright Corp', 120.00, 300.00, 5, 15),
('Laptop Stand', 'Apex Tech', 900.00, 1500.00, 8, 12),
('Office Chair', 'Crown Furn', 4200.00, 6500.00, 25, 8);

INSERT INTO customers (customer_name, email) VALUES
('Aarav', 'aarav@mail.com'),
('Priya', 'priya@mail.com'),
('Rohan', 'rohan@mail.com');

INSERT INTO orders (order_no, customer_id, order_date, status, total_amount) VALUES
('ORD-1001', 1, DATE_SUB(CURDATE(), INTERVAL 5 DAY), 'PENDING', 1600.00),
('ORD-1002', 2, DATE_SUB(CURDATE(), INTERVAL 4 DAY), 'PENDING', 1500.00),
('ORD-1003', 3, CURDATE(), 'SHIPPED', 6500.00);

INSERT INTO order_lines (order_id, product_id, qty, line_total) VALUES
(1, 1, 2, 1600.00),
(2, 3, 1, 1500.00),
(3, 4, 1, 6500.00);

/*
output
Setup complete: 4 products (2 low stock), 3 customers, 3 orders (2 pending > 3 days).

we created innodb tables for products customers orders order lines and followups
two products are below reorder level and two orders are pending over three days for testing views and cursors
*/
