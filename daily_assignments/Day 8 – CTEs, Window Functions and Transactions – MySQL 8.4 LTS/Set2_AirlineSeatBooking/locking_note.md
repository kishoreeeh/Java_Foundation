# Set 2 – Airline Seat Booking: Row Locking & Ranking Notes

## 1. Two-Session Simultaneous Booking Simulation (`SELECT ... FOR UPDATE`)

| Time | Session A (Customer 1: Ananya) | Session B (Customer 2: Arjun) | InnoDB Lock Behaviour |
| :---: | :--- | :--- | :--- |
| **T1** | `START TRANSACTION;` | `START TRANSACTION;` | Both transactions begin. |
| **T2** | `SELECT ... FROM seats WHERE flight_code='AI-101' AND seat_no='12A' FOR UPDATE;` | — | Session A acquires an **exclusive row lock (X-lock)** on seat `12A` (`status = 'AVAILABLE'`). |
| **T3** | — | `SELECT ... FROM seats WHERE flight_code='AI-101' AND seat_no='12A' FOR UPDATE;` | Session B **blocks and waits** because `12A` is locked by Session A. |
| **T4** | `INSERT INTO bookings ...; UPDATE seats SET status='BOOKED'; COMMIT;` | *(still waiting)* | Session A inserts booking, marks `12A` as `BOOKED`, and releases the X-lock on `COMMIT`. |
| **T5** | — | *(unblocks immediately)* | Session B now reads the fresh committed row: `status = 'BOOKED'`, so it runs `ROLLBACK` and tells Arjun the seat is taken. |

## 2. `RANK()` vs `DENSE_RANK()` on Tied Fares
When `Priya` and `Rohan` tie at `7000.00` (both rank `3`):
- **`RANK()`** skips rank `4` because two people tied at `3`, so `Meera` (`5200.00`) gets **`5`**.
- **`DENSE_RANK()`** does not leave gaps after ties, so `Meera` gets **`4`**.

```text
we simulated two simultaneous booking sessions using select for update on seat 12a
session b waits until session a commits and then rolls back cleanly when it sees status booked
we also explained how rank leaves a gap after tied fares while dense rank keeps numbers consecutive
```
