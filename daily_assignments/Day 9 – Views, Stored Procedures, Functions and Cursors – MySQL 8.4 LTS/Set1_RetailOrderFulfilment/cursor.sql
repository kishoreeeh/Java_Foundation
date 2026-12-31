USE order_fulfilment_db;

DELIMITER //

CREATE PROCEDURE sp_flag_pending_orders_cursor()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_order_id INT;
    DECLARE v_order_no VARCHAR(20);

    DECLARE cur_pending CURSOR FOR
        SELECT order_id, order_no
        FROM orders
        WHERE status = 'PENDING'
          AND DATEDIFF(CURDATE(), order_date) > 3;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    OPEN cur_pending;
    read_loop: LOOP
        FETCH cur_pending INTO v_order_id, v_order_no;
        IF v_done = 1 THEN
            LEAVE read_loop;
        END IF;
        INSERT INTO order_followups (order_id, followup_note)
        VALUES (v_order_id, CONCAT('Cursor followup for delayed order ', v_order_no));
    END LOOP;
    CLOSE cur_pending;
END //

DELIMITER ;

CALL sp_flag_pending_orders_cursor();

INSERT INTO order_followups (order_id, followup_note)
SELECT order_id, CONCAT('Set-based followup for delayed order ', order_no)
FROM orders
WHERE status = 'PENDING'
  AND DATEDIFF(CURDATE(), order_date) > 3;

SELECT * FROM order_followups;

/*
output
Cursor procedure inserted 2 rows (ORD-1001 and ORD-1002).
Set-based INSERT ... SELECT inserted the same 2 rows in one statement.

we wrote a cursor procedure with a not found handler to loop through orders pending over three days
we then replaced the row by row cursor loop with one set based insert select query
both produce the exact same followup rows while the set based query runs with far less overhead
*/
