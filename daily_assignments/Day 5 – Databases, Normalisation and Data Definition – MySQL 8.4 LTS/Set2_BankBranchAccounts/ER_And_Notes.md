# Set 2 – Bank Branch Accounts: Normalisation, ER Diagram & Data Types

## 1. 3NF / BCNF Normalisation & Keys
Original sheet: `(customer, address, account_number, account_type, branch, relationship_manager, balance)`

- **Candidate Keys:** `account_number` (in accounts), `branch_code` (in branches), `phone` (in customers), `rm_email` (in relationship_managers).
- **Composite Key Option:** `(customer_id, account_number)` can uniquely identify customer-account ownership if joint accounts were allowed, while `account_id` / `account_number` serves as the simple key here.
- **3NF/BCNF Decomposition:**
  - `branches (branch_id PK, branch_code UK, branch_name, city)`
  - `relationship_managers (rm_id PK, rm_name, rm_email UK, branch_id FK)` — ensures `branch_id` depends on the RM key (BCNF).
  - `customers (customer_id PK, customer_name, address, phone UK, kyc_status)`
  - `accounts (account_id PK, account_number UK, customer_id FK, branch_id FK, rm_id FK, account_type, balance, opened_date)`

## 2. ER Diagram
![Set 2 ER Diagram](./er_diagram.png)

```mermaid
erDiagram
    BRANCHES ||--o{ RELATIONSHIP_MANAGERS : employs
    BRANCHES ||--o{ ACCOUNTS : holds
    RELATIONSHIP_MANAGERS ||--o{ ACCOUNTS : manages
    CUSTOMERS ||--o{ ACCOUNTS : owns

    BRANCHES {
        int branch_id PK
        varchar branch_code UK
        varchar branch_name
        varchar city
    }
    RELATIONSHIP_MANAGERS {
        int rm_id PK
        varchar rm_name
        varchar rm_email UK
        int branch_id FK
    }
    CUSTOMERS {
        int customer_id PK
        varchar customer_name
        varchar address
        varchar phone UK
        varchar kyc_status
    }
    ACCOUNTS {
        int account_id PK
        varchar account_number UK
        int customer_id FK
        int branch_id FK
        int rm_id FK
        varchar account_type
        decimal balance
        date opened_date
    }
```

## 3. Data Types Justification
- **`DECIMAL(15, 2)` for `balance`:** Exact fixed-point arithmetic avoids binary floating-point rounding errors (`0.1 + 0.2 != 0.3`) common in `FLOAT` or `DOUBLE`.
- **`INT AUTO_INCREMENT` for surrogate PKs:** Compact 4-byte integer keys speed up B-Tree joins compared to long strings.
- **`VARCHAR(20)` for `account_number` & `account_type`:** Preserves leading zeros and formatting while saving variable space.
- **`DATE` for `opened_date`:** Supports native date range queries (`BETWEEN`) without time-zone confusion.

## 4. DROP vs TRUNCATE vs DELETE & ALTER Effects
| Command | Type | Rollback? | `AUTO_INCREMENT` Effect |
| :--- | :--- | :--- | :--- |
| **`DELETE FROM ...`** | DML | Yes (inside transaction) | Keeps current counter (`next id = 4`). |
| **`TRUNCATE TABLE ...`** | DDL | No (auto-commits) | Resets counter back to `1`. |
| **`DROP TABLE ...`** | DDL | No (auto-commits) | Removes table schema + data completely. |

```text
we normalized the bank sheet into four bcnf tables and listed candidate keys and foreign keys
we chose decimal 15 2 for account balances to avoid floating point rounding mistakes in money
we documented how delete keeps auto increment and supports rollback while truncate and drop auto commit
```
