CREATE DATABASE IF NOT EXISTS price_audit_db;
USE price_audit_db;

CREATE TABLE product_price (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(80) NOT NULL,
    cost_price DECIMAL(10, 2) NOT NULL,
    selling_price DECIMAL(10, 2) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE price_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    old_price DECIMAL(10, 2) NOT NULL,
    new_price DECIMAL(10, 2) NOT NULL,
    changed_by VARCHAR(100) NOT NULL,
    changed_at DATETIME NOT NULL,
    FOREIGN KEY (product_id) REFERENCES product_price(product_id)
) ENGINE=InnoDB;

INSERT INTO product_price VALUES
(1, 'Wireless Mouse', 450.00, 800.00),
(2, 'Laptop Stand', 900.00, 1500.00),
(3, 'USB-C Cable', 120.00, 300.00);

/*
output
Setup complete: 3 products in product_price and empty price_audit table.

we created innodb tables for product prices and price audit history
each product stores both its cost price and selling price for trigger validation
*/
