# Set 2 – Bank Loan Portfolio: Join & Subquery Justification Note

## 1. Join Choices (Questions 1–10)

| Question | Join Type | Justification |
| :---: | :--- | :--- |
| **Q1** Overdue > 3 instalments | `INNER JOIN` | Only existing loans with valid customer and branch records are needed. |
| **Q2** Loans in > 1 branch | `INNER JOIN` + `HAVING` | `COUNT(DISTINCT l.branch_id) > 1` counts distinct branches per borrower accurately. |
| **Q3** Guarantors who are also borrowers | `INNER JOIN` (Self-link on `customers`) | Matches `guarantor_customer_id` and `loans.customer_id` to find overlap. |
| **Q4** Branches with no loans | `LEFT JOIN` (`IS NULL`) | Keeps all branches including `Jaipur New` which has zero loans. |
| **Q5** Branch loan count & exposure | `LEFT JOIN` + `COALESCE` | Preserves empty branches with `0` count and `0` exposure. |
| **Q6** Total repaid per loan | `LEFT JOIN` | Ensures loans with zero repayments still appear with `0` repaid. |
| **Q7** Borrower + guarantor names | Dual `INNER JOIN` on `customers` | Uses two aliases (`c1`, `c2`) to display both customer names on one row. |
| **Q8** All customers & loans | `RIGHT JOIN` | Shows non-borrower customer `Karthik` with `NULL` loan ID. |
| **Q9** Active loan repayments | `INNER JOIN` | Matches active loans to actual repayment dates. |
| **Q10** Branch loans by status | `INNER JOIN` + `GROUP BY` | Counts `ACTIVE` vs `CLOSED` loans per branch. |

## 2. Subquery Justifications
- **Uncorrelated Subquery (Q11):** Runs once to compute the overall branch average (`358,333.33`), then compares each borrower's total exposure. Ideal when the threshold is global.
- **Correlated Subquery (Q12):** Re-evaluates `AVG(l2.loan_amount)` for each row's `l.branch_id`, comparing each loan strictly against its own branch peers.
- **`EXISTS` / `NOT EXISTS` (Q13):** Safely checks whether an active customer has any repayment in the last 60 days without `NULL` issues and stops scanning as soon as one matching row is found.
- **Nested Subquery (Q14):** Computes each branch's max (`500k`, `700k`, `200k`), averages them (`466,666.67`), and returns branches exceeding that average (`Chennai Main`, `Bengaluru Hub`).

```text
we documented why each join type fits its loan question such as left join for zero loan branches
we explained when to use an uncorrelated subquery for global thresholds versus a correlated one per branch
we also justified exists and not exists for safe 60 day repayment checks without null issues
```
