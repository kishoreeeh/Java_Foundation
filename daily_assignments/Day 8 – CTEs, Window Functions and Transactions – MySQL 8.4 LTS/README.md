# Day 8 – CTEs, Window Functions and Transactions – MySQL 8.4 LTS

MySQL 8.4 LTS scripts and notes covering `START TRANSACTION`, `COMMIT`, `ROLLBACK`, `SAVEPOINT`, `SELECT ... FOR UPDATE`, isolation levels (`READ COMMITTED` vs `REPEATABLE READ`), ACID vs MyISAM, CTEs, and window functions (`ROW_NUMBER`, `RANK`, `DENSE_RANK`, `LAG`, `LEAD`, `SUM() OVER`).

## Folder Structure
- [`Set1_BankFundsTransfer/`](./Set1_BankFundsTransfer) — Bank Funds Transfer (`setup.sql`, `transfer.sql`, `statement_cte.sql`, `isolation_note.md`)
- [`Set2_AirlineSeatBooking/`](./Set2_AirlineSeatBooking) — Airline Seat Booking (`setup.sql`, `booking_transaction.sql`, `ranking_report.sql`, `locking_note.md`)
- [`Set3_RetailInventoryReservation/`](./Set3_RetailInventoryReservation) — Retail Inventory Reservation (`setup.sql`, `reservation.sql`, `rank_report.sql`, `acid_explanation.md`)
