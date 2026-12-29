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
