USE telecom_followup_db;

DELIMITER //

CREATE FUNCTION fn_validity_days_left(p_expiry_date DATE)
RETURNS INT
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    RETURN GREATEST(DATEDIFF(p_expiry_date, CURDATE()), 0);
END //

CREATE PROCEDURE sp_recharge(
    IN p_sub_id INT,
    IN p_amount DECIMAL(10, 2),
    IN p_plan_code VARCHAR(20),
    OUT p_new_balance DECIMAL(10, 2)
)
BEGIN
    DECLARE v_plan_active BOOLEAN DEFAULT FALSE;
    DECLARE v_validity INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Recharge amount must be positive';
    END IF;

    SELECT is_active, validity_days INTO v_plan_active, v_validity
    FROM plans
    WHERE plan_code = p_plan_code;

    IF v_plan_active IS NULL OR v_plan_active = FALSE THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Selected recharge plan is invalid or inactive';
    END IF;

    START TRANSACTION;

    UPDATE subscribers
    SET balance = balance + p_amount,
        plan_code = p_plan_code,
        expiry_date = DATE_ADD(GREATEST(expiry_date, CURDATE()), INTERVAL v_validity DAY)
    WHERE subscriber_id = p_sub_id;

    INSERT INTO recharge_history (subscriber_id, plan_code, recharge_amount)
    VALUES (p_sub_id, p_plan_code, p_amount);

    SELECT balance INTO p_new_balance
    FROM subscribers
    WHERE subscriber_id = p_sub_id;

    COMMIT;
END //

DELIMITER ;

SELECT subscriber_name, expiry_date, fn_validity_days_left(expiry_date) AS days_left
FROM vw_prepaid_subscribers;

SET @bal = 0.00;
CALL sp_recharge(1, 199.00, 'PRE-199', @bal);
SELECT @bal AS updated_balance;

CALL sp_recharge(1, 99.00, 'OLD-99', @bal);

/*
output
fn_validity_days_left: Aarav (10), Priya (40), Rohan (3).
CALL sp_recharge(1, 199.00, 'PRE-199', @bal): @bal = 224.00, recharge_history row added.
CALL sp_recharge(1, 99.00, 'OLD-99', @bal): ERROR 1644 (45000): Selected recharge plan is invalid or inactive (rolled back).

we wrote fn_validity_days_left to compute remaining prepaid validity days inside select statements
sp_recharge validates amount and active plan updates subscriber balance and inserts history atomically
when an inactive plan is passed the exit handler rolls back and raises sqlstate 45000
*/
