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
