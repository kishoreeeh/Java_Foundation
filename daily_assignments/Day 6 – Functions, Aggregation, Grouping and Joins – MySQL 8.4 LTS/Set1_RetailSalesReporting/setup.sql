CREATE DATABASE IF NOT EXISTS retail_sales_db;
USE retail_sales_db;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL,
    city VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(80) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    shipped_date DATE NULL,
    discount_amount DECIMAL(10, 2) NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    line_total DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=InnoDB;

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    paid_amount DECIMAL(10, 2) NOT NULL,
    paid_date DATE NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
) ENGINE=InnoDB;

INSERT INTO customers (customer_name, city) VALUES
('Aarav', 'Chennai'), ('Priya', 'Bengaluru'), ('Rohan', 'Mumbai'),
('Meera', 'Chennai'), ('Karthik', 'Delhi'), ('Divya', 'Pune');

INSERT INTO products (product_name, category, unit_price) VALUES
('Laptop Stand', 'Electronics', 1500.00),
('Wireless Mouse', 'Electronics', 800.00),
('Office Chair', 'Furniture', 6500.00),
('Desk Lamp', 'Furniture', 1200.00),
('Coffee Mug', 'Kitchen', 350.00),
('Water Bottle', 'Kitchen', 600.00);

INSERT INTO orders (customer_id, order_date, shipped_date, discount_amount) VALUES
(1, '2026-10-05', '2026-10-07', 100.00),
(1, '2026-10-12', '2026-10-15', NULL),
(1, '2026-11-03', '2026-11-05', 50.00),
(1, '2026-11-20', '2026-11-22', NULL),
(2, '2026-10-18', '2026-10-20', 200.00),
(2, '2026-11-10', '2026-11-11', NULL),
(3, '2026-11-10', '2026-11-13', 150.00),
(4, '2026-12-01', NULL, NULL);

INSERT INTO order_items (order_id, product_id, quantity, line_total) VALUES
(1, 3, 1, 6500.00),
(2, 1, 2, 3000.00),
(3, 2, 3, 2400.00),
(4, 4, 2, 2400.00),
(5, 3, 2, 13000.00),
(6, 5, 4, 1400.00),
(7, 6, 5, 3000.00),
(8, 2, 1, 800.00);

INSERT INTO payments (order_id, paid_amount, paid_date) VALUES
(1, 6400.00, '2026-10-05'),
(2, 3000.00, '2026-10-12'),
(3, 2350.00, '2026-11-03'),
(4, 2400.00, '2026-11-20'),
(5, 12800.00, '2026-10-18'),
(6, 1400.00, '2026-11-10'),
(7, 2850.00, '2026-11-10');

/*
output
Setup complete: 6 customers, 6 products, 8 orders (order 8 unpaid, orders 2/4/6/8 have NULL discount_amount).

we created the retail sales tables and inserted sample data including unpaid orders and null discounts
customers 5 and 6 have zero orders so left join queries can identify inactive customers cleanly
*/
