USE price_audit_db;

UPDATE product_price SET selling_price = 850.00 WHERE product_id = 1;
SELECT * FROM price_audit;

UPDATE product_price SET selling_price = selling_price + 50.00 WHERE product_id IN (2, 3);
SELECT * FROM price_audit ORDER BY audit_id;

UPDATE product_price SET selling_price = 400.00 WHERE product_id = 1;

SELECT product_id, selling_price FROM product_price WHERE product_id = 1;
SELECT COUNT(*) AS audit_rows_after_failed_update FROM price_audit;

/*
output
Single-row UPDATE (product 1 -> 850.00): 1 audit row inserted (800.00 -> 850.00).
Multi-row UPDATE (products 2 & 3 -> +50.00): 2 audit rows inserted (1500 -> 1550, 300 -> 350), proving row-level firing.
Invalid UPDATE (product 1 -> 400.00 < cost 450.00): ERROR 1644 (45000): Selling price cannot be less than cost price.
Product 1 remains 850.00 and audit row count stays at 3.

we tested single row and multi row updates and verified one audit row is written per changed product
this proves mysql triggers execute for each row rather than once per statement
when we tried updating below cost the before trigger raised an error and wrote zero audit rows
*/
