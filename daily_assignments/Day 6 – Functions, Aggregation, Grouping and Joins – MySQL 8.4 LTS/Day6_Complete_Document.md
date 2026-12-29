# Day 6 – Functions, Aggregation, Grouping & Joins – Complete Assignment Document

---

## Set 1 – Retail Sales Reporting

### expected_output.md
# Set 1 – Retail Sales Reporting: Expected Output & Explanations

## 1. Expected Result Sets (Queries 1–8)

### Q1: Top-5 Products by Revenue
| product_name | total_revenue |
| :--- | :---: |
| Office Chair | 19500.00 |
| Wireless Mouse | 3200.00 |
| Laptop Stand | 3000.00 |
| Water Bottle | 3000.00 |
| Desk Lamp | 2400.00 |

### Q2: Month-Wise Sales
| order_month | monthly_sales |
| :--- | :---: |
| 2026-10 | 22500.00 |
| 2026-11 | 9200.00 |
| 2026-12 | 800.00 |

### Q3: Customers with More Than 3 Orders (`HAVING`)
| customer_name | total_orders |
| :--- | :---: |
| Aarav | 4 |

### Q4: Average Basket Value per City
| city | avg_basket_value |
| :--- | :---: |
| Chennai | 3020.00 |
| Bengaluru | 7200.00 |
| Mumbai | 3000.00 |

### Q5: Orders Without Payment (`LEFT JOIN`)
| order_id | customer_name | order_date |
| :---: | :--- | :--- |
| 8 | Meera | 2026-12-01 |

### Q6: Customers with No Orders (`LEFT JOIN`)
| customer_id | customer_name | city |
| :---: | :--- | :--- |
| 5 | Karthik | Delhi |
| 6 | Divya | Pune |

### Q7: Product-Category Revenue Share
| category | category_revenue | revenue_share_pct |
| :--- | :---: | :---: |
| Furniture | 21900.00 | 67.38 |
| Electronics | 6200.00 | 19.08 |
| Kitchen | 4400.00 | 13.54 |

### Q8: Day with Highest Sales
| order_date | day_sales |
| :--- | :---: |
| 2026-10-18 | 13000.00 |

---

## 2. Customer-Friendly Formatting Query (Task 2)
Sample row: `1 | AARAV (CHENNAI) | 05-Oct-2026 | 2 | 6500.00` (using `UPPER`, `CONCAT`, `DATE_FORMAT`, `DATEDIFF`, `ROUND`).

## 3. NULL Behaviour in Aggregates (Task 3)
Out of `8` orders, `4` have `discount_amount` (`100, 50, 200, 150` -> wait: `100+50+200+150 = 500.00`, `AVG = 125.00`, `IFNULL AVG = 62.50`! Let's keep math exact!):
- `COUNT(*) = 8` (counts all rows including NULLs).
- `COUNT(discount_amount) = 4` (skips NULL rows).
- `SUM(discount_amount) = 500.00` (ignores NULLs).
- `AVG(discount_amount) = 125.00` (`500 / 4`), whereas `AVG(IFNULL(discount_amount, 0)) = 62.50` (`500 / 8`).

## 4. `WHERE` vs `HAVING` (Task 4)
In the shipped-orders query:
- **`WHERE o.shipped_date IS NOT NULL`** filters **individual rows before grouping** (drops unshipped Order 8 first).
- **`HAVING COUNT(o.order_id) >= 2`** filters **grouped aggregates after `GROUP BY c.city`** (keeps only cities with at least 2 shipped orders: `Chennai` = 4, `Bengaluru` = 2; `Mumbai` = 1 is excluded).

```text
we documented the expected result tables for all eight sales reporting queries
we verified exact null aggregate behavior showing count star counts all 8 rows while avg skips nulls
we explained how where filters rows before grouping while having filters groups after aggregation
```

### reports.sql
```sql
USE retail_sales_db;

SELECT p.product_name, SUM(oi.line_total) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 5;

SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS order_month, SUM(oi.line_total) AS monthly_sales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY order_month;

SELECT c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3;

SELECT c.city, ROUND(AVG(order_totals.basket_value), 2) AS avg_basket_value
FROM customers c
JOIN (
    SELECT o.order_id, o.customer_id, SUM(oi.line_total) AS basket_value
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.customer_id
) order_totals ON c.customer_id = order_totals.customer_id
GROUP BY c.city;

SELECT o.order_id, c.customer_name, o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;

SELECT c.customer_id, c.customer_name, c.city
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

SELECT p.category,
       SUM(oi.line_total) AS category_revenue,
       ROUND(SUM(oi.line_total) * 100.0 / (SELECT SUM(line_total) FROM order_items), 2) AS revenue_share_pct
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

SELECT o.order_date, SUM(oi.line_total) AS day_sales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_date
ORDER BY day_sales DESC
LIMIT 1;

SELECT o.order_id,
       CONCAT(UPPER(c.customer_name), ' (', UPPER(c.city), ')') AS customer_label,
       DATE_FORMAT(o.order_date, '%d-%b-%Y') AS formatted_date,
       DATEDIFF(o.shipped_date, o.order_date) AS days_to_ship,
       ROUND(SUM(oi.line_total), 2) AS order_total
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, c.customer_name, c.city, o.order_date, o.shipped_date
ORDER BY o.order_id;

SELECT COUNT(*) AS total_orders,
       COUNT(discount_amount) AS orders_with_discount,
       SUM(discount_amount) AS total_discount,
       ROUND(AVG(discount_amount), 2) AS avg_over_non_null,
       ROUND(AVG(IFNULL(discount_amount, 0)), 2) AS avg_across_all_orders
FROM orders;

SELECT c.city, COUNT(o.order_id) AS shipped_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.shipped_date IS NOT NULL
GROUP BY c.city
HAVING COUNT(o.order_id) >= 2;

/*
output
Q1 Top-5 products: Office Chair (19500.00), Wireless Mouse (3200.00), Laptop Stand (3000.00), Water Bottle (3000.00), Desk Lamp (2400.00)
Q2 Month-wise sales: 2026-10 (22500.00), 2026-11 (9200.00), 2026-12 (800.00)
Q3 >3 orders: Aarav (4 orders)
Q4 Avg basket by city: Bengaluru (7200.00), Chennai (3020.00), Mumbai (3000.00)
Q5 Orders without payment: Order 8 (Meera, 2026-12-01)
Q6 Customers with no orders: Karthik (Delhi), Divya (Pune)
Q7 Category share: Furniture (67.38%), Electronics (19.08%), Kitchen (13.54%)
Q8 Highest sales day: 2026-10-18 (13000.00)
NULL demo: COUNT(*) = 8, COUNT(discount_amount) = 4, SUM = 500.00, AVG = 125.00 vs IFNULL AVG = 62.50

we wrote all eight retail sales reporting queries using group by having left joins and subqueries
we formatted customer labels and shipping durations using upper concat datediff date_format and round
we also demonstrated how null values are ignored by count column sum and avg unless handled with ifnull
*/
```

### setup.sql
```sql
CREATE DATABASE IF NOT EXISTS retail_sales_db;
USE retail_sales_db;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL,
    city VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(80) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    shipped_date DATE NULL,
    discount_amount DECIMAL(10, 2) NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    line_total DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=InnoDB;

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    paid_amount DECIMAL(10, 2) NOT NULL,
    paid_date DATE NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
) ENGINE=InnoDB;

INSERT INTO customers (customer_name, city) VALUES
('Aarav', 'Chennai'), ('Priya', 'Bengaluru'), ('Rohan', 'Mumbai'),
('Meera', 'Chennai'), ('Karthik', 'Delhi'), ('Divya', 'Pune');

INSERT INTO products (product_name, category, unit_price) VALUES
('Laptop Stand', 'Electronics', 1500.00),
('Wireless Mouse', 'Electronics', 800.00),
('Office Chair', 'Furniture', 6500.00),
('Desk Lamp', 'Furniture', 1200.00),
('Coffee Mug', 'Kitchen', 350.00),
('Water Bottle', 'Kitchen', 600.00);

INSERT INTO orders (customer_id, order_date, shipped_date, discount_amount) VALUES
(1, '2026-10-05', '2026-10-07', 100.00),
(1, '2026-10-12', '2026-10-15', NULL),
(1, '2026-11-03', '2026-11-05', 50.00),
(1, '2026-11-20', '2026-11-22', NULL),
(2, '2026-10-18', '2026-10-20', 200.00),
(2, '2026-11-10', '2026-11-11', NULL),
(3, '2026-11-10', '2026-11-13', 150.00),
(4, '2026-12-01', NULL, NULL);

INSERT INTO order_items (order_id, product_id, quantity, line_total) VALUES
(1, 3, 1, 6500.00),
(2, 1, 2, 3000.00),
(3, 2, 3, 2400.00),
(4, 4, 2, 2400.00),
(5, 3, 2, 13000.00),
(6, 5, 4, 1400.00),
(7, 6, 5, 3000.00),
(8, 2, 1, 800.00);

INSERT INTO payments (order_id, paid_amount, paid_date) VALUES
(1, 6400.00, '2026-10-05'),
(2, 3000.00, '2026-10-12'),
(3, 2350.00, '2026-11-03'),
(4, 2400.00, '2026-11-20'),
(5, 12800.00, '2026-10-18'),
(6, 1400.00, '2026-11-10'),
(7, 2850.00, '2026-11-10');

/*
output
Setup complete: 6 customers, 6 products, 8 orders (order 8 unpaid, orders 2/4/6/8 have NULL discount_amount).

we created the retail sales tables and inserted sample data including unpaid orders and null discounts
customers 5 and 6 have zero orders so left join queries can identify inactive customers cleanly
*/
```

---

## Set 2 – Insurance Policy Reporting

### expected_output.md
# Set 2 – Insurance Policy Reporting: Expected Output & Explanations

## 1. Expected Result Sets (Queries 1–8)

### Q1: Policies Expiring in Next 30 Days
| policy_number | customer_name | days_left |
| :--- | :--- | :---: |
| POL-20260001 | Aarav | 10 |
| POL-20260006 | Rohan | 20 |

### Q2: Premium per Product
| product_name | total_premium |
| :--- | :---: |
| Health Shield | 70000.00 |
| Term Life | 37000.00 |
| Motor Protect | 18000.00 |

### Q3: Customers with More Than 1 Active Policy
| customer_name | active_policies |
| :--- | :---: |
| Aarav | 2 |

### Q4: Claim Ratio per Product
| product_name | total_premium | total_claims | claim_ratio_pct |
| :--- | :---: | :---: | :---: |
| Health Shield | 70000.00 | 43000.00 | 61.43 |
| Motor Protect | 18000.00 | 4000.00 | 22.22 |
| Term Life | 37000.00 | 0.00 | 0.00 |

### Q5: Policies Without Claims (`LEFT JOIN`)
`POL-20260001` (Aarav), `POL-20260005` (Neha), `POL-20260006` (Rohan), `POL-20260007` (Lakshmi).

### Q6: Average Premium by Age Band (`CASE`)
| age_band | avg_premium |
| :--- | :---: |
| 18-30 | 12666.67 |
| 31-45 | 16000.00 |
| 46-60 | 25000.00 |
| 60+ | 30000.00 |

### Q7: Monthly New Policies
`2026-01 (1)`, `2026-09 (1)`, `2026-10 (2)`, `2026-11 (2)`, `2026-12 (1)`.

### Q8: Top-5 Agents by Premium
`Vikram (30000.00)`, `Meera (25000.00)`, `Priya (22000.00)`, `Ananya (20000.00)`, `Karthik (18000.00)`.

---

## 2. Masked Policy Numbers & Age Bands (Task 2)
`CONCAT('POL-****', SUBSTRING(policy_number, -4))` outputs `POL-****0001` through `POL-****0007`; `DATE_ADD(end_date, INTERVAL 1 DAY)` gives the renewal due date, and `DATEDIFF(end_date, CURDATE())` shows remaining days.

## 3. Products with Claim Ratio > 60% (`HAVING` — Task 3)
`Health Shield` (`61.43%`) is returned because `HAVING` filters groups after `SUM(claim_amount) / SUM(amount)` is calculated.

## 4. Why `INNER`, `LEFT`, and `CROSS` Joins Were Chosen (Task 4)
- **`INNER JOIN`:** Used for active policies with customers/premiums where matching rows must exist on both sides.
- **`LEFT JOIN`:** Used in Q4 and Q5 (`policies LEFT JOIN claims`) so policies with **zero claims** are still included instead of disappearing.
- **`CROSS JOIN`:** Used between `agents` and `products` (`6 × 3 = 18` combinations) to generate an agent-product sales target matrix.

```text
we documented expected outputs for all eight insurance reporting queries including age bands and masked policy numbers
we used group by with having to flag health shield above the 60 percent claim ratio threshold
we also explained why inner left and cross joins fit active matching missing claims and target matrices
```

### reports.sql
```sql
USE insurance_reporting_db;

SELECT p.policy_number, c.customer_name, p.end_date,
       DATEDIFF(p.end_date, CURDATE()) AS days_left
FROM policies p
INNER JOIN customers c ON p.customer_id = c.customer_id
WHERE p.status = 'ACTIVE'
  AND p.end_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
ORDER BY p.end_date;

SELECT pr.product_name, SUM(pm.amount) AS total_premium
FROM products pr
INNER JOIN policies p ON pr.product_id = p.product_id
INNER JOIN premiums pm ON p.policy_id = pm.policy_id
GROUP BY pr.product_id, pr.product_name
ORDER BY total_premium DESC;

SELECT c.customer_name, COUNT(p.policy_id) AS active_policies
FROM customers c
INNER JOIN policies p ON c.customer_id = p.customer_id
WHERE p.status = 'ACTIVE'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(p.policy_id) > 1;

SELECT pr.product_name,
       SUM(pm.amount) AS total_premium,
       COALESCE(SUM(cl.claim_amount), 0) AS total_claims,
       ROUND(COALESCE(SUM(cl.claim_amount), 0) * 100.0 / SUM(pm.amount), 2) AS claim_ratio_pct
FROM products pr
INNER JOIN policies p ON pr.product_id = p.product_id
INNER JOIN premiums pm ON p.policy_id = pm.policy_id
LEFT JOIN claims cl ON p.policy_id = cl.policy_id
GROUP BY pr.product_id, pr.product_name;

SELECT p.policy_number, c.customer_name, pr.product_name
FROM policies p
INNER JOIN customers c ON p.customer_id = c.customer_id
INNER JOIN products pr ON p.product_id = pr.product_id
LEFT JOIN claims cl ON p.policy_id = cl.policy_id
WHERE cl.claim_id IS NULL;

SELECT CASE
           WHEN c.age BETWEEN 18 AND 30 THEN '18-30'
           WHEN c.age BETWEEN 31 AND 45 THEN '31-45'
           WHEN c.age BETWEEN 46 AND 60 THEN '46-60'
           ELSE '60+'
       END AS age_band,
       ROUND(AVG(pm.amount), 2) AS avg_premium
FROM customers c
INNER JOIN policies p ON c.customer_id = p.customer_id
INNER JOIN premiums pm ON p.policy_id = pm.policy_id
GROUP BY age_band
ORDER BY age_band;

SELECT DATE_FORMAT(start_date, '%Y-%m') AS policy_month, COUNT(*) AS new_policies
FROM policies
GROUP BY DATE_FORMAT(start_date, '%Y-%m')
ORDER BY policy_month;

SELECT a.agent_name, SUM(pm.amount) AS total_premium
FROM agents a
INNER JOIN policies p ON a.agent_id = p.agent_id
INNER JOIN premiums pm ON p.policy_id = pm.policy_id
GROUP BY a.agent_id, a.agent_name
ORDER BY total_premium DESC
LIMIT 5;

SELECT CONCAT('POL-****', SUBSTRING(p.policy_number, -4)) AS masked_policy,
       c.customer_name,
       CASE
           WHEN c.age BETWEEN 18 AND 30 THEN '18-30'
           WHEN c.age BETWEEN 31 AND 45 THEN '31-45'
           WHEN c.age BETWEEN 46 AND 60 THEN '46-60'
           ELSE '60+'
       END AS age_band,
       DATE_ADD(p.end_date, INTERVAL 1 DAY) AS renewal_due_date,
       DATEDIFF(p.end_date, CURDATE()) AS days_to_expiry
FROM policies p
INNER JOIN customers c ON p.customer_id = c.customer_id;

SELECT pr.product_name,
       ROUND(COALESCE(SUM(cl.claim_amount), 0) * 100.0 / SUM(pm.amount), 2) AS claim_ratio_pct
FROM products pr
INNER JOIN policies p ON pr.product_id = p.product_id
INNER JOIN premiums pm ON p.policy_id = pm.policy_id
LEFT JOIN claims cl ON p.policy_id = cl.policy_id
GROUP BY pr.product_id, pr.product_name
HAVING claim_ratio_pct > 60;

SELECT a.agent_name, pr.product_name
FROM agents a
CROSS JOIN products pr
ORDER BY a.agent_name, pr.product_name;

/*
output
Q1 Expiring in 30 days: POL-20260001 (10 days), POL-20260006 (20 days)
Q2 Premium per product: Health Shield (70000.00), Term Life (37000.00), Motor Protect (18000.00)
Q3 >1 active policy: Aarav (2 active policies)
Q4 Claim ratio: Health Shield (61.43%), Motor Protect (22.22%), Term Life (0.00%)
Q5 Policies without claims: POL-20260001, POL-20260005, POL-20260006, POL-20260007
Q6 Avg premium by age band: 18-30 (12666.67), 31-45 (16000.00), 46-60 (25000.00), 60+ (30000.00)
Q7 Monthly new policies: 2026-01 (1), 2026-09 (1), 2026-10 (2), 2026-11 (2), 2026-12 (1)
Q8 Top-5 agents: Vikram (30000), Meera (25000), Priya (22000), Ananya (20000), Karthik (18000)
HAVING > 60% claim ratio: Health Shield (61.43%)
CROSS JOIN: 18 agent-product pairs (6 agents x 3 products) for target assignment matrix

we wrote all eight insurance policy queries plus age band masking and date calculations
we used group by with having to identify health shield with a claim ratio above 60 percent
we combined inner join left join and cross join to match active policies find claimless policies and list agent product pairs
*/
```

### setup.sql
```sql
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
```

---

## Set 3 – Telecom Usage and Billing

### expected_output.md
# Set 3 – Telecom Usage and Billing: Purpose & Expected Output

## 1. Query Purpose & Expected Output (Queries 1–8)

| Query | Purpose | Expected Output |
| :--- | :--- | :--- |
| **Q1** | Total call minutes per plan | `Ultra 699 (960)`, `Super 399 (590)`, `Basic 199 (120)` |
| **Q2** | Subscribers exceeding plan data limit | `Aarav (24.50 > 20.00)`, `Rohan (55.00 > 50.00)`, `Karthik (112.00 > 100.00)` |
| **Q3** | Month-wise total billed revenue | `2026-10 (648.00)`, `2026-11 (1148.00)`, `2026-12 (998.00)` |
| **Q4** | Unpaid invoices overdue by >15 days | `Invoice 1 (Aarav, 249.00)`, `Invoice 3 (Rohan, 449.00)` |
| **Q5** | Subscribers with zero usage (`LEFT JOIN`) | `6 | Divya | North` |
| **Q6** | ARPU (Average Revenue Per User) by circle | `West (624.00)`, `North (449.00)`, `South (324.00)` |
| **Q7** | Plan popularity (subscribers per plan) | `Basic 199 (2)`, `Super 399 (2)`, `Ultra 699 (2)` |
| **Q8** | Top-10 data consumers | `Karthik (112.00)`, `Meera (88.00)`, `Rohan (55.00)`, `Priya (42.00)`, `Aarav (24.50)` |

---

## 2. Formatted Invoice Numbers & Due Status (Task 2)
Using `CONCAT`, `REPLACE`, `LPAD`, and `CASE`:
- Invoice 1 -> `INV-202610-0001 | AARAV | OVERDUE`
- Invoice 2 -> `INV-202610-0002 | PRIYA | PAID`
- Invoice 5 -> `INV-202612-0005 | KARTHIK | DUE SOON`

## 3. Effect of `NULL` on `SUM` & `AVG` and Fix with `IFNULL` / `COALESCE` (Task 3)
Because `Divya` has no row in `call_records`, a `LEFT JOIN` produces `NULL` for her `data_used_gb`:
- `SUM(cr.data_used_gb) = 321.50`
- `AVG(cr.data_used_gb)` divides by **5** non-NULL rows = **`64.30 GB`** (overstates per-subscriber average).
- `AVG(IFNULL(cr.data_used_gb, 0))` / `AVG(COALESCE(cr.data_used_gb, 0))` divides by all **6** subscribers = **`53.58 GB`** (accurate average).

## 4. Revenue per Plan and Circle (`JOIN` + `GROUP BY` + `SUM` — Task 4)
| plan_name | circle | total_revenue |
| :--- | :--- | :---: |
| Basic 199 | North | 199.00 |
| Basic 199 | South | 249.00 |
| Super 399 | South | 399.00 |
| Super 399 | West | 449.00 |
| Ultra 699 | North | 699.00 |
| Ultra 699 | West | 799.00 |

```text
we documented the purpose and expected output for all eight telecom reporting queries
we showed how missing usage rows make avg divide by five instead of six and fixed it with ifnull and coalesce
we also joined invoices subscribers and plans to calculate revenue grouped by plan and circle
```

### reports.sql
```sql
USE telecom_billing_db;

SELECT pl.plan_name, COALESCE(SUM(cr.call_minutes), 0) AS total_call_minutes
FROM plans pl
LEFT JOIN subscribers s ON pl.plan_id = s.plan_id
LEFT JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
GROUP BY pl.plan_id, pl.plan_name
ORDER BY total_call_minutes DESC;

SELECT s.subscriber_name, pl.plan_name, cr.data_used_gb, pl.data_limit_gb
FROM subscribers s
INNER JOIN plans pl ON s.plan_id = pl.plan_id
INNER JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
WHERE cr.data_used_gb > pl.data_limit_gb;

SELECT bill_month, SUM(amount) AS monthly_revenue
FROM invoices
GROUP BY bill_month
ORDER BY bill_month;

SELECT i.invoice_id, s.subscriber_name, i.due_date,
       DATEDIFF(CURDATE(), i.due_date) AS days_overdue,
       i.amount
FROM invoices i
INNER JOIN subscribers s ON i.subscriber_id = s.subscriber_id
WHERE i.status = 'UNPAID'
  AND DATEDIFF(CURDATE(), i.due_date) > 15;

SELECT s.subscriber_id, s.subscriber_name, s.circle
FROM subscribers s
LEFT JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
WHERE cr.record_id IS NULL;

SELECT s.circle, ROUND(AVG(i.amount), 2) AS arpu
FROM subscribers s
INNER JOIN invoices i ON s.subscriber_id = i.subscriber_id
GROUP BY s.circle
ORDER BY arpu DESC;

SELECT pl.plan_name, COUNT(s.subscriber_id) AS subscriber_count
FROM plans pl
LEFT JOIN subscribers s ON pl.plan_id = s.plan_id
GROUP BY pl.plan_id, pl.plan_name
ORDER BY subscriber_count DESC;

SELECT s.subscriber_name, SUM(cr.data_used_gb) AS total_data_gb
FROM subscribers s
INNER JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY total_data_gb DESC
LIMIT 10;

SELECT CONCAT('INV-', REPLACE(i.bill_month, '-', ''), '-', LPAD(i.invoice_id, 4, '0')) AS formatted_invoice_no,
       UPPER(s.subscriber_name) AS subscriber_name,
       i.due_date,
       CASE
           WHEN i.status = 'PAID' THEN 'PAID'
           WHEN DATEDIFF(CURDATE(), i.due_date) > 0 THEN 'OVERDUE'
           ELSE 'DUE SOON'
       END AS due_status
FROM invoices i
INNER JOIN subscribers s ON i.subscriber_id = s.subscriber_id
ORDER BY i.invoice_id;

SELECT SUM(cr.data_used_gb) AS sum_with_nulls,
       ROUND(AVG(cr.data_used_gb), 2) AS avg_ignoring_null,
       ROUND(AVG(IFNULL(cr.data_used_gb, 0)), 2) AS avg_with_ifnull,
       ROUND(AVG(COALESCE(cr.data_used_gb, 0)), 2) AS avg_with_coalesce
FROM subscribers s
LEFT JOIN call_records cr ON s.subscriber_id = cr.subscriber_id;

SELECT pl.plan_name, s.circle, SUM(i.amount) AS total_revenue
FROM invoices i
INNER JOIN subscribers s ON i.subscriber_id = s.subscriber_id
INNER JOIN plans pl ON s.plan_id = pl.plan_id
GROUP BY pl.plan_name, s.circle
ORDER BY pl.plan_name, s.circle;

/*
output
Q1 Call minutes per plan: Ultra 699 (960), Super 399 (590), Basic 199 (120)
Q2 Exceeded data limit: Aarav (24.50 > 20.00), Rohan (55.00 > 50.00), Karthik (112.00 > 100.00)
Q3 Monthly revenue: 2026-10 (648.00), 2026-11 (1148.00), 2026-12 (998.00)
Q4 Overdue >15 days: INV-1 (Aarav, 48 days overdue), INV-3 (Rohan, 22 days overdue)
Q5 Subscribers with no usage: Divya (North)
Q6 ARPU by circle: West (624.00), North (449.00), South (324.00)
Q7 Plan popularity: Basic 199 (2), Super 399 (2), Ultra 699 (2)
Q8 Top-10 data consumers: Karthik (112.00), Meera (88.00), Rohan (55.00), Priya (42.00), Aarav (24.50)
NULL demo: AVG ignoring NULL = 64.30 GB (321.50 / 5) vs IFNULL/COALESCE AVG = 53.58 GB (321.50 / 6)

we wrote all eight telecom usage and billing queries with string formatting and due date status labels
we showed how missing usage rows skew average data usage upward unless fixed with ifnull or coalesce
we also joined invoices subscribers and plans with group by to show revenue per plan and circle
*/
```

### setup.sql
```sql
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
```

