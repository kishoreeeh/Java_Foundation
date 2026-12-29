CREATE DATABASE IF NOT EXISTS telecom_billing_db;
USE telecom_billing_db;

CREATE TABLE plans (
    plan_id INT AUTO_INCREMENT PRIMARY KEY,
    plan_name VARCHAR(50) NOT NULL,
    monthly_fee DECIMAL(10, 2) NOT NULL,
    data_limit_gb DECIMAL(10, 2) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE subscribers (
    subscriber_id INT AUTO_INCREMENT PRIMARY KEY,
    subscriber_name VARCHAR(80) NOT NULL,
    plan_id INT NOT NULL,
    circle VARCHAR(40) NOT NULL,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
) ENGINE=InnoDB;

CREATE TABLE call_records (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    subscriber_id INT NOT NULL,
    call_minutes INT NOT NULL,
    data_used_gb DECIMAL(10, 2) NULL,
    usage_month VARCHAR(7) NOT NULL,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
) ENGINE=InnoDB;

CREATE TABLE invoices (
    invoice_id INT AUTO_INCREMENT PRIMARY KEY,
    subscriber_id INT NOT NULL,
    bill_month VARCHAR(7) NOT NULL,
    due_date DATE NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
) ENGINE=InnoDB;

INSERT INTO plans (plan_name, monthly_fee, data_limit_gb) VALUES
('Basic 199', 199.00, 20.00),
('Super 399', 399.00, 50.00),
('Ultra 699', 699.00, 100.00);

INSERT INTO subscribers (subscriber_name, plan_id, circle) VALUES
('Aarav', 1, 'South'),
('Priya', 2, 'South'),
('Rohan', 2, 'West'),
('Meera', 3, 'North'),
('Karthik', 3, 'West'),
('Divya', 1, 'North');

INSERT INTO call_records (subscriber_id, call_minutes, data_used_gb, usage_month) VALUES
(1, 120, 24.50, '2026-11'),
(2, 310, 42.00, '2026-11'),
(3, 280, 55.00, '2026-11'),
(4, 450, 88.00, '2026-11'),
(5, 510, 112.00, '2026-11');

INSERT INTO invoices (subscriber_id, bill_month, due_date, amount, status) VALUES
(1, '2026-10', '2026-11-05', 249.00, 'UNPAID'),
(2, '2026-10', '2026-11-05', 399.00, 'PAID'),
(3, '2026-11', '2026-12-01', 449.00, 'UNPAID'),
(4, '2026-11', '2026-12-10', 699.00, 'PAID'),
(5, '2026-12', '2026-12-28', 799.00, 'UNPAID'),
(6, '2026-12', '2026-12-28', 199.00, 'PAID');

/*
output
Setup complete: 3 plans, 6 subscribers (Divya has 0 usage rows), 5 call_records, 6 invoices (2 overdue > 15 days).

we created the telecom plans subscribers call records and invoices tables and loaded sample data
subscriber divya has no rows in call records so left join and null aggregation queries can be tested clearly
*/
