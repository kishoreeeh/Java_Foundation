# Set 3 – Retail Returns and Refunds: Explanation & 100x Scale Note

## 1. The `NULL` Pitfall with `NOT IN` vs `NOT EXISTS`
- `refunds` contains one row where `return_id IS NULL`.
- SQL evaluates `4 NOT IN (1, 2, 3, NULL)` as `4 != 1 AND 4 != 2 AND 4 != 3 AND 4 != NULL`, which becomes `TRUE AND UNKNOWN = UNKNOWN`—so `NOT IN` returns **0 rows**!
- `NOT EXISTS (SELECT 1 FROM refunds rf WHERE rf.return_id = r.return_id)` ignores `NULL` rows safely and returns **`return_id = 4` (`Meera`)**.

## 2. How Each Solution Changes at 100x Data Volume

| Query | At Small Volume | Change Needed at 100x Volume |
| :---: | :--- | :--- |
| **Q1** Return rate > 10% | Full table join + `GROUP BY` runs in ms. | Add composite index `product_returns(product_id, qty_returned)` and partition by date. |
| **Q2** Returns without refund | `LEFT JOIN refunds` scans all rows. | Add index on `refunds(return_id)` or use `NOT EXISTS` with indexed lookup. |
| **Q3** Highest refund store | `LEFT JOIN` + `ORDER BY ... LIMIT 1` | Pre-aggregate daily store refunds in a summary table; add index on `product_returns(store_id)`. |
| **Q4** Employee-manager self join | Tiny table; instant. | Keep `employees(manager_id)` indexed (still small compared to transactions). |
| **Q5** Customer return counts | Full scan of `customers` and `product_returns`. | Index `product_returns(customer_id)` and filter by active date window (`WHERE return_date >= ...`). |
| **Q6** Product refunds total | Joins all 3 tables. | Covering index on `product_returns(product_id, return_id)` avoids full table reads. |
| **Q7** Return details report | Returns all rows at once. | Always add `WHERE` date filter + `LIMIT / OFFSET` (or keyset pagination). |
| **Q8** Region return count | Full scan on `product_returns`. | Index `stores(region)` and `product_returns(store_id)`. |
| **Q9** `RIGHT JOIN` refunds | Scans all refunds. | Add index on `refunds(return_id)` and filter recent billing cycles. |
| **Q10** Missing return reason | Full scan for `IS NULL`. | Filter by recent dates or add a sparse/composite index `(return_date, return_reason)`. |
| **Q11/12** `NOT IN` vs `NOT EXISTS` | `NOT IN` fails on `NULL` and builds large set. | Always use `NOT EXISTS` with an index on `refunds(return_id)` for fast anti-join execution. |
| **Q13/14** `ALL` / `ANY` region refunds | Re-runs region subquery per group. | Replace correlated `HAVING` subquery with a single-pass CTE + `RANK()` window function. |
| **Q15/16** Nested subqueries | Nested subquery materializes small temp sets. | Rewrite using CTEs / joins + indexed `refunds(refund_amount)` to avoid repeated scans. |

```text
we showed why not in fails completely when a null value exists and how not exists solves it safely
we documented the exact expected outputs for both nested subqueries and regional any and all comparisons
we also explained how indexing date filtering and rewriting nested subqueries keep performance fast at 100x scale
```
