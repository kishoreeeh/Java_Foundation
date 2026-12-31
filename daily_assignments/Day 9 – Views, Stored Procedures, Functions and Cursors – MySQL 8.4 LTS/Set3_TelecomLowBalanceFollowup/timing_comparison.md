# Set 3 – Telecom Low-Balance Follow-up: Timing & Error-Handling Note

## 1. Cursor vs `INSERT ... SELECT` Timing Comparison
| Method | How It Executes | Typical Timing & Scaling |
| :--- | :--- | :--- |
| **Cursor (`sp_notify_low_balance_cursor`)** | Opens cursor, loops `FETCH` + `INSERT` 1 subscriber at a time until `NOT FOUND`. | Higher overhead per row (`N` separate `INSERT` statements); degrades linearly with thousands of subscribers. |
| **Set-Based (`INSERT ... SELECT`)** | Evaluates `WHERE balance < 50.00` and inserts all matching alerts in one SQL pass. | Minimal round-trips and single index/table scan; consistently faster on large subscriber tables. |

## 2. Error Handling with `DECLARE ... HANDLER FOR SQLEXCEPTION` & `SIGNAL`
- Inside `sp_recharge`, `SIGNAL SQLSTATE '45000'` raises a custom business error when `p_amount <= 0` or `p_plan_code` is inactive/missing.
- `DECLARE EXIT HANDLER FOR SQLEXCEPTION` catches any SQL failure or `SIGNAL` inside the transaction, executes `ROLLBACK` so partial balance updates are undone, and calls `RESIGNAL` so the application sees the exact `MESSAGE_TEXT`.

```text
we compared row by row cursor alerts against a single insert select statement for low balance subscribers
set based insert select avoids repeated loop fetches and scales much better as subscriber counts grow
we also explained how exit handler for sqlexception pairs with signal sqlstate 45000 to rollback cleanly
```
