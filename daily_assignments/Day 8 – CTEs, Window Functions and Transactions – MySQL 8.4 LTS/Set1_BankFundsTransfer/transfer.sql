USE bank_transfer_db;

SELECT account_id, balance, status FROM accounts WHERE account_id IN (101, 102);

START TRANSACTION;

SELECT balance, status FROM accounts WHERE account_id = 101 FOR UPDATE;
SELECT status FROM accounts WHERE account_id = 102 FOR UPDATE;

UPDATE accounts
SET balance = balance - 5000.00
WHERE account_id = 101 AND status = 'ACTIVE' AND balance >= 5000.00;

UPDATE accounts
SET balance = balance + 5000.00
WHERE account_id = 102 AND status = 'ACTIVE';

INSERT INTO transactions (account_id, txn_type, amount, balance_after, txn_date)
VALUES (101, 'DEBIT', 5000.00, 45000.00, CURDATE());
INSERT INTO transactions (account_id, txn_type, amount, balance_after, txn_date)
VALUES (102, 'CREDIT', 5000.00, 25000.00, CURDATE());

COMMIT;

SELECT account_id, balance FROM accounts WHERE account_id IN (101, 102);

START TRANSACTION;

UPDATE accounts SET balance = balance - 2000.00 WHERE account_id = 101 AND status = 'ACTIVE' AND balance >= 2000.00;
UPDATE accounts SET balance = balance + 2000.00 WHERE account_id = 999 AND status = 'ACTIVE';

ROLLBACK;

SELECT account_id, balance FROM accounts WHERE account_id IN (101, 102);

START TRANSACTION;

UPDATE accounts SET balance = balance - 1000.00 WHERE account_id = 101 AND status = 'ACTIVE';
UPDATE accounts SET balance = balance + 1000.00 WHERE account_id = 102 AND status = 'ACTIVE';

SAVEPOINT after_transfer;

UPDATE accounts SET balance = balance - 50.00 WHERE account_id = 101;
INSERT INTO transactions (account_id, txn_type, amount, balance_after, txn_date)
VALUES (101, 'FEE', 50.00, 43950.00, CURDATE());

ROLLBACK TO SAVEPOINT after_transfer;

INSERT INTO transactions (account_id, txn_type, amount, balance_after, txn_date)
VALUES (101, 'DEBIT', 1000.00, 44000.00, CURDATE());
INSERT INTO transactions (account_id, txn_type, amount, balance_after, txn_date)
VALUES (102, 'CREDIT', 1000.00, 26000.00, CURDATE());

COMMIT;

SELECT account_id, balance FROM accounts WHERE account_id IN (101, 102);

/*
output
Initial balances: 101 = 50000.00, 102 = 20000.00
After Task 1 valid transfer (5000): 101 = 45000.00, 102 = 25000.00 (COMMIT)
Task 2 failure after debit (target account 999 missing -> 0 rows updated): ROLLBACK -> 101 = 45000.00, 102 = 25000.00 (unchanged!)
Task 3 SAVEPOINT after_transfer -> ROLLBACK TO SAVEPOINT undid the 50.00 fee only and kept the 1000.00 transfer -> 101 = 44000.00, 102 = 26000.00

we validated account status and balance before committing a debit and credit inside one transaction
we simulated a failed credit to missing account 999 and showed rollback restores account 101 balance unchanged
we also used a savepoint so rolling back to savepoint undid only the fee while keeping the transfer
*/
