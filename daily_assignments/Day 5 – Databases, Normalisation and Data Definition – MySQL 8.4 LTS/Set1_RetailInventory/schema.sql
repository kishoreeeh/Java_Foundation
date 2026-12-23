CREATE DATABASE IF NOT EXISTS retail_inventory_db;
USE retail_inventory_db;

CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(60) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE suppliers (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    supplier_phone VARCHAR(20) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE products (
    sku VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    supplier_id INT NOT NULL,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_product_supplier FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE warehouses (
    warehouse_id INT AUTO_INCREMENT PRIMARY KEY,
    warehouse_name VARCHAR(80) NOT NULL UNIQUE,
    city VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    sku VARCHAR(20) NOT NULL,
    warehouse_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    CONSTRAINT uq_sku_warehouse UNIQUE (sku, warehouse_id),
    CONSTRAINT chk_qty_non_neg CHECK (quantity >= 0),
    CONSTRAINT chk_reorder_non_neg CHECK (reorder_level >= 0),
    CONSTRAINT fk_inv_product FOREIGN KEY (sku)
        REFERENCES products(sku)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_inv_warehouse FOREIGN KEY (warehouse_id)
        REFERENCES warehouses(warehouse_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

SHOW DATABASES;

SELECT TABLE_NAME, ENGINE, TABLE_ROWS
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'retail_inventory_db'
ORDER BY TABLE_NAME;

/*
output
Databases: information_schema, mysql, performance_schema, sys, retail_inventory_db
Tables in retail_inventory_db:
  categories | InnoDB | 10
  inventory  | InnoDB | 10
  products   | InnoDB | 10
  suppliers  | InnoDB | 10
  warehouses | InnoDB | 10

we normalized the inventory spreadsheet into five innodb tables with primary and foreign keys
we added check constraints for non negative quantities and restrict/cascade rules on foreign keys
we queried information_schema to inspect the engine and row count of each table
*/
