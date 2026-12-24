CREATE DATABASE IF NOT EXISTS bank_transfer_db;
USE bank_transfer_db;

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    holder_name VARCHAR(80) NOT NULL,
    balance DECIMAL(12, 2) NOT NULL,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT chk_bal CHECK (balance >= 0)
) ENGINE=InnoDB;

CREATE TABLE transactions (
    txn_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT NOT NULL,
    txn_type VARCHAR(20) NOT NULL,
    amount DECIMAL(12, 2) NOT NULL,
    balance_after DECIMAL(12, 2) NOT NULL,
    txn_date DATE NOT NULL,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
) ENGINE=InnoDB;

INSERT INTO accounts VALUES
(101, 'Aarav', 50000.00, 'ACTIVE'),
(102, 'Priya', 20000.00, 'ACTIVE'),
(103, 'Rohan', 10000.00, 'FROZEN');

INSERT INTO transactions (account_id, txn_type, amount, balance_after, txn_date) VALUES
(101, 'CREDIT', 30000.00, 30000.00, '2026-12-01'),
(101, 'CREDIT', 25000.00, 55000.00, '2026-12-05'),
(101, 'DEBIT', 5000.00, 50000.00, '2026-12-10'),
(102, 'CREDIT', 20000.00, 20000.00, '2026-12-02');

/*
output
Setup complete: 3 InnoDB accounts (101 ACTIVE 50000, 102 ACTIVE 20000, 103 FROZEN 10000) and 4 initial transactions.

we created innodb tables for bank accounts and transactions so transactions support rollback and isolation
account 103 is marked frozen so validation rules can block transfers from or to inactive accounts
*/
