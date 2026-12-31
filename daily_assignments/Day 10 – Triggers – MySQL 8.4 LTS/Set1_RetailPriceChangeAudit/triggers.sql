USE price_audit_db;

DELIMITER //

CREATE TRIGGER trg_product_price_before_update
BEFORE UPDATE ON product_price
FOR EACH ROW
BEGIN
    IF NEW.selling_price < NEW.cost_price THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Selling price cannot be less than cost price';
    END IF;
END //

CREATE TRIGGER trg_product_price_after_update
AFTER UPDATE ON product_price
FOR EACH ROW
BEGIN
    IF OLD.selling_price <> NEW.selling_price THEN
        INSERT INTO price_audit (product_id, old_price, new_price, changed_by, changed_at)
        VALUES (NEW.product_id, OLD.selling_price, NEW.selling_price, USER(), NOW());
    END IF;
END //

DELIMITER ;

SELECT TRIGGER_NAME, EVENT_MANIPULATION, EVENT_OBJECT_TABLE, ACTION_TIMING
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'price_audit_db'
ORDER BY TRIGGER_NAME;

/*
output
Triggers created:
  trg_product_price_after_update  | UPDATE | product_price | AFTER
  trg_product_price_before_update | UPDATE | product_price | BEFORE

we created a before update trigger to block selling prices below cost using signal sqlstate 45000
we also created an after update trigger to log old price new price user and timestamp into price audit
we queried information_schema triggers to confirm both triggers are registered in the schema
*/
