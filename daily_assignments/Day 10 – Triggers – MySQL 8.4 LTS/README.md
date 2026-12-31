# Day 10 – Triggers – MySQL 8.4 LTS

MySQL 8.4 LTS triggers (`BEFORE` and `AFTER` triggers with `OLD`/`NEW` references, `SIGNAL SQLSTATE '45000'`, audit logging, derived column maintenance, and `information_schema.TRIGGERS`) across all 3 sets.

## Folder Structure
- [`Set1_RetailPriceChangeAudit/`](./Set1_RetailPriceChangeAudit) — Retail Price Change Audit (`setup.sql`, `triggers.sql`, `test_evidence.sql`, `pitfalls_note.md`)
- [`Set2_BankAccountBalanceGuard/`](./Set2_BankAccountBalanceGuard) — Bank Account Balance Guard (`setup.sql`, `triggers.sql`, `test_evidence.sql`, `trigger_limitations.md`)
- [`Set3_HospitalBedCapacityControl/`](./Set3_HospitalBedCapacityControl) — Hospital Bed Capacity Control (`setup.sql`, `triggers.sql`, `test_evidence.sql`, `justification_note.md`)
