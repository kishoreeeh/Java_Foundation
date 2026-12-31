USE order_fulfilment_db;

CREATE OR REPLACE VIEW vw_order_summary AS
SELECT o.order_id,
       o.order_no,
       c.customer_name,
       p.product_name,
       ol.qty,
       p.selling_price,
       ol.line_total,
       o.order_date,
       o.status
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN order_lines ol ON o.order_id = ol.order_id
INNER JOIN products p ON ol.product_id = p.product_id;

CREATE OR REPLACE VIEW vw_low_stock AS
SELECT product_id, product_name, stock_qty, reorder_level
FROM products
WHERE stock_qty < reorder_level
WITH CHECK OPTION;

SELECT * FROM vw_order_summary;
SELECT * FROM vw_low_stock;

UPDATE vw_low_stock SET stock_qty = 9 WHERE product_id = 2;

UPDATE vw_low_stock SET stock_qty = 20 WHERE product_id = 2;

/*
output
vw_order_summary: shows 3 orders without exposing cost_price or supplier_name.
vw_low_stock: shows USB-C Cable (stock 5 < 15) and Laptop Stand (stock 8 < 12).
Valid update (stock_qty = 9 < 15): 1 row updated cleanly.
Invalid update (stock_qty = 20 >= 15): ERROR 1369 (HY000): CHECK OPTION failed 'order_fulfilment_db.vw_low_stock'.

we created vw_order_summary to hide supplier names and cost prices from fulfillment staff
we created vw_low_stock with check option so updates cannot move a low stock row outside the view filter
testing both updates shows valid stock stays allowed while exceeding reorder level is blocked
*/
