# Set 2 – Insurance Policy Reporting: Expected Output & Explanations

## 1. Expected Result Sets (Queries 1–8)

### Q1: Policies Expiring in Next 30 Days
| policy_number | customer_name | days_left |
| :--- | :--- | :---: |
| POL-20260001 | Aarav | 10 |
| POL-20260006 | Rohan | 20 |

### Q2: Premium per Product
| product_name | total_premium |
| :--- | :---: |
| Health Shield | 70000.00 |
| Term Life | 37000.00 |
| Motor Protect | 18000.00 |

### Q3: Customers with More Than 1 Active Policy
| customer_name | active_policies |
| :--- | :---: |
| Aarav | 2 |

### Q4: Claim Ratio per Product
| product_name | total_premium | total_claims | claim_ratio_pct |
| :--- | :---: | :---: | :---: |
| Health Shield | 70000.00 | 43000.00 | 61.43 |
| Motor Protect | 18000.00 | 4000.00 | 22.22 |
| Term Life | 37000.00 | 0.00 | 0.00 |

### Q5: Policies Without Claims (`LEFT JOIN`)
`POL-20260001` (Aarav), `POL-20260005` (Neha), `POL-20260006` (Rohan), `POL-20260007` (Lakshmi).

### Q6: Average Premium by Age Band (`CASE`)
| age_band | avg_premium |
| :--- | :---: |
| 18-30 | 12666.67 |
| 31-45 | 16000.00 |
| 46-60 | 25000.00 |
| 60+ | 30000.00 |

### Q7: Monthly New Policies
`2026-01 (1)`, `2026-09 (1)`, `2026-10 (2)`, `2026-11 (2)`, `2026-12 (1)`.

### Q8: Top-5 Agents by Premium
`Vikram (30000.00)`, `Meera (25000.00)`, `Priya (22000.00)`, `Ananya (20000.00)`, `Karthik (18000.00)`.

---

## 2. Masked Policy Numbers & Age Bands (Task 2)
`CONCAT('POL-****', SUBSTRING(policy_number, -4))` outputs `POL-****0001` through `POL-****0007`; `DATE_ADD(end_date, INTERVAL 1 DAY)` gives the renewal due date, and `DATEDIFF(end_date, CURDATE())` shows remaining days.

## 3. Products with Claim Ratio > 60% (`HAVING` — Task 3)
`Health Shield` (`61.43%`) is returned because `HAVING` filters groups after `SUM(claim_amount) / SUM(amount)` is calculated.

## 4. Why `INNER`, `LEFT`, and `CROSS` Joins Were Chosen (Task 4)
- **`INNER JOIN`:** Used for active policies with customers/premiums where matching rows must exist on both sides.
- **`LEFT JOIN`:** Used in Q4 and Q5 (`policies LEFT JOIN claims`) so policies with **zero claims** are still included instead of disappearing.
- **`CROSS JOIN`:** Used between `agents` and `products` (`6 × 3 = 18` combinations) to generate an agent-product sales target matrix.

```text
we documented expected outputs for all eight insurance reporting queries including age bands and masked policy numbers
we used group by with having to flag health shield above the 60 percent claim ratio threshold
we also explained why inner left and cross joins fit active matching missing claims and target matrices
```
