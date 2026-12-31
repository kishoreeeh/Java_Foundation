CREATE DATABASE IF NOT EXISTS balance_guard_db;
USE balance_guard_db;

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    holder_name VARCHAR(80) NOT NULL,
    account_type VARCHAR(20) NOT NULL,
    balance DECIMAL(12, 2) NOT NULL,
    last_txn_date DATE NULL
) ENGINE=InnoDB;

CREATE TABLE account_transaction (
    txn_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT NOT NULL,
    txn_type VARCHAR(20) NOT NULL,
    amount DECIMAL(12, 2) NOT NULL,
    txn_date DATE NOT NULL,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
) ENGINE=InnoDB;

CREATE TABLE txn_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    txn_id INT NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    old_amount DECIMAL(12, 2) NULL,
    new_amount DECIMAL(12, 2) NULL,
    logged_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO accounts VALUES
(1, 'Aarav', 'SAVINGS', 10000.00, NULL),
(2, 'Priya', 'SAVINGS', 8000.00, NULL),
(3, 'Rohan', 'SAVINGS', 6000.00, NULL),
(4, 'Meera', 'SAVINGS', 1500.00, NULL),
(5, 'Karthik', 'CURRENT', 12000.00, NULL);

/*
output
Setup complete: 5 accounts (4 SAVINGS, 1 CURRENT) and empty account_transaction & txn_audit tables.

we created innodb tables for bank accounts transactions and transaction audit logs
account 4 has a low savings balance of 1500 so batch debit failures can be tested cleanly
*/
