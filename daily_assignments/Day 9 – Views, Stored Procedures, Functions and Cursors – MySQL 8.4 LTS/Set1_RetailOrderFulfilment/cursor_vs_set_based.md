# Set 1 – Retail Order Fulfilment: Functions vs Procedures & Cursor vs Set-Based

## 1. Stored Function vs Stored Procedure
| Aspect | Stored Function (`fn_order_total_with_tax`) | Stored Procedure (`sp_place_order`) |
| :--- | :--- | :--- |
| **How Called** | Inside `SELECT`, `WHERE`, or expressions | Standalone via `CALL sp_place_order(...)` |
| **Return Value** | Must return **1** scalar value (`RETURNS DECIMAL`) | Returns 0, 1, or many values via `OUT`/`INOUT` or result sets |
| **Transactions** | Cannot contain `START TRANSACTION` / `COMMIT` / `ROLLBACK` | Full transaction support + `EXIT HANDLER` rollback |
| **Table Writes** | Read-only calculation logic (cannot modify tables in MySQL) | Performs `INSERT`, `UPDATE`, `DELETE` |

## 2. Cursor vs Set-Based Comparison
- **Cursor (`sp_flag_pending_orders_cursor`):** Opens a result set, fetches 1 row at a time into variables, runs 1 `INSERT` per iteration until `NOT FOUND` fires. Slower for thousands of rows because of context switches per row.
- **Set-Based (`INSERT INTO order_followups ... SELECT ...`):** Processes all qualifying pending orders in a single SQL pass inside the storage engine—cleaner, shorter, and much faster at scale.

## 3. How Caller Sees `SIGNAL SQLSTATE '45000'`
When `p_qty > stock_qty`, `SIGNAL SQLSTATE '45000'` aborts the procedure, triggers the `EXIT HANDLER` (`ROLLBACK` + `RESIGNAL`), and returns `ERROR 1644 (45000): Insufficient product stock to place order` directly to MySQL Workbench or a Java JDBC `SQLException` (`e.getSQLState()` = `"45000"`).

```text
we compared stored functions and procedures showing functions run inside select while procedures handle transactions
we also compared row by row cursors with set based insert select statements for flagging pending orders
using signal sqlstate 45000 lets the database return clear business error messages directly to callers
```
