CREATE DATABASE IF NOT EXISTS insurance_reporting_db;
USE insurance_reporting_db;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE agents (
    agent_id INT AUTO_INCREMENT PRIMARY KEY,
    agent_name VARCHAR(80) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL,
    age INT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE policies (
    policy_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_number VARCHAR(20) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    agent_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
) ENGINE=InnoDB;

CREATE TABLE premiums (
    premium_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT NOT NULL,
    amount DECIMAL(12, 2) NOT NULL,
    paid_date DATE NOT NULL,
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
) ENGINE=InnoDB;

CREATE TABLE claims (
    claim_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT NOT NULL,
    claim_amount DECIMAL(12, 2) NOT NULL,
    claim_date DATE NOT NULL,
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
) ENGINE=InnoDB;

INSERT INTO products (product_name) VALUES
('Term Life'), ('Health Shield'), ('Motor Protect');

INSERT INTO agents (agent_name) VALUES
('Ananya'), ('Karthik'), ('Priya'), ('Rohan'), ('Meera'), ('Vikram');

INSERT INTO customers (customer_name, age) VALUES
('Aarav', 28), ('Diya', 35), ('Kabir', 42),
('Neha', 52), ('Rohan', 24), ('Lakshmi', 63);

INSERT INTO policies (policy_number, customer_id, product_id, agent_id, start_date, end_date, status) VALUES
('POL-20260001', 1, 1, 1, '2026-10-01', DATE_ADD(CURDATE(), INTERVAL 10 DAY), 'ACTIVE'),
('POL-20260002', 1, 2, 2, '2026-11-10', '2027-11-09', 'ACTIVE'),
('POL-20260003', 2, 2, 3, '2026-10-15', '2027-10-14', 'ACTIVE'),
('POL-20260004', 3, 3, 4, '2026-11-05', '2027-11-04', 'ACTIVE'),
('POL-20260005', 4, 1, 5, '2026-12-01', '2027-11-30', 'ACTIVE'),
('POL-20260006', 5, 3, 1, '2026-01-10', DATE_ADD(CURDATE(), INTERVAL 20 DAY), 'ACTIVE'),
('POL-20260007', 6, 2, 6, '2026-09-12', '2027-09-11', 'ACTIVE');

INSERT INTO premiums (policy_id, amount, paid_date) VALUES
(1, 12000.00, '2026-10-01'),
(2, 18000.00, '2026-11-10'),
(3, 22000.00, '2026-10-15'),
(4, 10000.00, '2026-11-05'),
(5, 25000.00, '2026-12-01'),
(6, 8000.00, '2026-01-10'),
(7, 30000.00, '2026-09-12');

INSERT INTO claims (policy_id, claim_amount, claim_date) VALUES
(2, 15000.00, '2026-11-25'),
(3, 28000.00, '2026-11-30'),
(4, 4000.00, '2026-12-05');

/*
output
Setup complete: 3 products, 6 agents, 6 customers, 7 active policies, 7 premium payments, 3 claims.

we created the insurance tables and seeded sample policies expiring within 30 days plus premium and claim rows
health shield includes claims totaling 43000 against 70000 in premiums so the above 60 percent claim ratio check triggers clearly
*/
