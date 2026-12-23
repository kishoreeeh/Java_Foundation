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
