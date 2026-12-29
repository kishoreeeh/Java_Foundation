USE airline_booking_db;

START TRANSACTION;

SELECT seat_id, status
FROM seats
WHERE flight_code = 'AI-101' AND seat_no = '12A'
FOR UPDATE;

INSERT INTO bookings (flight_code, seat_no, passenger_name, fare)
SELECT 'AI-101', '12A', 'Ananya', 8000.00
FROM seats
WHERE flight_code = 'AI-101' AND seat_no = '12A' AND status = 'AVAILABLE';

UPDATE seats
SET status = 'BOOKED'
WHERE flight_code = 'AI-101' AND seat_no = '12A' AND status = 'AVAILABLE';

COMMIT;

SELECT flight_code, seat_no, status FROM seats WHERE flight_code = 'AI-101' AND seat_no = '12A';

START TRANSACTION;

SELECT seat_id, status
FROM seats
WHERE flight_code = 'AI-101' AND seat_no = '12A'
FOR UPDATE;

ROLLBACK;

SELECT booking_id, passenger_name, seat_no FROM bookings WHERE flight_code = 'AI-101' AND seat_no = '12A';

/*
output
Session 1: Locked seat 12A with FOR UPDATE while AVAILABLE, inserted booking for Ananya, updated 12A -> BOOKED, and COMMITted.
Session 2 (waited until Session 1 COMMIT, then saw status = 'BOOKED'): executed ROLLBACK without double-booking 12A.

we used select for update to acquire an exclusive row lock on seat 12a before inserting the booking
when session 1 commits seat 12a becomes booked so session 2 sees booked after the lock releases and rolls back
this guarantees two customers cannot double book the exact same airline seat
*/
