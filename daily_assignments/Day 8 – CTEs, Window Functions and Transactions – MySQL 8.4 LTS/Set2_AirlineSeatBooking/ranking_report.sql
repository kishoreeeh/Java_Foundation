USE airline_booking_db;

SELECT flight_code,
       passenger_name,
       fare,
       RANK() OVER (PARTITION BY flight_code ORDER BY fare DESC) AS fare_rank,
       DENSE_RANK() OVER (PARTITION BY flight_code ORDER BY fare DESC) AS fare_dense_rank
FROM bookings
ORDER BY flight_code, fare DESC, booking_id;

WITH ranked_bookings AS (
    SELECT booking_id,
           flight_code,
           passenger_name,
           fare,
           RANK() OVER (PARTITION BY flight_code ORDER BY fare DESC) AS fare_rank,
           DENSE_RANK() OVER (PARTITION BY flight_code ORDER BY fare DESC) AS fare_dense_rank
    FROM bookings
)
SELECT flight_code,
       passenger_name,
       fare,
       fare_rank,
       fare_dense_rank,
       SUM(fare) OVER (PARTITION BY flight_code ORDER BY fare DESC, booking_id) AS running_flight_revenue
FROM ranked_bookings
ORDER BY flight_code, fare DESC, booking_id;

SELECT b.flight_code, b.passenger_name, b.fare
FROM bookings b
WHERE b.fare > (
    SELECT AVG(b2.fare)
    FROM bookings b2
    WHERE b2.flight_code = b.flight_code
)
ORDER BY b.flight_code, b.fare DESC;

/*
output
AI-101 RANK vs DENSE_RANK (with Ananya 8000 added):
  Aarav (8500) -> RANK 1, DENSE_RANK 1 | running_revenue = 8500.00
  Ananya (8000)-> RANK 2, DENSE_RANK 2 | running_revenue = 16500.00
  Priya (7000) -> RANK 3, DENSE_RANK 3 | running_revenue = 23500.00
  Rohan (7000) -> RANK 3, DENSE_RANK 3 | running_revenue = 30500.00
  Meera (5200) -> RANK 5, DENSE_RANK 4 | running_revenue = 35700.00
Above flight average fare (AI-101 avg = 7140.00, AI-202 avg = 7000.00):
  AI-101: Aarav (8500.00), Ananya (8000.00) | AI-202: Karthik (9200.00)

we ranked passengers per flight using rank and dense rank to compare how ties affect the next rank number
we wrapped the query in a cte and added a running revenue total using sum over partition by flight
we also used a correlated subquery to list passengers paying above their own flight average fare
*/
