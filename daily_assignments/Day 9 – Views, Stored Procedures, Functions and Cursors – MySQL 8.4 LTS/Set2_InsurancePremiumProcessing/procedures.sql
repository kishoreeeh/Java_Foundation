USE insurance_processing_db;

DELIMITER //

CREATE FUNCTION fn_premium_with_no_claim_discount(
    p_base_premium DECIMAL(10, 2),
    p_claim_free_years INT
)
RETURNS DECIMAL(10, 2)
DETERMINISTIC
BEGIN
    DECLARE v_discount_pct DECIMAL(5, 2) DEFAULT 0.00;
    IF p_claim_free_years >= 3 THEN
        SET v_discount_pct = 15.00;
    ELSEIF p_claim_free_years >= 1 THEN
        SET v_discount_pct = 5.00;
    END IF;
    RETURN ROUND(p_base_premium * (1 - v_discount_pct / 100.0), 2);
END //

CREATE PROCEDURE sp_renew_policy(
    IN p_policy_id INT,
    INOUT p_processed_count INT
)
BEGIN
    DECLARE v_status VARCHAR(20);
    DECLARE v_pending_claims INT DEFAULT 0;
    DECLARE v_base DECIMAL(10, 2);
    DECLARE v_years INT;
    DECLARE v_new_premium DECIMAL(10, 2);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT status, base_premium, claim_free_years
    INTO v_status, v_base, v_years
    FROM policies
    WHERE policy_id = p_policy_id
    FOR UPDATE;

    IF v_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Only ACTIVE policies can be renewed';
    END IF;

    SELECT COUNT(*) INTO v_pending_claims
    FROM claims
    WHERE policy_id = p_policy_id AND claim_status = 'PENDING';

    IF v_pending_claims > 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot renew policy with a PENDING claim';
    END IF;

    SET v_new_premium = fn_premium_with_no_claim_discount(v_base, v_years + 1);

    UPDATE policies
    SET base_premium = v_new_premium,
        claim_free_years = v_years + 1,
        due_date = DATE_ADD(due_date, INTERVAL 1 YEAR)
    WHERE policy_id = p_policy_id;

    INSERT INTO policy_audit (policy_id, action_note)
    VALUES (p_policy_id, CONCAT('Renewed with premium ', v_new_premium));

    SET p_processed_count = p_processed_count + 1;

    COMMIT;
END //

DELIMITER ;

SELECT policy_no,
       base_premium,
       claim_free_years,
       fn_premium_with_no_claim_discount(base_premium, claim_free_years) AS discounted_premium
FROM policies;

SET @cnt = 0;
CALL sp_renew_policy(1, @cnt);
SELECT @cnt AS processed_count;

CALL sp_renew_policy(2, @cnt);

/*
output
Discount report: POL-501 -> 8500.00 (15% NCD), POL-502 -> 14250.00 (5% NCD), POL-503 -> 12000.00 (0% NCD).
CALL sp_renew_policy(1, @cnt): Renewed POL-501 (8500.00, due_date + 1 year), @cnt = 1.
CALL sp_renew_policy(2, @cnt): ERROR 1644 (45000): Cannot renew policy with a PENDING claim (rolled back, @cnt stays 1).

we created fn_premium_with_no_claim_discount to compute tiered discounts from claim free years
sp_renew_policy checks active status and pending claims inside a transaction and updates the inout counter
when a pending claim exists the exit handler rolls back cleanly and keeps the processed count unchanged
*/
