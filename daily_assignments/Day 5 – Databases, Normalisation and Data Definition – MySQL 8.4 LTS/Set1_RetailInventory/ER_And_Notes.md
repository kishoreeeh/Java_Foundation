# Set 1 – Retail Inventory Management: Normalisation, ER Diagram & Evidence

## 1. Anomalies in the Original Spreadsheet
Original flat table: `(SKU, product_name, category, supplier_name, supplier_phone, warehouse, quantity, reorder_level)`

- **Insert Anomaly:** Cannot add a new `Supplier` or `Warehouse` until at least one `Product` is stocked there.
- **Update Anomaly:** If `Apex Traders` changes its phone number, every row for all its products across all warehouses must be updated—missing one row creates inconsistent phone numbers.
- **Delete Anomaly:** If the last stocked item of a `Category` or `Supplier` is deleted, all details of that category or supplier are permanently lost.

## 2. Normalisation to 3NF
- **1NF:** Atomic columns, unique composite key `(SKU, warehouse_id)`.
- **2NF:** Remove partial dependencies on `SKU` (`product_name`, `category`, `supplier`) into `products`, and `warehouse` into `warehouses`.
- **3NF:** Remove transitive dependencies (`supplier_phone` depends on `supplier_id`, not `SKU`; `category_name` depends on `category_id`).
- **Final 3NF Tables:** `categories`, `suppliers`, `products`, `warehouses`, `inventory`.

## 3. ER Diagram
![Set 1 ER Diagram](./er_diagram.jpg)

```mermaid
erDiagram
    CATEGORIES ||--o{ PRODUCTS : classifies
    SUPPLIERS ||--o{ PRODUCTS : supplies
    PRODUCTS ||--o{ INVENTORY : stocked_as
    WAREHOUSES ||--o{ INVENTORY : stores

    CATEGORIES {
        int category_id PK
        varchar category_name UK
    }
    SUPPLIERS {
        int supplier_id PK
        varchar supplier_name
        varchar supplier_phone UK
    }
    PRODUCTS {
        varchar sku PK
        varchar product_name
        int category_id FK
        int supplier_id FK
        boolean is_discontinued
    }
    WAREHOUSES {
        int warehouse_id PK
        varchar warehouse_name UK
        varchar city
    }
    INVENTORY {
        int inventory_id PK
        varchar sku FK
        int warehouse_id FK
        int quantity
        int reorder_level
    }
```

## 4. Deliberately Failing Insert Evidence
1. **Duplicate Key:** `INSERT INTO products (sku, ...) VALUES ('SKU-101', ...)` -> `ERROR 1062 (23000): Duplicate entry 'SKU-101' for key 'products.PRIMARY'`
2. **Missing Parent FK:** `INSERT INTO products (..., category_id, ...) VALUES (..., 999, ...)` -> `ERROR 1452 (23000): Cannot add or update a child row: a foreign key constraint fails`
3. **Negative Quantity (`CHECK`):** `INSERT INTO inventory (..., quantity, ...) VALUES (..., -5, ...)` -> `ERROR 3819 (HY000): Check constraint 'chk_qty_non_neg' is violated.`
4. **NULL in Mandatory Column:** `INSERT INTO products (sku, product_name, ...) VALUES ('SKU-112', NULL, ...)` -> `ERROR 1048 (23000): Column 'product_name' cannot be null`

## 5. MySQL System Databases Explored
- `information_schema` — Read-only metadata views (`TABLES`, `COLUMNS`, `TABLE_CONSTRAINTS`).
- `mysql` — User accounts, privileges, and grant tables.
- `performance_schema` — Runtime query/server instrumentation metrics.
- `sys` — Human-readable summary views built over `performance_schema`.

```text
we removed insert update and delete anomalies by splitting the flat sheet into five 3nf tables
we drew the er diagram showing primary keys foreign keys and one to many relationships
we also documented all four constraint error codes and the four default mysql system databases
```
