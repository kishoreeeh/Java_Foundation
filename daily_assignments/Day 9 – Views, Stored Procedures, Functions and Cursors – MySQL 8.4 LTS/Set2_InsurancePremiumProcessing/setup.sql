CREATE DATABASE IF NOT EXISTS insurance_processing_db;
USE insurance_processing_db;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL,
    email VARCHAR(100) NOT NULL,
    pan_number VARCHAR(20) NOT NULL,
    phone VARCHAR(20) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE policies (
    policy_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_no VARCHAR(20) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    base_premium DECIMAL(10, 2) NOT NULL,
    claim_free_years INT NOT NULL DEFAULT 0,
    due_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

CREATE TABLE claims (
    claim_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT NOT NULL,
    claim_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
) ENGINE=InnoDB;

CREATE TABLE policy_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT NOT NULL,
    action_note VARCHAR(120) NOT NULL,
    logged_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO customers (customer_name, email, pan_number, phone) VALUES
('Aarav', 'aarav@mail.com', 'ABCDE1234F', '9876500001'),
('Priya', 'priya@mail.com', 'FGHIJ5678K', '9876500002'),
('Rohan', 'rohan@mail.com', 'LMNOP9012Q', '9876500003');

INSERT INTO policies (policy_no, customer_id, base_premium, claim_free_years, due_date, status) VALUES
('POL-501', 1, 10000.00, 3, DATE_ADD(CURDATE(), INTERVAL 15 DAY), 'ACTIVE'),
('POL-502', 2, 15000.00, 1, DATE_ADD(CURDATE(), INTERVAL 25 DAY), 'ACTIVE'),
('POL-503', 3, 12000.00, 0, DATE_SUB(CURDATE(), INTERVAL 10 DAY), 'ACTIVE');

INSERT INTO claims (policy_id, claim_status) VALUES
(2, 'PENDING');

/*
output
Setup complete: 3 customers, 3 policies (POL-501 & POL-502 due in 30 days; POL-503 past due; POL-502 has PENDING claim).

we created tables for insurance customers policies claims and policy audit
pol 501 is ready to renew pol 502 has a pending claim and pol 503 is past due for lapsed testing
*/
