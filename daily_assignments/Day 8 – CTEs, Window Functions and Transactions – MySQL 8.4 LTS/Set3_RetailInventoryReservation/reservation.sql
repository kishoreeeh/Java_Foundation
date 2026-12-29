USE inventory_reservation_db;

SELECT product_id, product_name, stock FROM products WHERE product_id IN (1, 2);

START TRANSACTION;

UPDATE products SET stock = stock - 2 WHERE product_id = 1 AND stock >= 2;
INSERT INTO orders (customer_name, order_status, order_date) VALUES ('Aarav', 'CONFIRMED', CURDATE());
INSERT INTO order_lines (order_id, product_id, qty, line_amount) VALUES (LAST_INSERT_ID(), 1, 2, 3000.00);

COMMIT;

SELECT product_id, stock FROM products WHERE product_id = 1;

START TRANSACTION;

UPDATE products SET stock = stock - 5 WHERE product_id = 1 AND stock >= 5;
INSERT INTO orders (customer_name, order_status, order_date) VALUES ('Priya', 'PENDING', CURDATE());
INSERT INTO order_lines (order_id, product_id, qty, line_amount) VALUES (LAST_INSERT_ID(), 1, 5, 7500.00);

UPDATE products SET stock = stock - 20 WHERE product_id = 2 AND stock >= 20;

ROLLBACK;

SELECT product_id, stock FROM products WHERE product_id IN (1, 2);
SELECT order_id, customer_name, order_status FROM orders;

/*
output
Initial stock: Product 1 = 50, Product 2 = 10
After Aarav valid order (qty 2 of Product 1): Product 1 stock = 48, orders has Aarav CONFIRMED (COMMIT).
Priya order failed on Product 2 (requested qty 20, only 10 in stock -> 0 rows updated / CHECK fails if forced):
  ROLLBACK executed -> Product 1 restored to 48, Product 2 remains 10, Priya order & lines rolled back completely.

we placed stock decrement order insert and order line insert inside one atomic transaction
when priya ordered more wireless mice than available stock rollback undid the earlier laptop stand decrement too
this prevents partial orders or lost inventory when any line item or payment fails
*/
