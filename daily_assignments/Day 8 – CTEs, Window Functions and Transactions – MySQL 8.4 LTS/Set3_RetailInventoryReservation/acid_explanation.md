# Set 3 – Retail Inventory Reservation: ACID Properties & Non-Transactional Failure

## 1. ACID Properties with Concrete Inventory Examples

| Property | Concrete Example in Retail Inventory Reservation |
| :--- | :--- |
| **Atomicity** *(All or nothing)* | Priya's order updates `Product 1` stock (`48 -> 43`), inserts the order row, and then fails on `Product 2` (insufficient stock). `ROLLBACK` undoes **all** steps so `Product 1` returns to `48` and no orphan order stays in `orders`. |
| **Consistency** *(Rules never break)* | `CHECK (stock >= 0)` and foreign keys ensure total stock never drops below zero and every `order_line` always points to a valid `order_id` and `product_id` before and after commit. |
| **Isolation** *(Concurrent safety)* | If two shoppers check out the last `5` `Study Desks` at the same millisecond, InnoDB row locks force the second transaction to wait until the first commits or rolls back—preventing overselling (`stock = -5`). |
| **Durability** *(Survives crashes)* | Once `COMMIT` succeeds on Aarav's order, InnoDB flushes the redo log to disk; even if the server loses power 1 second later, `stock = 48` and the confirmed order are preserved on restart. |

## 2. How a Non-Transactional Engine (`MyISAM`) Breaks This
If `products` and `orders` used **`ENGINE=MyISAM`**:
- `MyISAM` does **not** support transactions or `ROLLBACK`.
- In Priya's failed multi-item order, `UPDATE products SET stock = stock - 5` (Product 1) and `INSERT INTO orders` would **persist permanently** even after the second product fails and `ROLLBACK` is issued (`MySQL` emits a warning that non-transactional tables cannot roll back!).
- Result: **ghost order in `orders`**, **`5` units of Product 1 missing from inventory**, and corrupted stock counts.

```text
we explained atomicity consistency isolation and durability with concrete examples from inventory reservation
we showed that rolling back a multi item failure restores earlier stock decrements cleanly on innodb
we also showed that using non transactional myisam leaves ghost orders and missing stock after a failure
```
