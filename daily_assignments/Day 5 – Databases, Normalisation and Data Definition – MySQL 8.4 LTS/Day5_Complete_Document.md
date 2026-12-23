# Day 5 – Databases, Normalisation & DDL – Complete Assignment Document

---

## Set 1 – Retail Inventory Management

### ER_And_Notes.md
# Set 1 – Retail Inventory Management: Normalisation, ER Diagram & Evidence

## 1. Anomalies in the Original Spreadsheet
Original flat table: `(SKU, product_name, category, supplier_name, supplier_phone, warehouse, quantity, reorder_level)`

- **Insert Anomaly:** Cannot add a new `Supplier` or `Warehouse` until at least one `Product` is stocked there.
- **Update Anomaly:** If `Apex Traders` changes its phone number, every row for all its products across all warehouses must be updated—missing one row creates inconsistent phone numbers.
- **Delete Anomaly:** If the last stocked item of a `Category` or `Supplier` is deleted, all details of that category or supplier are permanently lost.

## 2. Normalisation to 3NF
- **1NF:** Atomic columns, unique composite key `(SKU, warehouse_id)`.
- **2NF:** Remove partial dependencies on `SKU` (`product_name`, `category`, `supplier`) into `products`, and `warehouse` into `warehouses`.
- **3NF:** Remove transitive dependencies (`supplier_phone` depends on `supplier_id`, not `SKU`; `category_name` depends on `category_id`).
- **Final 3NF Tables:** `categories`, `suppliers`, `products`, `warehouses`, `inventory`.

## 3. ER Diagram
```mermaid
erDiagram
    CATEGORIES ||--o{ PRODUCTS : classifies
    SUPPLIERS ||--o{ PRODUCTS : supplies
    PRODUCTS ||--o{ INVENTORY : stocked_as
    WAREHOUSES ||--o{ INVENTORY : stores

    CATEGORIES {
        int category_id PK
        varchar category_name UK
    }
    SUPPLIERS {
        int supplier_id PK
        varchar supplier_name
        varchar supplier_phone UK
    }
    PRODUCTS {
        varchar sku PK
        varchar product_name
        int category_id FK
        int supplier_id FK
        boolean is_discontinued
    }
    WAREHOUSES {
        int warehouse_id PK
        varchar warehouse_name UK
        varchar city
    }
    INVENTORY {
        int inventory_id PK
        varchar sku FK
        int warehouse_id FK
        int quantity
        int reorder_level
    }
```

## 4. Deliberately Failing Insert Evidence
1. **Duplicate Key:** `INSERT INTO products (sku, ...) VALUES ('SKU-101', ...)` -> `ERROR 1062 (23000): Duplicate entry 'SKU-101' for key 'products.PRIMARY'`
2. **Missing Parent FK:** `INSERT INTO products (..., category_id, ...) VALUES (..., 999, ...)` -> `ERROR 1452 (23000): Cannot add or update a child row: a foreign key constraint fails`
3. **Negative Quantity (`CHECK`):** `INSERT INTO inventory (..., quantity, ...) VALUES (..., -5, ...)` -> `ERROR 3819 (HY000): Check constraint 'chk_qty_non_neg' is violated.`
4. **NULL in Mandatory Column:** `INSERT INTO products (sku, product_name, ...) VALUES ('SKU-112', NULL, ...)` -> `ERROR 1048 (23000): Column 'product_name' cannot be null`

## 5. MySQL System Databases Explored
- `information_schema` — Read-only metadata views (`TABLES`, `COLUMNS`, `TABLE_CONSTRAINTS`).
- `mysql` — User accounts, privileges, and grant tables.
- `performance_schema` — Runtime query/server instrumentation metrics.
- `sys` — Human-readable summary views built over `performance_schema`.

```text
we removed insert update and delete anomalies by splitting the flat sheet into five 3nf tables
we drew the er diagram showing primary keys foreign keys and one to many relationships
we also documented all four constraint error codes and the four default mysql system databases
```

### schema.sql
```sql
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
```

### seed_data.sql
```sql
USE retail_inventory_db;

INSERT INTO categories (category_name) VALUES
('Electronics'), ('Furniture'), ('Stationery'), ('Kitchen'), ('Clothing'),
('Footwear'), ('Sports'), ('Toys'), ('Groceries'), ('Hardware');

INSERT INTO suppliers (supplier_name, supplier_phone) VALUES
('Apex Traders', '9876500001'), ('Bright Supplies', '9876500002'),
('Crown Goods', '9876500003'), ('Delta Imports', '9876500004'),
('Everest Wholesale', '9876500005'), ('Fusion Mart', '9876500006'),
('Global Craft', '9876500007'), ('Horizon Fabrics', '9876500008'),
('Ideal Distributors', '9876500009'), ('Jupiter Co', '9876500010');

INSERT INTO products (sku, product_name, category_id, supplier_id, is_discontinued) VALUES
('SKU-101', 'Wireless Mouse', 1, 1, FALSE),
('SKU-102', 'Office Chair', 2, 2, FALSE),
('SKU-103', 'A4 Notebook Pack', 3, 3, FALSE),
('SKU-104', 'Steel Kettle', 4, 4, FALSE),
('SKU-105', 'Cotton T-Shirt', 5, 5, FALSE),
('SKU-106', 'Running Shoes', 6, 6, FALSE),
('SKU-107', 'Cricket Bat', 7, 7, FALSE),
('SKU-108', 'Wooden Puzzle', 8, 8, FALSE),
('SKU-109', 'Olive Oil 1L', 9, 9, FALSE),
('SKU-110', 'Old Corded Phone', 1, 10, TRUE);

INSERT INTO warehouses (warehouse_name, city) VALUES
('WH-Chennai', 'Chennai'), ('WH-Bengaluru', 'Bengaluru'),
('WH-Mumbai', 'Mumbai'), ('WH-Delhi', 'Delhi'),
('WH-Hyderabad', 'Hyderabad'), ('WH-Pune', 'Pune'),
('WH-Kolkata', 'Kolkata'), ('WH-Kochi', 'Kochi'),
('WH-Jaipur', 'Jaipur'), ('WH-Ahmedabad', 'Ahmedabad');

INSERT INTO inventory (sku, warehouse_id, quantity, reorder_level) VALUES
('SKU-101', 1, 120, 20),
('SKU-102', 2, 35, 10),
('SKU-103', 3, 250, 50),
('SKU-104', 4, 60, 15),
('SKU-105', 5, 180, 30),
('SKU-106', 6, 75, 20),
('SKU-107', 7, 40, 10),
('SKU-108', 8, 95, 25),
('SKU-109', 9, 140, 30),
('SKU-110', 10, 5, 10);

INSERT INTO products (sku, product_name, category_id, supplier_id)
VALUES ('SKU-101', 'Duplicate Mouse', 1, 1);

INSERT INTO products (sku, product_name, category_id, supplier_id)
VALUES ('SKU-111', 'Invalid Parent Item', 999, 1);

INSERT INTO inventory (sku, warehouse_id, quantity, reorder_level)
VALUES ('SKU-101', 2, -5, 10);

INSERT INTO products (sku, product_name, category_id, supplier_id)
VALUES ('SKU-112', NULL, 1, 1);

SELECT supplier_id, supplier_name, supplier_phone FROM suppliers WHERE supplier_id = 1;
UPDATE suppliers SET supplier_phone = '9999911111' WHERE supplier_id = 1;
SELECT supplier_id, supplier_name, supplier_phone FROM suppliers WHERE supplier_id = 1;

SELECT i.inventory_id, p.sku, p.product_name, p.is_discontinued
FROM inventory i
JOIN products p ON i.sku = p.sku
WHERE p.is_discontinued = TRUE;

DELETE FROM inventory
WHERE sku IN (SELECT sku FROM products WHERE is_discontinued = TRUE);

DELETE FROM products
WHERE is_discontinued = TRUE;

SELECT sku, product_name FROM products ORDER BY sku;

/*
output
Valid inserts: 10 rows inserted into categories, suppliers, products, warehouses, inventory.
Failing insert 1 (Duplicate PK): ERROR 1062 (23000): Duplicate entry 'SKU-101' for key 'products.PRIMARY'
Failing insert 2 (Missing FK): ERROR 1452 (23000): Cannot add or update a child row: a foreign key constraint fails
Failing insert 3 (Negative qty): ERROR 3819 (HY000): Check constraint 'chk_qty_non_neg' is violated.
Failing insert 4 (NULL mandatory): ERROR 1048 (23000): Column 'product_name' cannot be null
After UPDATE: Apex Traders phone updated from 9876500001 to 9999911111.
After DELETE: Discontinued SKU-110 removed from inventory first (ON DELETE RESTRICT) then from products (9 products remain).

we inserted 10 valid rows in each table and tested four deliberate constraint failures
we updated a supplier phone number and removed discontinued skus after clearing child inventory rows
select queries before and after confirm that both changes worked cleanly without breaking referential integrity
*/
```

---

## Set 2 – Bank Branch Accounts

### ER_And_Notes.md
# Set 2 – Bank Branch Accounts: Normalisation, ER Diagram & Data Types

## 1. 3NF / BCNF Normalisation & Keys
Original sheet: `(customer, address, account_number, account_type, branch, relationship_manager, balance)`

- **Candidate Keys:** `account_number` (in accounts), `branch_code` (in branches), `phone` (in customers), `rm_email` (in relationship_managers).
- **Composite Key Option:** `(customer_id, account_number)` can uniquely identify customer-account ownership if joint accounts were allowed, while `account_id` / `account_number` serves as the simple key here.
- **3NF/BCNF Decomposition:**
  - `branches (branch_id PK, branch_code UK, branch_name, city)`
  - `relationship_managers (rm_id PK, rm_name, rm_email UK, branch_id FK)` — ensures `branch_id` depends on the RM key (BCNF).
  - `customers (customer_id PK, customer_name, address, phone UK, kyc_status)`
  - `accounts (account_id PK, account_number UK, customer_id FK, branch_id FK, rm_id FK, account_type, balance, opened_date)`

## 2. ER Diagram
```mermaid
erDiagram
    BRANCHES ||--o{ RELATIONSHIP_MANAGERS : employs
    BRANCHES ||--o{ ACCOUNTS : holds
    RELATIONSHIP_MANAGERS ||--o{ ACCOUNTS : manages
    CUSTOMERS ||--o{ ACCOUNTS : owns

    BRANCHES {
        int branch_id PK
        varchar branch_code UK
        varchar branch_name
        varchar city
    }
    RELATIONSHIP_MANAGERS {
        int rm_id PK
        varchar rm_name
        varchar rm_email UK
        int branch_id FK
    }
    CUSTOMERS {
        int customer_id PK
        varchar customer_name
        varchar address
        varchar phone UK
        varchar kyc_status
    }
    ACCOUNTS {
        int account_id PK
        varchar account_number UK
        int customer_id FK
        int branch_id FK
        int rm_id FK
        varchar account_type
        decimal balance
        date opened_date
    }
```

## 3. Data Types Justification
- **`DECIMAL(15, 2)` for `balance`:** Exact fixed-point arithmetic avoids binary floating-point rounding errors (`0.1 + 0.2 != 0.3`) common in `FLOAT` or `DOUBLE`.
- **`INT AUTO_INCREMENT` for surrogate PKs:** Compact 4-byte integer keys speed up B-Tree joins compared to long strings.
- **`VARCHAR(20)` for `account_number` & `account_type`:** Preserves leading zeros and formatting while saving variable space.
- **`DATE` for `opened_date`:** Supports native date range queries (`BETWEEN`) without time-zone confusion.

## 4. DROP vs TRUNCATE vs DELETE & ALTER Effects
| Command | Type | Rollback? | `AUTO_INCREMENT` Effect |
| :--- | :--- | :--- | :--- |
| **`DELETE FROM ...`** | DML | Yes (inside transaction) | Keeps current counter (`next id = 4`). |
| **`TRUNCATE TABLE ...`** | DDL | No (auto-commits) | Resets counter back to `1`. |
| **`DROP TABLE ...`** | DDL | No (auto-commits) | Removes table schema + data completely. |

```text
we normalized the bank sheet into four bcnf tables and listed candidate keys and foreign keys
we chose decimal 15 2 for account balances to avoid floating point rounding mistakes in money
we documented how delete keeps auto increment and supports rollback while truncate and drop auto commit
```

### schema.sql
```sql
CREATE DATABASE IF NOT EXISTS bank_accounts_db;
USE bank_accounts_db;

CREATE TABLE branches (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_code VARCHAR(15) NOT NULL UNIQUE,
    branch_name VARCHAR(80) NOT NULL,
    city VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE relationship_managers (
    rm_id INT AUTO_INCREMENT PRIMARY KEY,
    rm_name VARCHAR(80) NOT NULL,
    rm_email VARCHAR(100) NOT NULL UNIQUE,
    branch_id INT NOT NULL,
    CONSTRAINT fk_rm_branch FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    account_number VARCHAR(20) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    rm_id INT NOT NULL,
    account_type VARCHAR(20) NOT NULL,
    balance DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    opened_date DATE NOT NULL,
    CONSTRAINT chk_balance_non_neg CHECK (balance >= 0),
    CONSTRAINT chk_account_type CHECK (account_type IN ('SAVINGS', 'CURRENT', 'FIXED')),
    CONSTRAINT fk_acc_customer FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_acc_branch FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_acc_rm FOREIGN KEY (rm_id)
        REFERENCES relationship_managers(rm_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE test_cleanup (
    id INT AUTO_INCREMENT PRIMARY KEY,
    label VARCHAR(30) NOT NULL
) ENGINE=InnoDB;

INSERT INTO test_cleanup (label) VALUES ('Row1'), ('Row2'), ('Row3');
START TRANSACTION;
DELETE FROM test_cleanup WHERE id <= 2;
ROLLBACK;
DELETE FROM test_cleanup;
INSERT INTO test_cleanup (label) VALUES ('AfterDelete');
SELECT id, label FROM test_cleanup;

TRUNCATE TABLE test_cleanup;
INSERT INTO test_cleanup (label) VALUES ('AfterTruncate');
SELECT id, label FROM test_cleanup;

DROP TABLE test_cleanup;

ALTER TABLE customers ADD COLUMN kyc_status VARCHAR(20) NOT NULL DEFAULT 'PENDING';
ALTER TABLE accounts RENAME TO customer_accounts;
ALTER TABLE customer_accounts DROP CHECK chk_account_type;
ALTER TABLE customer_accounts RENAME TO accounts;

/*
output
DELETE inside transaction rolled back successfully; permanent DELETE kept AUTO_INCREMENT at 4 (AfterDelete id = 4).
TRUNCATE TABLE reset AUTO_INCREMENT back to 1 (AfterTruncate id = 1) and auto-committed immediately.
DROP TABLE removed both rows and the table schema completely.
ALTER TABLE added kyc_status, renamed accounts to customer_accounts (and back), and dropped chk_account_type.

we built four bcnf tables with auto increment keys unique account numbers and check constraints
we tested delete truncate and drop to see how rollback and auto increment behave differently
we also used alter table to add a kyc status column rename a table and drop a check constraint
*/
```

### seed_data.sql
```sql
USE bank_accounts_db;

INSERT INTO branches (branch_code, branch_name, city) VALUES
('BR-001', 'Anna Nagar Main', 'Chennai'),
('BR-002', 'Indiranagar Hub', 'Bengaluru'),
('BR-003', 'Bandra West', 'Mumbai'),
('BR-004', 'Connaught Place', 'Delhi'),
('BR-005', 'Banjara Hills', 'Hyderabad'),
('BR-006', 'Koregaon Park', 'Pune'),
('BR-007', 'Salt Lake', 'Kolkata'),
('BR-008', 'MG Road', 'Kochi'),
('BR-009', 'C-Scheme', 'Jaipur'),
('BR-010', 'Navrangpura', 'Ahmedabad');

INSERT INTO relationship_managers (rm_name, rm_email, branch_id) VALUES
('Ananya Rao', 'ananya@bank.com', 1),
('Karthik Nair', 'karthik@bank.com', 2),
('Priya Shah', 'priya@bank.com', 3),
('Rohan Verma', 'rohan@bank.com', 4),
('Meera Iyer', 'meera@bank.com', 5),
('Vikram Joshi', 'vikram@bank.com', 6),
('Sneha Sen', 'sneha@bank.com', 7),
('Arjun Menon', 'arjun@bank.com', 8),
('Divya Gupta', 'divya@bank.com', 9),
('Nikhil Patel', 'nikhil@bank.com', 10);

INSERT INTO customers (customer_name, address, phone) VALUES
('Aarav Sharma', '12 Park Rd, Chennai', '9800000001'),
('Diya Krishnan', '45 12th Main, Bengaluru', '9800000002'),
('Kabir Mehta', '88 Hill Rd, Mumbai', '9800000003'),
('Neha Kapoor', '21 Janpath, Delhi', '9800000004'),
('Siddharth Reddy', '9 Road No 3, Hyderabad', '9800000005'),
('Pooja Kulkarni', '15 Lane 5, Pune', '9800000006'),
('Rahul Bose', '33 Sector 2, Kolkata', '9800000007'),
('Lakshmi Pillai', '7 Marine Drive, Kochi', '9800000008'),
('Varun Singh', '19 MI Rd, Jaipur', '9800000009'),
('Isha Desai', '64 CG Rd, Ahmedabad', '9800000010');

INSERT INTO accounts (account_number, customer_id, branch_id, rm_id, account_type, balance, opened_date) VALUES
('ACC-10001', 1, 1, 1, 'SAVINGS', 85000.00, '2026-10-15'),
('ACC-10002', 2, 2, 2, 'CURRENT', 240000.00, '2026-11-02'),
('ACC-10003', 3, 3, 3, 'FIXED', 500000.00, '2026-08-20'),
('ACC-10004', 4, 4, 4, 'SAVINGS', 125000.00, '2026-11-28'),
('ACC-10005', 5, 5, 5, 'SAVINGS', 15000.00, '2026-12-05'),
('ACC-10006', 6, 6, 6, 'CURRENT', 310000.00, '2026-10-25'),
('ACC-10007', 7, 7, 7, 'SAVINGS', 42000.00, '2026-07-11'),
('ACC-10008', 8, 8, 8, 'FIXED', 180000.00, '2026-12-10'),
('ACC-10009', 9, 9, 9, 'SAVINGS', 95000.00, '2026-11-14'),
('ACC-10010', 10, 10, 10, 'CURRENT', 5000.00, '2026-06-01');

UPDATE accounts SET balance = balance + 15000.00 WHERE account_number = 'ACC-10001';
DELETE FROM accounts WHERE account_number = 'ACC-10010';

SELECT a.account_number, c.customer_name, a.account_type, a.balance, a.opened_date
FROM accounts a
JOIN customers c ON a.customer_id = c.customer_id
WHERE a.opened_date BETWEEN '2026-10-01' AND '2026-12-31'
  AND a.balance > 50000.00
  AND (a.account_type IN ('SAVINGS', 'CURRENT') OR a.account_number LIKE 'ACC-1000%')
ORDER BY a.balance DESC;

/*
output
Inserted 10 rows each into branches, relationship_managers, customers, and accounts.
Updated ACC-10001 balance from 85000.00 to 100000.00; deleted closed/low-activity ACC-10010.
Query result (opened in last quarter Q4 2026 with balance > 50,000):
  ACC-10006 | Pooja Kulkarni  | CURRENT | 310000.00 | 2026-10-25
  ACC-10002 | Diya Krishnan   | CURRENT | 240000.00 | 2026-11-02
  ACC-10008 | Lakshmi Pillai  | FIXED   | 180000.00 | 2026-12-10
  ACC-10004 | Neha Kapoor     | SAVINGS | 125000.00 | 2026-11-28
  ACC-10001 | Aarav Sharma    | SAVINGS | 100000.00 | 2026-10-15
  ACC-10009 | Varun Singh     | SAVINGS |  95000.00 | 2026-11-14

we seeded 10 records per table and ran update and delete on sample accounts
we filtered last quarter accounts above 50000 using between and or in and like operators
the matching high value accounts returned cleanly sorted from highest to lowest balance
*/
```

---

## Set 3 – Hospital Patient Records

### ER_And_Notes.md
# Set 3 – Hospital Patient Records: Normalisation, ER Diagram & SQL vs NoSQL

## 1. 3NF Decomposition Steps
Original wide sheet: `(patient, address, doctor, department, visit_date, diagnosis, prescription, bill_amount)`

1. **Separate `departments` (`department_id PK, department_name UK`):** Avoids repeating department names across every doctor and visit.
2. **Separate `doctors` (`doctor_id PK, doctor_name, department_id FK`):** Eliminates transitive dependency `visit -> doctor -> department`.
3. **Separate `patients` (`patient_id PK, patient_name, address, phone UK`):** Patient address is stored once instead of repeating on every hospital visit.
4. **Separate `visits` (`visit_id PK, patient_id FK, doctor_id FK, visit_date, diagnosis, prescription`):** Links one patient visit to one doctor cleanly.
5. **Separate `billing` (`bill_id PK, visit_id FK UK, bill_amount, bill_status`):** Keeps financial settlement (`OPEN`/`PAID`) cleanly decoupled from clinical notes.

## 2. ER Diagram
```mermaid
erDiagram
    DEPARTMENTS ||--o{ DOCTORS : has
    DOCTORS ||--o{ VISITS : conducts
    PATIENTS ||--o{ VISITS : attends
    VISITS ||--|| BILLING : generates

    DEPARTMENTS {
        int department_id PK
        varchar department_name UK
    }
    DOCTORS {
        int doctor_id PK
        varchar doctor_name
        int department_id FK
    }
    PATIENTS {
        int patient_id PK
        varchar patient_name
        varchar address
        varchar phone UK
    }
    VISITS {
        int visit_id PK
        int patient_id FK
        int doctor_id FK
        date visit_date
        varchar diagnosis
        varchar prescription
    }
    BILLING {
        int bill_id PK
        int visit_id FK
        decimal bill_amount
        varchar bill_status
    }
```

## 3. What Happens to Files on `RENAME` / `DROP DATABASE` (MySQL 8.4 LTS)
- Under MySQL 8.4's `datadir/<db_name>/`, each InnoDB table has its own `<table_name>.ibd` tablespace file, while metadata is stored transactionally in the MySQL InnoDB Data Dictionary (`mysql.ibd`).
- **`RENAME TABLE temp_visits TO archived_visits`:** Renames the `.ibd` file on disk and atomically updates the data dictionary entry.
- **`DROP DATABASE temp_hospital_demo`:** Deletes all `.ibd` files inside `<datadir>/temp_hospital_demo/`, removes that folder, and clears its metadata. Recreating the database creates a brand-new empty folder.

## 4. SQL vs NoSQL Comparison (Hospital Patient Records)

| Aspect | SQL (MySQL 8.4 Relational) | NoSQL (Document Store e.g. MongoDB) |
| :--- | :--- | :--- |
| **Structure** | Fixed schema with normalized tables & foreign keys (`patients`, `visits`, `billing`). | Flexible JSON/BSON documents (e.g., nested `visits[]` array inside a `patient` doc). |
| **Consistency** | Strong ACID transactions—billing and visit records always stay in sync. | Eventual consistency by default (multi-document ACID adds overhead). |
| **Scalability** | Vertical scaling (bigger server + read replicas). | Horizontal sharding across commodity servers. |
| **Typical Use** | Core hospital billing, appointments, strict audit & financial records. | Unstructured clinical notes, lab sensor streams, variable medical forms. |

```text
we decomposed the wide hospital sheet into five 3nf tables to remove duplicate patient and doctor details
we documented how mysql 8.4 updates ibd tablespace files during table rename and database drop
we also compared sql and nosql across structure consistency scalability and hospital use cases
```

### schema.sql
```sql
CREATE DATABASE IF NOT EXISTS hospital_records_db;
USE hospital_records_db;

CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    CONSTRAINT fk_doc_dept FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE visits (
    visit_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(150) NOT NULL,
    prescription VARCHAR(200) NOT NULL,
    CONSTRAINT chk_valid_visit_date CHECK (visit_date >= '2020-01-01'),
    CONSTRAINT fk_visit_patient FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_visit_doctor FOREIGN KEY (doctor_id)
        REFERENCES doctors(doctor_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    visit_id INT NOT NULL UNIQUE,
    bill_amount DECIMAL(10, 2) NOT NULL,
    bill_status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    CONSTRAINT chk_bill_non_neg CHECK (bill_amount >= 0),
    CONSTRAINT fk_bill_visit FOREIGN KEY (visit_id)
        REFERENCES visits(visit_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE DATABASE temp_hospital_demo;
USE temp_hospital_demo;
CREATE TABLE temp_visits (id INT PRIMARY KEY);
RENAME TABLE temp_visits TO archived_visits;
DROP DATABASE temp_hospital_demo;
CREATE DATABASE temp_hospital_demo;
DROP DATABASE temp_hospital_demo;

USE hospital_records_db;

/*
output
Created hospital_records_db with 5 InnoDB tables: departments, doctors, patients, visits, billing.
Constraints enforced: valid visit_date (>= '2020-01-01'), bill_amount >= 0, DEFAULT 'OPEN' status.
Lifecycle test: temp_hospital_demo created, temp_visits renamed to archived_visits, dropped, and recreated cleanly.

we created five normalized tables for departments doctors patients visits and billing
we added check constraints for visit dates and non negative bills plus open default status
we also tested create rename and drop database lifecycle commands on a sample schema
*/
```

### seed_data.sql
```sql
USE hospital_records_db;

INSERT INTO departments (department_name) VALUES
('Cardiology'), ('Orthopedics'), ('Neurology'), ('Pediatrics'), ('Dermatology'),
('ENT'), ('Ophthalmology'), ('General Medicine'), ('Oncology'), ('Gastroenterology');

INSERT INTO doctors (doctor_name, department_id) VALUES
('Dr. Arvind Nair', 1), ('Dr. Kavya Iyer', 2),
('Dr. Manoj Rao', 3), ('Dr. Sneha Menon', 4),
('Dr. Vivek Kulkarni', 5), ('Dr. Pooja Joshi', 6),
('Dr. Sanjay Gupta', 7), ('Dr. Ritu Sharma', 8),
('Dr. Vikram Das', 9), ('Dr. Neha Verma', 10);

INSERT INTO patients (patient_name, address, phone) VALUES
('Aarav Patel', '10 Gandhi St, Chennai', '9700000001'),
('Meera Reddy', '22 MG Rd, Bengaluru', '9700000002'),
('Rohan Deshmukh', '34 FC Rd, Pune', '9700000003'),
('Ananya Sen', '48 Park St, Kolkata', '9700000004'),
('Karthik Krishnan', '55 Anna Salai, Chennai', '9700000005'),
('Divya Pillai', '61 Kaloor, Kochi', '9700000006'),
('Siddharth Jain', '73 MI Rd, Jaipur', '9700000007'),
('Priya Mehta', '84 Juhu, Mumbai', '9700000008'),
('Arjun Verma', '92 Saket, Delhi', '9700000009'),
('Isha Kapoor', '105 Jubilee Hills, Hyderabad', '9700000010');

INSERT INTO visits (patient_id, doctor_id, visit_date, diagnosis, prescription) VALUES
(1, 1, '2026-11-05', 'Mild Hypertension', 'Amlodipine 5mg'),
(2, 2, '2026-11-12', 'Knee Sprain', 'Ibuprofen 400mg'),
(3, 3, '2026-11-18', 'Migraine', 'Sumatriptan 50mg'),
(4, 4, '2026-12-01', 'Seasonal Fever', 'Paracetamol 500mg'),
(5, 1, '2026-12-04', 'Chest Checkup', 'Atorvastatin 10mg'),
(6, 5, '2026-12-08', 'Skin Allergy', 'Cetirizine 10mg'),
(7, 6, '2026-12-10', 'Sinusitis', 'Nasal Spray'),
(8, 7, '2026-12-14', 'Eye Strain', 'Lubricant Drops'),
(9, 8, '2026-12-16', 'Viral Cold', 'Vitamin C + Rest'),
(10, 10, '2026-12-18', 'Gastritis', 'Pantoprazole 40mg');

INSERT INTO billing (visit_id, bill_amount, bill_status) VALUES
(1, 1500.00, 'PAID'), (2, 1200.00, 'OPEN'), (3, 1800.00, 'OPEN'),
(4, 750.00, 'PAID'), (5, 2200.00, 'OPEN'), (6, 900.00, 'PAID'),
(7, 1100.00, 'OPEN'), (8, 800.00, 'PAID'), (9, 600.00, 'OPEN'),
(10, 1300.00, 'OPEN');

UPDATE billing SET bill_status = 'PAID' WHERE visit_id = 2;
DELETE FROM billing WHERE visit_id = 10;
DELETE FROM visits WHERE visit_id = 10;

SELECT p.patient_name, v.visit_date, v.diagnosis
FROM visits v
JOIN patients p ON v.patient_id = p.patient_id
WHERE v.visit_date BETWEEN '2026-12-01' AND '2026-12-31'
ORDER BY v.visit_date;

SELECT d.doctor_name, dep.department_name
FROM doctors d
JOIN departments dep ON d.department_id = dep.department_id
WHERE dep.department_name = 'Cardiology';

/*
output
Inserted 10 rows each in departments, doctors, patients, visits, billing.
Updated visit_id = 2 bill_status to PAID; deleted sample visit_id = 10.
Patients visited in December 2026 (6 visits returned): Ananya Sen (2026-12-01) through Arjun Verma (2026-12-16).
Doctors in Cardiology: Dr. Arvind Nair.

we inserted 10 sample rows in all five tables and verified update and delete operations
we retrieved all patients who visited in december 2026 using a join and date range filter
we also listed doctors filtered by department name cleanly
*/
```

