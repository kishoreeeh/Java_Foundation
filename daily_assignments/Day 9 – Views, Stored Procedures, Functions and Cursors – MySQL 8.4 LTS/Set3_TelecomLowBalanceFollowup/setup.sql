CREATE DATABASE IF NOT EXISTS telecom_followup_db;
USE telecom_followup_db;

CREATE TABLE plans (
    plan_code VARCHAR(20) PRIMARY KEY,
    plan_name VARCHAR(60) NOT NULL,
    plan_type VARCHAR(20) NOT NULL,
    validity_days INT NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE subscribers (
    subscriber_id INT AUTO_INCREMENT PRIMARY KEY,
    subscriber_name VARCHAR(80) NOT NULL,
    mobile_no VARCHAR(20) NOT NULL UNIQUE,
    id_proof_no VARCHAR(30) NOT NULL,
    plan_code VARCHAR(20) NOT NULL,
    balance DECIMAL(10, 2) NOT NULL,
    expiry_date DATE NOT NULL,
    FOREIGN KEY (plan_code) REFERENCES plans(plan_code)
) ENGINE=InnoDB;

CREATE TABLE recharge_history (
    recharge_id INT AUTO_INCREMENT PRIMARY KEY,
    subscriber_id INT NOT NULL,
    plan_code VARCHAR(20) NOT NULL,
    recharge_amount DECIMAL(10, 2) NOT NULL,
    recharged_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
) ENGINE=InnoDB;

CREATE TABLE notifications (
    notification_id INT AUTO_INCREMENT PRIMARY KEY,
    subscriber_id INT NOT NULL,
    message VARCHAR(150) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO plans VALUES
('PRE-199', 'Prepaid Saver 199', 'PREPAID', 28, TRUE),
('PRE-399', 'Prepaid Max 399', 'PREPAID', 56, TRUE),
('POST-799', 'Postpaid Gold 799', 'POSTPAID', 30, TRUE),
('OLD-99', 'Retired Pack', 'PREPAID', 14, FALSE);

INSERT INTO subscribers (subscriber_name, mobile_no, id_proof_no, plan_code, balance, expiry_date) VALUES
('Aarav', '9900000001', 'ID-1001', 'PRE-199', 25.00, DATE_ADD(CURDATE(), INTERVAL 10 DAY)),
('Priya', '9900000002', 'ID-1002', 'PRE-399', 180.00, DATE_ADD(CURDATE(), INTERVAL 40 DAY)),
('Rohan', '9900000003', 'ID-1003', 'PRE-199', 12.50, DATE_ADD(CURDATE(), INTERVAL 3 DAY)),
('Meera', '9900000004', 'ID-1004', 'POST-799', 0.00, DATE_ADD(CURDATE(), INTERVAL 20 DAY));

INSERT INTO recharge_history (subscriber_id, plan_code, recharge_amount) VALUES
(1, 'PRE-199', 199.00),
(2, 'PRE-399', 399.00),
(3, 'PRE-199', 199.00);

/*
output
Setup complete: 4 plans (1 inactive), 4 subscribers (Aarav & Rohan prepaid < 50 balance; Meera is postpaid), 3 recharge rows.

we created telecom plans subscribers recharge history and notifications tables
we included prepaid subscribers below 50 units and a postpaid subscriber to test view filtering and alerts
*/
