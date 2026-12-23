# Set 3 – Telecom Usage and Billing: Purpose & Expected Output

## 1. Query Purpose & Expected Output (Queries 1–8)

| Query | Purpose | Expected Output |
| :--- | :--- | :--- |
| **Q1** | Total call minutes per plan | `Ultra 699 (960)`, `Super 399 (590)`, `Basic 199 (120)` |
| **Q2** | Subscribers exceeding plan data limit | `Aarav (24.50 > 20.00)`, `Rohan (55.00 > 50.00)`, `Karthik (112.00 > 100.00)` |
| **Q3** | Month-wise total billed revenue | `2026-10 (648.00)`, `2026-11 (1148.00)`, `2026-12 (998.00)` |
| **Q4** | Unpaid invoices overdue by >15 days | `Invoice 1 (Aarav, 249.00)`, `Invoice 3 (Rohan, 449.00)` |
| **Q5** | Subscribers with zero usage (`LEFT JOIN`) | `6 | Divya | North` |
| **Q6** | ARPU (Average Revenue Per User) by circle | `West (624.00)`, `North (449.00)`, `South (324.00)` |
| **Q7** | Plan popularity (subscribers per plan) | `Basic 199 (2)`, `Super 399 (2)`, `Ultra 699 (2)` |
| **Q8** | Top-10 data consumers | `Karthik (112.00)`, `Meera (88.00)`, `Rohan (55.00)`, `Priya (42.00)`, `Aarav (24.50)` |

---

## 2. Formatted Invoice Numbers & Due Status (Task 2)
Using `CONCAT`, `REPLACE`, `LPAD`, and `CASE`:
- Invoice 1 -> `INV-202610-0001 | AARAV | OVERDUE`
- Invoice 2 -> `INV-202610-0002 | PRIYA | PAID`
- Invoice 5 -> `INV-202612-0005 | KARTHIK | DUE SOON`

## 3. Effect of `NULL` on `SUM` & `AVG` and Fix with `IFNULL` / `COALESCE` (Task 3)
Because `Divya` has no row in `call_records`, a `LEFT JOIN` produces `NULL` for her `data_used_gb`:
- `SUM(cr.data_used_gb) = 321.50`
- `AVG(cr.data_used_gb)` divides by **5** non-NULL rows = **`64.30 GB`** (overstates per-subscriber average).
- `AVG(IFNULL(cr.data_used_gb, 0))` / `AVG(COALESCE(cr.data_used_gb, 0))` divides by all **6** subscribers = **`53.58 GB`** (accurate average).

## 4. Revenue per Plan and Circle (`JOIN` + `GROUP BY` + `SUM` — Task 4)
| plan_name | circle | total_revenue |
| :--- | :--- | :---: |
| Basic 199 | North | 199.00 |
| Basic 199 | South | 249.00 |
| Super 399 | South | 399.00 |
| Super 399 | West | 449.00 |
| Ultra 699 | North | 699.00 |
| Ultra 699 | West | 799.00 |

```text
we documented the purpose and expected output for all eight telecom reporting queries
we showed how missing usage rows make avg divide by five instead of six and fixed it with ifnull and coalesce
we also joined invoices subscribers and plans to calculate revenue grouped by plan and circle
```
