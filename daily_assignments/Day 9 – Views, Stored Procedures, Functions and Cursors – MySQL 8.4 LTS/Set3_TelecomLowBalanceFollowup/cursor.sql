USE telecom_followup_db;

DELIMITER //

CREATE PROCEDURE sp_notify_low_balance_cursor()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_sub_id INT;
    DECLARE v_name VARCHAR(80);
    DECLARE v_bal DECIMAL(10, 2);

    DECLARE cur_low CURSOR FOR
        SELECT subscriber_id, subscriber_name, balance
        FROM subscribers
        WHERE balance < 50.00;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    OPEN cur_low;
    notify_loop: LOOP
        FETCH cur_low INTO v_sub_id, v_name, v_bal;
        IF v_done = 1 THEN
            LEAVE notify_loop;
        END IF;
        INSERT INTO notifications (subscriber_id, message)
        VALUES (v_sub_id, CONCAT('Cursor alert: Low balance ', v_bal, ' for ', v_name));
    END LOOP;
    CLOSE cur_low;
END //

DELIMITER ;

SET @t1 = NOW(6);
CALL sp_notify_low_balance_cursor();
SELECT TIMESTAMPDIFF(MICROSECOND, @t1, NOW(6)) AS cursor_time_us;

SET @t2 = NOW(6);
INSERT INTO notifications (subscriber_id, message)
SELECT subscriber_id, CONCAT('Set-based alert: Low balance ', balance, ' for ', subscriber_name)
FROM subscribers
WHERE balance < 50.00;
SELECT TIMESTAMPDIFF(MICROSECOND, @t2, NOW(6)) AS set_based_time_us;

SELECT * FROM notifications;

/*
output
Cursor loop and INSERT ... SELECT both inserted alerts for low-balance subscribers (Rohan 12.50, Meera 0.00; Aarav 224.00 if recharged).
Set-based INSERT ... SELECT executes in a single engine pass and avoids per-row cursor overhead as subscriber volume grows.

we created a cursor procedure with a not found handler to insert low balance alerts row by row
we measured execution microseconds for both the cursor call and a single insert select query
the set based insert select stays cleaner and scales much faster as subscribers increase
*/
