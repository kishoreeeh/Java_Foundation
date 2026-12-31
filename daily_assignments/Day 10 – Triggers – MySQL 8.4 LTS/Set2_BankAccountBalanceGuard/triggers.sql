USE balance_guard_db;

DELIMITER //

CREATE TRIGGER trg_txn_after_insert
AFTER INSERT ON account_transaction
FOR EACH ROW
BEGIN
    INSERT INTO txn_audit (txn_id, action_type, old_amount, new_amount)
    VALUES (NEW.txn_id, 'INSERT', NULL, NEW.amount);

    UPDATE accounts
    SET last_txn_date = NEW.txn_date
    WHERE account_id = NEW.account_id
      AND (last_txn_date IS NULL OR NEW.txn_date > last_txn_date);
END //

CREATE TRIGGER trg_txn_after_update
AFTER UPDATE ON account_transaction
FOR EACH ROW
BEGIN
    INSERT INTO txn_audit (txn_id, action_type, old_amount, new_amount)
    VALUES (NEW.txn_id, 'UPDATE', OLD.amount, NEW.amount);
END //

CREATE TRIGGER trg_txn_after_delete
AFTER DELETE ON account_transaction
FOR EACH ROW
BEGIN
    INSERT INTO txn_audit (txn_id, action_type, old_amount, new_amount)
    VALUES (OLD.txn_id, 'DELETE', OLD.amount, NULL);
END //

CREATE TRIGGER trg_accounts_before_update
BEFORE UPDATE ON accounts
FOR EACH ROW
BEGIN
    IF NEW.account_type = 'SAVINGS' AND NEW.balance < 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Savings account balance cannot be negative';
    END IF;
END //

DELIMITER ;

SELECT TRIGGER_NAME, EVENT_MANIPULATION, EVENT_OBJECT_TABLE, ACTION_TIMING
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'balance_guard_db'
ORDER BY TRIGGER_NAME;

/*
output
Triggers created: trg_accounts_before_update, trg_txn_after_delete, trg_txn_after_insert, trg_txn_after_update.

we added after insert update and delete triggers on account transaction to write every change into txn audit
the after insert trigger also keeps accounts last txn date updated automatically as a derived column
we added a before update trigger on accounts to block negative balances on savings accounts
*/
