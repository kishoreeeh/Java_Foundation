USE retail_returns_db;

SELECT p.product_name,
       p.units_sold,
       SUM(r.qty_returned) AS returned_qty,
       ROUND(SUM(r.qty_returned) * 100.0 / p.units_sold, 2) AS return_rate_pct
FROM products p
INNER JOIN product_returns r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name, p.units_sold
HAVING return_rate_pct > 10;

SELECT DISTINCT c.customer_name, r.return_id
FROM customers c
INNER JOIN product_returns r ON c.customer_id = r.customer_id
LEFT JOIN refunds rf ON r.return_id = rf.return_id
WHERE rf.refund_id IS NULL;

SELECT s.store_name, COALESCE(SUM(rf.refund_amount), 0) AS total_refund
FROM stores s
LEFT JOIN product_returns r ON s.store_id = r.store_id
LEFT JOIN refunds rf ON r.return_id = rf.return_id
GROUP BY s.store_id, s.store_name
ORDER BY total_refund DESC
LIMIT 1;

SELECT e.emp_name AS employee, m.emp_name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.emp_id;

SELECT c.customer_name, COUNT(r.return_id) AS return_count
FROM customers c
LEFT JOIN product_returns r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.customer_name;

SELECT p.product_name, COALESCE(SUM(rf.refund_amount), 0) AS product_refunds
FROM products p
LEFT JOIN product_returns r ON p.product_id = r.product_id
LEFT JOIN refunds rf ON r.return_id = rf.return_id
GROUP BY p.product_id, p.product_name;

SELECT r.return_id, p.product_name, s.store_name, r.return_reason
FROM product_returns r
INNER JOIN products p ON r.product_id = p.product_id
INNER JOIN stores s ON r.store_id = s.store_id;

SELECT s.region, COUNT(r.return_id) AS total_returns
FROM stores s
LEFT JOIN product_returns r ON s.store_id = r.store_id
GROUP BY s.region;

SELECT rf.refund_id, rf.refund_amount, r.return_id
FROM product_returns r
RIGHT JOIN refunds rf ON r.return_id = rf.return_id;

SELECT r.return_id, p.product_name, c.customer_name
FROM product_returns r
INNER JOIN products p ON r.product_id = p.product_id
INNER JOIN customers c ON r.customer_id = c.customer_id
WHERE r.return_reason IS NULL;

SELECT r.return_id
FROM product_returns r
WHERE r.return_id NOT IN (SELECT return_id FROM refunds);

SELECT r.return_id, c.customer_name
FROM product_returns r
INNER JOIN customers c ON r.customer_id = c.customer_id
WHERE NOT EXISTS (
    SELECT 1 FROM refunds rf WHERE rf.return_id = r.return_id
);

SELECT s.store_name, s.region, SUM(rf.refund_amount) AS store_refund
FROM stores s
INNER JOIN product_returns r ON s.store_id = r.store_id
INNER JOIN refunds rf ON r.return_id = rf.return_id
GROUP BY s.store_id, s.store_name, s.region
HAVING SUM(rf.refund_amount) >= ALL (
    SELECT SUM(rf2.refund_amount)
    FROM stores s2
    INNER JOIN product_returns r2 ON s2.store_id = r2.store_id
    INNER JOIN refunds rf2 ON r2.return_id = rf2.return_id
    WHERE s2.region = s.region
    GROUP BY s2.store_id
);

SELECT s.store_name, s.region, SUM(rf.refund_amount) AS store_refund
FROM stores s
INNER JOIN product_returns r ON s.store_id = r.store_id
INNER JOIN refunds rf ON r.return_id = rf.return_id
GROUP BY s.store_id, s.store_name, s.region
HAVING SUM(rf.refund_amount) > ANY (
    SELECT SUM(rf2.refund_amount)
    FROM stores s2
    INNER JOIN product_returns r2 ON s2.store_id = r2.store_id
    INNER JOIN refunds rf2 ON r2.return_id = rf2.return_id
    WHERE s2.region = s.region AND s2.store_id <> s.store_id
    GROUP BY s2.store_id
);

SELECT p.product_name, SUM(r.qty_returned) AS qty_returned
FROM products p
INNER JOIN product_returns r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(r.qty_returned) > (
    SELECT AVG(prod_ret)
    FROM (SELECT SUM(qty_returned) AS prod_ret FROM product_returns GROUP BY product_id) t
);

SELECT c.customer_name
FROM customers c
WHERE c.customer_id IN (
    SELECT r.customer_id
    FROM product_returns r
    WHERE r.return_id IN (
        SELECT rf.return_id FROM refunds rf WHERE rf.refund_amount > (SELECT AVG(refund_amount) FROM refunds)
    )
);

/*
output
Q1 Return rate > 10%: Smart Watch (25.00% -> 5/20)
Q2 Returns with no refund: Meera (return 4)
Q3 Highest refund store: Chennai Flagship (16000.00)
Q4 Employees & managers: Divya -> Rajesh, Nikhil -> Rajesh, Rajesh -> NULL
Q11 NOT IN with NULL in refunds: returns 0 rows (EMPTY SET - NULL pitfall!)
Q12 NOT EXISTS fix: returns Return 4 (Meera) properly
Q13 ALL highest in South region: Chennai Flagship (16000.00)
Q14 ANY > another South store: Chennai Flagship (16000.00), Bengaluru Central (6000.00)
Q15 Nested #1 (> avg qty returned 3.33): Smart Watch (5)
Q16 Nested #2 (refund > avg refund 6625.00): Aarav

we solved ten retail return questions including return rate above 10 percent and self join manager lookup
we proved how one null inside refunds breaks not in by returning zero rows and fixed it using not exists
we also used any all and two nested subqueries to rank store refunds within regions and spot high value refunds
*/
