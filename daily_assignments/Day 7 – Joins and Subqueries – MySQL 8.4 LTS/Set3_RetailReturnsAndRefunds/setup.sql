CREATE DATABASE IF NOT EXISTS retail_returns_db;
USE retail_returns_db;

CREATE TABLE stores (
    store_id INT AUTO_INCREMENT PRIMARY KEY,
    store_name VARCHAR(60) NOT NULL,
    region VARCHAR(40) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(80) NOT NULL,
    manager_id INT NULL,
    store_id INT NOT NULL,
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id)
) ENGINE=InnoDB;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(80) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    units_sold INT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE product_returns (
    return_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    customer_id INT NOT NULL,
    store_id INT NOT NULL,
    qty_returned INT NOT NULL,
    return_reason VARCHAR(60) NULL,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id)
) ENGINE=InnoDB;

CREATE TABLE refunds (
    refund_id INT AUTO_INCREMENT PRIMARY KEY,
    return_id INT NULL,
    refund_amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (return_id) REFERENCES product_returns(return_id)
) ENGINE=InnoDB;

INSERT INTO stores (store_name, region) VALUES
('Chennai Flagship', 'South'),
('Bengaluru Central', 'South'),
('Kochi Mall', 'South'),
('Mumbai Plaza', 'West');

INSERT INTO employees (emp_name, manager_id, store_id) VALUES
('Rajesh', NULL, 1),
('Divya', 1, 1),
('Nikhil', 1, 2);

INSERT INTO products (product_name, unit_price, units_sold) VALUES
('Smart Watch', 4000.00, 20),
('Bluetooth Speaker', 2000.00, 50),
('USB Cable', 300.00, 100);

INSERT INTO customers (customer_name) VALUES
('Aarav'), ('Priya'), ('Rohan'), ('Meera');

INSERT INTO product_returns (product_id, customer_id, store_id, qty_returned, return_reason) VALUES
(1, 1, 1, 4, 'Defective'),
(2, 2, 2, 3, 'Wrong Color'),
(1, 3, 3, 1, 'Damaged'),
(3, 4, 4, 2, NULL);

INSERT INTO refunds (return_id, refund_amount) VALUES
(1, 16000.00),
(2, 6000.00),
(3, 4000.00),
(NULL, 500.00);

/*
output
Setup complete: 4 stores, 3 employees, 3 products, 4 customers, 4 product_returns (return 4 has no refund), 4 refunds (one has return_id = NULL).

we created tables for stores employees products customers returns and refunds
we included a null return id inside refunds so we can demonstrate the not in null pitfall
we also included multiple south region stores to compare store refund amounts using any and all
*/
