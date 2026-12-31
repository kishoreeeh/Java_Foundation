USE order_fulfilment_db;

DELIMITER //

CREATE FUNCTION fn_order_total_with_tax(p_subtotal DECIMAL(10, 2), p_tax_pct DECIMAL(5, 2))
RETURNS DECIMAL(10, 2)
DETERMINISTIC
BEGIN
    RETURN ROUND(p_subtotal + (p_subtotal * p_tax_pct / 100.0), 2);
END //

CREATE PROCEDURE sp_place_order(
    IN p_customer_id INT,
    IN p_product_id INT,
    IN p_qty INT,
    OUT p_order_no VARCHAR(20)
)
BEGIN
    DECLARE v_stock INT DEFAULT 0;
    DECLARE v_price DECIMAL(10, 2) DEFAULT 0.00;
    DECLARE v_order_id INT;
    DECLARE v_line_total DECIMAL(10, 2);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_qty <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Order quantity must be greater than zero';
    END IF;

    START TRANSACTION;

    SELECT stock_qty, selling_price INTO v_stock, v_price
    FROM products
    WHERE product_id = p_product_id
    FOR UPDATE;

    IF v_stock < p_qty THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Insufficient product stock to place order';
    END IF;

    SET v_line_total = v_price * p_qty;
    SET p_order_no = CONCAT('ORD-', 1000 + (SELECT IFNULL(MAX(order_id), 0) + 1 FROM orders));

    INSERT INTO orders (order_no, customer_id, order_date, status, total_amount)
    VALUES (p_order_no, p_customer_id, CURDATE(), 'CONFIRMED', v_line_total);

    SET v_order_id = LAST_INSERT_ID();

    INSERT INTO order_lines (order_id, product_id, qty, line_total)
    VALUES (v_order_id, p_product_id, p_qty, v_line_total);

    UPDATE products
    SET stock_qty = stock_qty - p_qty
    WHERE product_id = p_product_id;

    COMMIT;
END //

DELIMITER ;

SELECT order_no, total_amount, fn_order_total_with_tax(total_amount, 18.00) AS total_with_18pct_gst
FROM orders;

SET @out_order_no = '';
CALL sp_place_order(1, 1, 3, @out_order_no);
SELECT @out_order_no AS created_order_no;

CALL sp_place_order(1, 2, 100, @out_order_no);

/*
output
fn_order_total_with_tax (18% GST): ORD-1001 -> 1888.00, ORD-1002 -> 1770.00, ORD-1003 -> 7670.00
Valid CALL sp_place_order(1, 1, 3): @out_order_no = 'ORD-1004', Wireless Mouse stock updated 40 -> 37.
Invalid CALL sp_place_order(1, 2, 100): ERROR 1644 (45000): Insufficient product stock to place order (rolled back).

we built fn_order_total_with_tax to calculate gst inside normal select queries
we created sp_place_order with stock validation transaction commit and rollback exit handler
calling the procedure with too much quantity raises sqlstate 45000 cleanly to the caller
*/
