USE bank_loans_db;

SELECT l.loan_id, c.customer_name, b.branch_name, l.overdue_instalments
FROM loans l
INNER JOIN customers c ON l.customer_id = c.customer_id
INNER JOIN branches b ON l.branch_id = b.branch_id
WHERE l.overdue_instalments > 3;

SELECT c.customer_id, c.customer_name, COUNT(DISTINCT l.branch_id) AS branch_count
FROM customers c
INNER JOIN loans l ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT l.branch_id) > 1;

SELECT DISTINCT c.customer_id, c.customer_name
FROM customers c
INNER JOIN guarantors g ON c.customer_id = g.guarantor_customer_id
INNER JOIN loans l ON c.customer_id = l.customer_id;

SELECT b.branch_id, b.branch_name
FROM branches b
LEFT JOIN loans l ON b.branch_id = l.branch_id
WHERE l.loan_id IS NULL;

SELECT b.branch_name, COUNT(l.loan_id) AS loan_count, COALESCE(SUM(l.loan_amount), 0) AS total_exposure
FROM branches b
LEFT JOIN loans l ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name;

SELECT l.loan_id, c.customer_name, COALESCE(SUM(r.paid_amount), 0) AS total_repaid
FROM loans l
INNER JOIN customers c ON l.customer_id = c.customer_id
LEFT JOIN repayments r ON l.loan_id = r.loan_id
GROUP BY l.loan_id, c.customer_name;

SELECT c1.customer_name AS borrower, c2.customer_name AS guarantor, l.loan_id
FROM loans l
INNER JOIN customers c1 ON l.customer_id = c1.customer_id
INNER JOIN guarantors g ON l.loan_id = g.loan_id
INNER JOIN customers c2 ON g.guarantor_customer_id = c2.customer_id;

SELECT c.customer_name, l.loan_id
FROM loans l
RIGHT JOIN customers c ON l.customer_id = c.customer_id;

SELECT l.loan_id, l.loan_amount, r.paid_date
FROM loans l
INNER JOIN repayments r ON l.loan_id = r.loan_id
WHERE l.status = 'ACTIVE'
ORDER BY r.paid_date DESC;

SELECT b.branch_name, l.status, COUNT(l.loan_id) AS loans_in_status
FROM branches b
INNER JOIN loans l ON b.branch_id = l.branch_id
GROUP BY b.branch_name, l.status;

SELECT c.customer_name, SUM(l.loan_amount) AS total_loan_exposure
FROM customers c
INNER JOIN loans l ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(l.loan_amount) > (
    SELECT AVG(branch_avg)
    FROM (
        SELECT AVG(loan_amount) AS branch_avg FROM loans GROUP BY branch_id
    ) ba
);

SELECT l.loan_id, c.customer_name, l.branch_id, l.loan_amount
FROM loans l
INNER JOIN customers c ON l.customer_id = c.customer_id
WHERE l.loan_amount > (
    SELECT AVG(l2.loan_amount)
    FROM loans l2
    WHERE l2.branch_id = l.branch_id
);

SELECT DISTINCT c.customer_id, c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1 FROM loans l WHERE l.customer_id = c.customer_id AND l.status = 'ACTIVE'
)
AND NOT EXISTS (
    SELECT 1
    FROM loans l
    INNER JOIN repayments r ON l.loan_id = r.loan_id
    WHERE l.customer_id = c.customer_id
      AND r.paid_date >= DATE_SUB(CURDATE(), INTERVAL 60 DAY)
);

SELECT b.branch_name, MAX(l.loan_amount) AS max_loan
FROM branches b
INNER JOIN loans l ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
HAVING MAX(l.loan_amount) > (
    SELECT AVG(branch_max)
    FROM (
        SELECT MAX(loan_amount) AS branch_max FROM loans GROUP BY branch_id
    ) m
);

/*
output
Q1 Overdue >3 instalments: Loan 1 (Aarav, Chennai Main, 4), Loan 3 (Priya, Bengaluru Hub, 5)
Q2 >1 branch: Aarav (2 branches)
Q3 Guarantors who are also borrowers: Aarav
Q4 Branches with no loans: Jaipur New
Q11 Uncorrelated exposure > avg: Aarav (800000), Priya (700000)
Q12 Correlated > own branch avg: Loan 1 (500000 > 325000), Loan 3 (700000 > 500000)
Q13 Active loan with no repayment in last 60 days: Priya (last paid 100d ago)
Q14 Branch max > avg of branch maxes (466666.67): Chennai Main (500000), Bengaluru Hub (700000)

we solved ten loan portfolio questions using inner left right and self joins
we used correlated and uncorrelated subqueries to find high exposure borrowers against branch averages
we also used exists and not exists to spot active customers with no repayment in the past 60 days
*/
