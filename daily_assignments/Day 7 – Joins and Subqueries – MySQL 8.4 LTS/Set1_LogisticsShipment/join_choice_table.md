# Set 1 – Logistics Shipment Analysis: Join Choice & Subquery vs Join Notes

## 1. Why Each Join Type Was Chosen (Questions 1–10)

| Question | Business Question | Join Type Chosen | Why This Join Fits |
| :---: | :--- | :--- | :--- |
| **Q1** | Shipments delayed > 2 days with carrier names | `INNER JOIN` | Every shipment has a valid carrier; only matching rows are needed. |
| **Q2** | Hubs with no `IN_TRANSIT` outbound shipments | `LEFT JOIN` (`IS NULL`) | Keeps all hubs so hubs with zero matching shipments appear as `NULL`. |
| **Q3** | Employees and their supervisors | `LEFT` + `SELF JOIN` | `employees` joins to itself via `manager_id`; `LEFT` keeps top manager `Vikram` (`NULL` supervisor). |
| **Q4** | All customers and their shipments (if any) | `LEFT JOIN` | Preserves inactive customer `Meera` who has no shipments yet. |
| **Q5** | Delivery events right-joined to all shipments | `RIGHT JOIN` | Keeps every shipment from the right table even when no event row exists yet. |
| **Q6** | Full shipment summary (customer, hub, carrier) | Multi-table `INNER JOIN` | Combines 3 lookup tables where every FK is mandatory. |
| **Q7** | Carrier shipment count and total revenue | `LEFT JOIN` | Includes carriers even if a carrier had zero shipments in a period. |
| **Q8** | Hubs and assigned employees | `LEFT JOIN` | Shows `Hub-Kolkata` even though it currently has no employees assigned. |
| **Q9** | Delayed event shipments with customer names | `INNER JOIN` | Only shipments that actually have a `DELAYED` event row should appear. |
| **Q10** | Customer pairs living in the same city | `INNER` + `SELF JOIN` | Matches `customers` to itself on `city` with `c1.customer_id < c2.customer_id` to avoid duplicate pairs. |

---

## 2. Subquery vs Join Rewrite Comparison (Task 3)
- **Readability:** `WHERE hub_id IN (SELECT hub_id FROM shipments WHERE status = 'DELIVERED')` reads directly like plain English ("hubs in the delivered list") and naturally avoids duplicate hub rows without needing `DISTINCT`.
- **Speed on MySQL 8.4:** The `INNER JOIN` version (`JOIN shipments ...`) is generally **faster** on large tables when an index exists on `shipments(hub_id, status)`, because the optimizer uses an index lookup directly without materializing an intermediate subquery set (though MySQL 8.4 semi-join optimization also optimizes simple `IN` queries).

## 3. Nested Subquery Result (Second-Highest Shipping Cost per Hub)
- `Hub-Chennai`: `1200.00` (highest is `1800.00`)
- `Hub-Mumbai`: `950.00` (highest is `1400.00`)
- `Hub-Kolkata`: `NULL` (only 1 shipment of `1500.00`)

```text
we listed why inner left right and self joins were picked for each of the ten logistics questions
we compared subquery and join versions and noted joins scale better with indexes while in reads clearly
we also documented the second highest shipping cost per hub returned by our nested subquery
```
