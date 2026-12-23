USE retail_inventory_db;

INSERT INTO categories (category_name) VALUES
('Electronics'), ('Furniture'), ('Stationery'), ('Kitchen'), ('Clothing'),
('Footwear'), ('Sports'), ('Toys'), ('Groceries'), ('Hardware');

INSERT INTO suppliers (supplier_name, supplier_phone) VALUES
('Apex Traders', '9876500001'), ('Bright Supplies', '9876500002'),
('Crown Goods', '9876500003'), ('Delta Imports', '9876500004'),
('Everest Wholesale', '9876500005'), ('Fusion Mart', '9876500006'),
('Global Craft', '9876500007'), ('Horizon Fabrics', '9876500008'),
('Ideal Distributors', '9876500009'), ('Jupiter Co', '9876500010');

INSERT INTO products (sku, product_name, category_id, supplier_id, is_discontinued) VALUES
('SKU-101', 'Wireless Mouse', 1, 1, FALSE),
('SKU-102', 'Office Chair', 2, 2, FALSE),
('SKU-103', 'A4 Notebook Pack', 3, 3, FALSE),
('SKU-104', 'Steel Kettle', 4, 4, FALSE),
('SKU-105', 'Cotton T-Shirt', 5, 5, FALSE),
('SKU-106', 'Running Shoes', 6, 6, FALSE),
('SKU-107', 'Cricket Bat', 7, 7, FALSE),
('SKU-108', 'Wooden Puzzle', 8, 8, FALSE),
('SKU-109', 'Olive Oil 1L', 9, 9, FALSE),
('SKU-110', 'Old Corded Phone', 1, 10, TRUE);

INSERT INTO warehouses (warehouse_name, city) VALUES
('WH-Chennai', 'Chennai'), ('WH-Bengaluru', 'Bengaluru'),
('WH-Mumbai', 'Mumbai'), ('WH-Delhi', 'Delhi'),
('WH-Hyderabad', 'Hyderabad'), ('WH-Pune', 'Pune'),
('WH-Kolkata', 'Kolkata'), ('WH-Kochi', 'Kochi'),
('WH-Jaipur', 'Jaipur'), ('WH-Ahmedabad', 'Ahmedabad');

INSERT INTO inventory (sku, warehouse_id, quantity, reorder_level) VALUES
('SKU-101', 1, 120, 20),
('SKU-102', 2, 35, 10),
('SKU-103', 3, 250, 50),
('SKU-104', 4, 60, 15),
('SKU-105', 5, 180, 30),
('SKU-106', 6, 75, 20),
('SKU-107', 7, 40, 10),
('SKU-108', 8, 95, 25),
('SKU-109', 9, 140, 30),
('SKU-110', 10, 5, 10);

INSERT INTO products (sku, product_name, category_id, supplier_id)
VALUES ('SKU-101', 'Duplicate Mouse', 1, 1);

INSERT INTO products (sku, product_name, category_id, supplier_id)
VALUES ('SKU-111', 'Invalid Parent Item', 999, 1);

INSERT INTO inventory (sku, warehouse_id, quantity, reorder_level)
VALUES ('SKU-101', 2, -5, 10);

INSERT INTO products (sku, product_name, category_id, supplier_id)
VALUES ('SKU-112', NULL, 1, 1);

SELECT supplier_id, supplier_name, supplier_phone FROM suppliers WHERE supplier_id = 1;
UPDATE suppliers SET supplier_phone = '9999911111' WHERE supplier_id = 1;
SELECT supplier_id, supplier_name, supplier_phone FROM suppliers WHERE supplier_id = 1;

SELECT i.inventory_id, p.sku, p.product_name, p.is_discontinued
FROM inventory i
JOIN products p ON i.sku = p.sku
WHERE p.is_discontinued = TRUE;

DELETE FROM inventory
WHERE sku IN (SELECT sku FROM products WHERE is_discontinued = TRUE);

DELETE FROM products
WHERE is_discontinued = TRUE;

SELECT sku, product_name FROM products ORDER BY sku;

/*
output
Valid inserts: 10 rows inserted into categories, suppliers, products, warehouses, inventory.
Failing insert 1 (Duplicate PK): ERROR 1062 (23000): Duplicate entry 'SKU-101' for key 'products.PRIMARY'
Failing insert 2 (Missing FK): ERROR 1452 (23000): Cannot add or update a child row: a foreign key constraint fails
Failing insert 3 (Negative qty): ERROR 3819 (HY000): Check constraint 'chk_qty_non_neg' is violated.
Failing insert 4 (NULL mandatory): ERROR 1048 (23000): Column 'product_name' cannot be null
After UPDATE: Apex Traders phone updated from 9876500001 to 9999911111.
After DELETE: Discontinued SKU-110 removed from inventory first (ON DELETE RESTRICT) then from products (9 products remain).

we inserted 10 valid rows in each table and tested four deliberate constraint failures
we updated a supplier phone number and removed discontinued skus after clearing child inventory rows
select queries before and after confirm that both changes worked cleanly without breaking referential integrity
*/
