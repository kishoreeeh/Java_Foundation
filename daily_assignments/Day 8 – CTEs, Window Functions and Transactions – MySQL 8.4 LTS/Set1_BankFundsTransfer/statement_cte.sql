USE bank_transfer_db;

WITH monthly_statement AS (
    SELECT txn_id,
           account_id,
           txn_type,
           amount,
           balance_after,
           txn_date
    FROM transactions
    WHERE account_id = 101
      AND txn_date BETWEEN '2026-12-01' AND '2026-12-31'
)
SELECT ROW_NUMBER() OVER (ORDER BY txn_date, txn_id) AS row_no,
       txn_id,
       txn_date,
       txn_type,
       amount,
       LAG(balance_after, 1, 0.00) OVER (ORDER BY txn_date, txn_id) AS previous_balance,
       balance_after AS closing_balance
FROM monthly_statement
ORDER BY row_no;

/*
output
row_no | txn_id | txn_date   | txn_type | amount   | previous_balance | closing_balance
1      | 1      | 2026-12-01 | CREDIT   | 30000.00 |             0.00 |        30000.00
2      | 2      | 2026-12-05 | CREDIT   | 25000.00 |         30000.00 |        55000.00
3      | 3      | 2026-12-10 | DEBIT    |  5000.00 |         55000.00 |        50000.00
4      | 5      | 2026-12-24 | DEBIT    |  5000.00 |         50000.00 |        45000.00
5      | 7      | 2026-12-24 | DEBIT    |  1000.00 |         45000.00 |        44000.00

we placed the december transaction filter inside a cte called monthly_statement
row_number assigns clean line numbers while lag fetches the prior transaction closing balance
this produces a readable bank statement with opening and closing balances on every row
*/
