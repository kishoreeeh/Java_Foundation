# Set 2 – Bank Account Balance Guard: MySQL Trigger Limitations & Batch Behaviour

## 1. What Happened in the 5-Account Batch Update
When `UPDATE accounts SET balance = balance - 3000.00 WHERE account_id IN (1, 2, 3, 4, 5)` ran:
- Accounts `1`, `2`, `3` passed `trg_accounts_before_update` (`>= 0`).
- Account `4` (`1500 - 3000 = -1500`) triggered `SIGNAL SQLSTATE '45000'`.
- On **InnoDB**, a failed statement rolls back **atomically**, so accounts `1`, `2`, and `3` were **also** reverted to their original balances (`10000`, `8000`, `6000`)—no partial debit happened. *(If executed as 5 separate `UPDATE` statements inside `START TRANSACTION`, statements 1–3 stay uncommitted until `ROLLBACK` restores all 5.)*

## 2. Why MySQL Has No `INSTEAD OF` Trigger
- Databases like SQL Server and Oracle offer `INSTEAD OF` triggers mainly to intercept writes on complex non-updatable **views** and redirect them to base tables.
- MySQL **does not support `INSTEAD OF` triggers** because MySQL executes triggers strictly on base tables (`BEFORE` or `AFTER` `INSERT`/`UPDATE`/`DELETE`) and supports updatable views directly via `WITH CHECK OPTION`.
- **How `BEFORE` + `CHECK` cover the need in MySQL:**
  - A **`CHECK` constraint** (`CHECK (account_type <> 'SAVINGS' OR balance >= 0)`) enforces static table invariants declaratively.
  - A **`BEFORE UPDATE` trigger** enforces dynamic cross-row/business rules, normalizes `NEW` columns, and returns custom `SIGNAL SQLSTATE '45000'` error messages before the row is written.

## 3. Derived-Column Maintenance
`trg_txn_after_insert` updates `accounts.last_txn_date` automatically whenever a new row enters `account_transaction`, ensuring the summary date on `accounts` never goes stale.

```text
we explained why a single batch update fails atomically on innodb so none of the other four accounts change
we noted mysql does not support instead of triggers and covers validation with before triggers and check constraints
we also showed how an after insert trigger maintains the derived last txn date column automatically
```
