CREATE DATABASE IF NOT EXISTS inventory_reservation_db;
USE inventory_reservation_db;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(80) NOT NULL,
    category VARCHAR(40) NOT NULL,
    stock INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    CONSTRAINT chk_stock_non_neg CHECK (stock >= 0)
) ENGINE=InnoDB;

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    order_date DATE NOT NULL
) ENGINE=InnoDB;

CREATE TABLE order_lines (
    line_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    qty INT NOT NULL,
    line_amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=InnoDB;

CREATE TABLE monthly_sales (
    product_id INT NOT NULL,
    sales_month VARCHAR(7) NOT NULL,
    total_sales DECIMAL(12, 2) NOT NULL,
    PRIMARY KEY (product_id, sales_month),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=InnoDB;

INSERT INTO products VALUES
(1, 'Laptop Stand', 'Electronics', 50, 1500.00),
(2, 'Wireless Mouse', 'Electronics', 10, 800.00),
(3, 'USB-C Hub', 'Electronics', 40, 2200.00),
(4, 'Webcam HD', 'Electronics', 15, 3500.00),
(5, 'Office Chair', 'Furniture', 20, 6500.00),
(6, 'Study Desk', 'Furniture', 5, 9000.00),
(7, 'Bookshelf', 'Furniture', 12, 4500.00),
(8, 'Monitor Arm', 'Furniture', 25, 3000.00);

INSERT INTO monthly_sales VALUES
(1, '2026-10', 30000.00), (1, '2026-11', 42000.00), (1, '2026-12', 48000.00),
(2, '2026-10', 16000.00), (2, '2026-11', 12000.00), (2, '2026-12', 18000.00),
(3, '2026-10', 22000.00), (3, '2026-11', 26400.00), (3, '2026-12', 30800.00),
(4, '2026-10', 21000.00), (4, '2026-11', 24500.00), (4, '2026-12', 28000.00),
(5, '2026-10', 65000.00), (5, '2026-11', 52000.00), (5, '2026-12', 71500.00),
(6, '2026-10', 27000.00), (6, '2026-11', 36000.00), (6, '2026-12', 45000.00),
(7, '2026-10', 18000.00), (7, '2026-11', 22500.00), (7, '2026-12', 27000.00),
(8, '2026-10', 15000.00), (8, '2026-11', 18000.00), (8, '2026-12', 21000.00);

/*
output
Setup complete: 8 InnoDB products across 2 categories (4 per category) and 24 monthly_sales rows.

we created innodb products orders order lines and monthly sales tables with a non negative stock check
eight products across electronics and furniture let us test top 3 per category and month on month changes
*/
