USE insurance_processing_db;

DELIMITER //

CREATE PROCEDURE sp_lapse_overdue_policies_cursor()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_policy_id INT;

    DECLARE cur_lapsed CURSOR FOR
        SELECT policy_id
        FROM policies
        WHERE status = 'ACTIVE' AND due_date < CURDATE();

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    OPEN cur_lapsed;
    lapse_loop: LOOP
        FETCH cur_lapsed INTO v_policy_id;
        IF v_done = 1 THEN
            LEAVE lapse_loop;
        END IF;
        UPDATE policies SET status = 'LAPSED' WHERE policy_id = v_policy_id;
        INSERT INTO policy_audit (policy_id, action_note)
        VALUES (v_policy_id, 'Marked LAPSED by cursor job');
    END LOOP;
    CLOSE cur_lapsed;
END //

DELIMITER ;

CALL sp_lapse_overdue_policies_cursor();

INSERT INTO policy_audit (policy_id, action_note)
SELECT policy_id, 'Marked LAPSED by set-based job'
FROM policies
WHERE status = 'ACTIVE' AND due_date < CURDATE();

UPDATE policies
SET status = 'LAPSED'
WHERE status = 'ACTIVE' AND due_date < CURDATE();

SELECT policy_id, policy_no, status FROM policies;
SELECT * FROM policy_audit;

/*
output
Cursor marked POL-503 as LAPSED and wrote 1 audit row in policy_audit.
Set-based INSERT ... SELECT + UPDATE performs the same batch update in two single-pass statements.

we built a cursor procedure with a not found handler to lapse overdue policies and log each update
we then wrote the set based insert select and update equivalent without row by row looping
both give the exact same policy status and audit history
*/
