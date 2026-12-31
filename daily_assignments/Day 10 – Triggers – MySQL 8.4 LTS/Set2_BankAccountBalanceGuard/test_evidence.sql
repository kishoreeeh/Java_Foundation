USE balance_guard_db;

INSERT INTO account_transaction (account_id, txn_type, amount, txn_date)
VALUES (1, 'CREDIT', 2000.00, '2026-12-20');

UPDATE account_transaction SET amount = 2500.00 WHERE txn_id = 1;

DELETE FROM account_transaction WHERE txn_id = 1;

SELECT * FROM txn_audit ORDER BY audit_id;
SELECT account_id, holder_name, last_txn_date FROM accounts WHERE account_id = 1;

START TRANSACTION;

UPDATE accounts
SET balance = balance - 3000.00
WHERE account_id IN (1, 2, 3, 4, 5);

ROLLBACK;

SELECT account_id, holder_name, balance FROM accounts ORDER BY account_id;

/*
output
INSERT -> UPDATE -> DELETE on txn_id 1 logged 3 rows in txn_audit (INSERT NULL->2000, UPDATE 2000->2500, DELETE 2500->NULL).
Derived column check: Account 1 last_txn_date updated to 2026-12-20 automatically.
Batch UPDATE of 5 accounts (-3000.00 each): Account 4 (balance 1500 -> -1500) fired SIGNAL SQLSTATE '45000'.
InnoDB rolled back the batch UPDATE statement and explicit ROLLBACK confirmed all 5 accounts stay unchanged (10000, 8000, 6000, 1500, 12000).

we verified that insert update and delete on account transaction all write matching rows into txn audit
we saw the derived column last txn date on account 1 update automatically after inserting a transaction
during the five account batch debit account 4 violated savings balance and rolled back all five updates cleanly
*/
