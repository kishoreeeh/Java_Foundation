# Set 3 – Hospital Patient Records: Normalisation, ER Diagram & SQL vs NoSQL

## 1. 3NF Decomposition Steps
Original wide sheet: `(patient, address, doctor, department, visit_date, diagnosis, prescription, bill_amount)`

1. **Separate `departments` (`department_id PK, department_name UK`):** Avoids repeating department names across every doctor and visit.
2. **Separate `doctors` (`doctor_id PK, doctor_name, department_id FK`):** Eliminates transitive dependency `visit -> doctor -> department`.
3. **Separate `patients` (`patient_id PK, patient_name, address, phone UK`):** Patient address is stored once instead of repeating on every hospital visit.
4. **Separate `visits` (`visit_id PK, patient_id FK, doctor_id FK, visit_date, diagnosis, prescription`):** Links one patient visit to one doctor cleanly.
5. **Separate `billing` (`bill_id PK, visit_id FK UK, bill_amount, bill_status`):** Keeps financial settlement (`OPEN`/`PAID`) cleanly decoupled from clinical notes.

## 2. ER Diagram
![Set 3 ER Diagram](./er_diagram.png)

```mermaid
erDiagram
    DEPARTMENTS ||--o{ DOCTORS : has
    DOCTORS ||--o{ VISITS : conducts
    PATIENTS ||--o{ VISITS : attends
    VISITS ||--|| BILLING : generates

    DEPARTMENTS {
        int department_id PK
        varchar department_name UK
    }
    DOCTORS {
        int doctor_id PK
        varchar doctor_name
        int department_id FK
    }
    PATIENTS {
        int patient_id PK
        varchar patient_name
        varchar address
        varchar phone UK
    }
    VISITS {
        int visit_id PK
        int patient_id FK
        int doctor_id FK
        date visit_date
        varchar diagnosis
        varchar prescription
    }
    BILLING {
        int bill_id PK
        int visit_id FK
        decimal bill_amount
        varchar bill_status
    }
```

## 3. What Happens to Files on `RENAME` / `DROP DATABASE` (MySQL 8.4 LTS)
- Under MySQL 8.4's `datadir/<db_name>/`, each InnoDB table has its own `<table_name>.ibd` tablespace file, while metadata is stored transactionally in the MySQL InnoDB Data Dictionary (`mysql.ibd`).
- **`RENAME TABLE temp_visits TO archived_visits`:** Renames the `.ibd` file on disk and atomically updates the data dictionary entry.
- **`DROP DATABASE temp_hospital_demo`:** Deletes all `.ibd` files inside `<datadir>/temp_hospital_demo/`, removes that folder, and clears its metadata. Recreating the database creates a brand-new empty folder.

## 4. SQL vs NoSQL Comparison (Hospital Patient Records)

| Aspect | SQL (MySQL 8.4 Relational) | NoSQL (Document Store e.g. MongoDB) |
| :--- | :--- | :--- |
| **Structure** | Fixed schema with normalized tables & foreign keys (`patients`, `visits`, `billing`). | Flexible JSON/BSON documents (e.g., nested `visits[]` array inside a `patient` doc). |
| **Consistency** | Strong ACID transactions—billing and visit records always stay in sync. | Eventual consistency by default (multi-document ACID adds overhead). |
| **Scalability** | Vertical scaling (bigger server + read replicas). | Horizontal sharding across commodity servers. |
| **Typical Use** | Core hospital billing, appointments, strict audit & financial records. | Unstructured clinical notes, lab sensor streams, variable medical forms. |

```text
we decomposed the wide hospital sheet into five 3nf tables to remove duplicate patient and doctor details
we documented how mysql 8.4 updates ibd tablespace files during table rename and database drop
we also compared sql and nosql across structure consistency scalability and hospital use cases
```
