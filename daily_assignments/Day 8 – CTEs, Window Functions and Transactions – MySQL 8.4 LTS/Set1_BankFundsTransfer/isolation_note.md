# Set 1 – Bank Funds Transfer: Rollback Evidence, Autocommit & Isolation Levels

## 1. Rollback Evidence (`transfer.sql`)
- **Valid Transfer (`COMMIT`):** `101` (`50000.00` -> `45000.00`) and `102` (`20000.00` -> `25000.00`).
- **Deliberate Failure (`ROLLBACK`):** `101` debited `2000.00`, then credit to non-existent account `999` updated `0` rows. `ROLLBACK` restored `101` back to `45000.00`.
- **Partial Undo (`SAVEPOINT`):** `SAVEPOINT after_transfer` saved the `1000.00` transfer (`101 = 44000.00`, `102 = 26000.00`); `ROLLBACK TO SAVEPOINT after_transfer` undid only the `50.00` fee before `COMMIT`.

## 2. Effect of `autocommit`
- With `SET autocommit = 1` (MySQL default), every `UPDATE` commits immediately on disk—if the credit fails after the debit, you **cannot** roll back the debit!
- Setting `SET autocommit = 0` or explicitly starting with `START TRANSACTION` groups both `UPDATE` statements into one atomic unit until `COMMIT` or `ROLLBACK`.

## 3. Two-Session Experiment: `READ COMMITTED` vs `REPEATABLE READ` (InnoDB)

| Step | Session A (Reader) | Session B (Writer) | `READ COMMITTED` Result in Session A | `REPEATABLE READ` Result in Session A *(MySQL Default)* |
| :---: | :--- | :--- | :--- | :--- |
| **1** | `START TRANSACTION; SELECT balance FROM accounts WHERE account_id = 101;` | — | Sees `44000.00` | Sees `44000.00` (snapshot taken at 1st read) |
| **2** | — | `START TRANSACTION; UPDATE accounts SET balance = 40000.00 WHERE account_id = 101; COMMIT;` | `40000.00` committed by B | `40000.00` committed by B |
| **3** | `SELECT balance FROM accounts WHERE account_id = 101;` | — | Sees **`40000.00`** *(Non-Repeatable Read)* | Still sees **`44000.00`** *(Consistent MVCC snapshot)* |
| **4** | `COMMIT; SELECT balance FROM accounts WHERE account_id = 101;` | — | Sees `40000.00` | Now sees `40000.00` |

**Takeaway:** `READ COMMITTED` shows committed changes from other sessions immediately between reads inside the same transaction (non-repeatable read), whereas `REPEATABLE READ` uses InnoDB MVCC snapshots so every plain `SELECT` inside the transaction sees the exact same consistent view.

```text
we proved rollback restores balances on failure and savepoint undoes only the fee step
we explained why turning off autocommit or using start transaction prevents half finished transfers
our two session table shows read committed sees newly committed changes while repeatable read keeps a consistent snapshot
```
