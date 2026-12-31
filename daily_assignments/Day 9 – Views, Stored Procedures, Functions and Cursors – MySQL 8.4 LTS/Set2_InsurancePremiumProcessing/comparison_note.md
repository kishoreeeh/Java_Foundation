# Set 2 – Insurance Premium Processing: Cursor vs Set-Based & Parameter Note

## 1. Cursor vs Set-Based Updates
- **Cursor (`sp_lapse_overdue_policies_cursor`):** Fetches overdue policy IDs one at a time and runs `UPDATE` + `INSERT` per row. Easy to follow for per-row procedural branching, but adds round-trip overhead on thousands of policies.
- **Set-Based (`INSERT ... SELECT` + `UPDATE`):** Updates all overdue policies and inserts audit rows in two bulk operations—much faster and preferred in production batch jobs.

## 2. `IN`, `OUT`, and `INOUT` Parameters
- **`IN p_policy_id`:** Passes the input ID into `sp_renew_policy` (caller variable is never modified).
- **`INOUT p_processed_count`:** Passes the running counter (`@cnt = 0`) into the procedure and returns the incremented value (`@cnt = 1`) back to the caller after `COMMIT`. If an error triggers `ROLLBACK`, the increment is skipped so `@cnt` stays accurate.

```text
we compared cursor loops against set based updates for lapsing overdue insurance policies
we also explained how the inout parameter tracks a running count of successful renewals back to the caller
if a pending claim blocks renewal the exit handler rolls back and leaves the counter untouched
```
