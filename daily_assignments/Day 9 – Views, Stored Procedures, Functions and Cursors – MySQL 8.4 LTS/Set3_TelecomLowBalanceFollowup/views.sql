USE telecom_followup_db;

CREATE OR REPLACE VIEW vw_prepaid_subscribers AS
SELECT s.subscriber_id,
       s.subscriber_name,
       s.mobile_no,
       s.plan_code,
       s.balance,
       s.expiry_date
FROM subscribers s
INNER JOIN plans p ON s.plan_code = p.plan_code
WHERE p.plan_type = 'PREPAID';

CREATE OR REPLACE VIEW vw_recharge_summary AS
SELECT s.subscriber_id,
       s.subscriber_name,
       COUNT(r.recharge_id) AS total_recharges,
       COALESCE(SUM(r.recharge_amount), 0.00) AS total_recharged_amount
FROM subscribers s
INNER JOIN plans p ON s.plan_code = p.plan_code
LEFT JOIN recharge_history r ON s.subscriber_id = r.subscriber_id
WHERE p.plan_type = 'PREPAID'
GROUP BY s.subscriber_id, s.subscriber_name;

SELECT * FROM vw_prepaid_subscribers;
SELECT * FROM vw_recharge_summary;

/*
output
vw_prepaid_subscribers: shows Aarav, Priya, and Rohan (hides postpaid Meera and sensitive id_proof_no).
vw_recharge_summary: Aarav (1, 199.00), Priya (1, 399.00), Rohan (1, 199.00).

we created two views filtering strictly to prepaid subscribers so postpaid users stay excluded
sensitive columns like id proof number are omitted from both views
*/
