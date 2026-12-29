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
