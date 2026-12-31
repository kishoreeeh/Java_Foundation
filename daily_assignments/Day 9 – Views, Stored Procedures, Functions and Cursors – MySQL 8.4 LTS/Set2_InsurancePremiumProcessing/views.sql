USE insurance_processing_db;

CREATE OR REPLACE VIEW vw_policy_due AS
SELECT p.policy_id,
       p.policy_no,
       c.customer_name,
       c.email,
       p.base_premium,
       p.due_date,
       p.status
FROM policies p
INNER JOIN customers c ON p.customer_id = c.customer_id
WHERE p.status = 'ACTIVE'
  AND p.due_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY);

SELECT * FROM vw_policy_due;

/*
output
vw_policy_due returns POL-501 (Aarav) and POL-502 (Priya) without exposing pan_number or phone.

we created vw_policy_due to display policies due in the next 30 days with customer name and email
sensitive customer columns like pan number and phone number stay hidden from the view
*/
