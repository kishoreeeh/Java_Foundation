CREATE DATABASE IF NOT EXISTS bank_loans_db;
USE bank_loans_db;

CREATE TABLE branches (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_name VARCHAR(60) NOT NULL,
    city VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL,
    city VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    loan_amount DECIMAL(12, 2) NOT NULL,
    overdue_instalments INT NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
) ENGINE=InnoDB;

CREATE TABLE repayments (
    repayment_id INT AUTO_INCREMENT PRIMARY KEY,
    loan_id INT NOT NULL,
    paid_amount DECIMAL(12, 2) NOT NULL,
    paid_date DATE NOT NULL,
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
) ENGINE=InnoDB;

CREATE TABLE guarantors (
    guarantor_id INT AUTO_INCREMENT PRIMARY KEY,
    loan_id INT NOT NULL,
    guarantor_customer_id INT NOT NULL,
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id),
    FOREIGN KEY (guarantor_customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

INSERT INTO branches (branch_name, city) VALUES
('Chennai Main', 'Chennai'),
('Bengaluru Hub', 'Bengaluru'),
('Mumbai South', 'Mumbai'),
('Jaipur New', 'Jaipur');

INSERT INTO customers (customer_name, city) VALUES
('Aarav', 'Chennai'),
('Priya', 'Bengaluru'),
('Rohan', 'Mumbai'),
('Meera', 'Chennai'),
('Karthik', 'Delhi');

INSERT INTO loans (customer_id, branch_id, loan_amount, overdue_instalments, status) VALUES
(1, 1, 500000.00, 4, 'ACTIVE'),
(1, 2, 300000.00, 0, 'ACTIVE'),
(2, 2, 700000.00, 5, 'ACTIVE'),
(3, 3, 200000.00, 1, 'ACTIVE'),
(4, 1, 150000.00, 0, 'CLOSED');

INSERT INTO repayments (loan_id, paid_amount, paid_date) VALUES
(1, 25000.00, DATE_SUB(CURDATE(), INTERVAL 90 DAY)),
(2, 20000.00, DATE_SUB(CURDATE(), INTERVAL 15 DAY)),
(3, 35000.00, DATE_SUB(CURDATE(), INTERVAL 100 DAY)),
(4, 15000.00, DATE_SUB(CURDATE(), INTERVAL 10 DAY));

INSERT INTO guarantors (loan_id, guarantor_customer_id) VALUES
(3, 1),
(4, 5);

/*
output
Setup complete: 4 branches (Jaipur New has 0 loans), 5 customers (Karthik is non-borrower guarantor; Aarav is both borrower and guarantor), 5 loans, 4 repayments.

we created the bank loan portfolio tables with branches customers loans repayments and guarantors
the sample rows include overdue loans multi branch borrowers self guarantors and a branch with zero loans
*/
