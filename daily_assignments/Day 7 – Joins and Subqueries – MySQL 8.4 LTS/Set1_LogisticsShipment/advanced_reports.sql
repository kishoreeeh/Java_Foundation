USE logistics_db;

SELECT s.shipment_id, c.carrier_name, (s.actual_days - s.expected_days) AS delay_days
FROM shipments s
INNER JOIN carriers c ON s.carrier_id = c.carrier_id
WHERE s.actual_days - s.expected_days > 2;

SELECT h.hub_id, h.hub_name
FROM hubs h
LEFT JOIN shipments s ON h.hub_id = s.hub_id AND s.status = 'IN_TRANSIT'
WHERE s.shipment_id IS NULL;

SELECT e.emp_name AS employee, m.emp_name AS supervisor
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.emp_id;

SELECT c.customer_name, s.shipment_id, s.shipping_cost
FROM customers c
LEFT JOIN shipments s ON c.customer_id = s.customer_id;

SELECT s.shipment_id, de.event_type, de.event_date
FROM delivery_events de
RIGHT JOIN shipments s ON de.shipment_id = s.shipment_id;

SELECT s.shipment_id, cu.customer_name, h.hub_name, ca.carrier_name, s.status
FROM shipments s
INNER JOIN customers cu ON s.customer_id = cu.customer_id
INNER JOIN hubs h ON s.hub_id = h.hub_id
INNER JOIN carriers ca ON s.carrier_id = ca.carrier_id;

SELECT ca.carrier_name, COUNT(s.shipment_id) AS total_shipments, SUM(s.shipping_cost) AS total_revenue
FROM carriers ca
LEFT JOIN shipments s ON ca.carrier_id = s.carrier_id
GROUP BY ca.carrier_id, ca.carrier_name;

SELECT h.hub_name, e.emp_name
FROM hubs h
LEFT JOIN employees e ON h.hub_id = e.hub_id;

SELECT s.shipment_id, cu.customer_name, de.event_type
FROM shipments s
INNER JOIN customers cu ON s.customer_id = cu.customer_id
INNER JOIN delivery_events de ON s.shipment_id = de.shipment_id
WHERE de.event_type = 'DELAYED';

SELECT c1.customer_name AS customer_1, c2.customer_name AS customer_2, c1.city
FROM customers c1
INNER JOIN customers c2 ON c1.city = c2.city AND c1.customer_id < c2.customer_id;

SELECT c.customer_id, c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM hubs h
    WHERE NOT EXISTS (
        SELECT 1
        FROM shipments s
        WHERE s.customer_id = c.customer_id AND s.hub_id = h.hub_id
    )
);

SELECT ca.carrier_name, ROUND(AVG(s.actual_days - s.expected_days), 2) AS avg_delay
FROM carriers ca
INNER JOIN shipments s ON ca.carrier_id = s.carrier_id
GROUP BY ca.carrier_id, ca.carrier_name
HAVING AVG(s.actual_days - s.expected_days) > ALL (
    SELECT AVG(actual_days - expected_days) FROM shipments
);

SELECT DISTINCT c.customer_name
FROM customers c
WHERE c.customer_id IN (SELECT customer_id FROM shipments WHERE shipping_cost > 1400);

SELECT s.shipment_id, s.shipping_cost
FROM shipments s
WHERE s.shipping_cost > ANY (
    SELECT shipping_cost FROM shipments WHERE carrier_id = 1
);

SELECT DISTINCT c.customer_name
FROM customers c
INNER JOIN shipments s ON c.customer_id = s.customer_id
WHERE s.shipping_cost > 1400;

SELECT DISTINCT h.hub_name
FROM hubs h
INNER JOIN shipments s ON h.hub_id = s.hub_id
WHERE s.status = 'DELIVERED';

SELECT DISTINCT h.hub_name
FROM hubs h
WHERE h.hub_id IN (SELECT hub_id FROM shipments WHERE status = 'DELIVERED');

SELECT h.hub_name,
       (
           SELECT MAX(s2.shipping_cost)
           FROM shipments s2
           WHERE s2.hub_id = h.hub_id
             AND s2.shipping_cost < (
                 SELECT MAX(s3.shipping_cost)
                 FROM shipments s3
                 WHERE s3.hub_id = h.hub_id
             )
       ) AS second_highest_cost
FROM hubs h;

/*
output
Q1 Delayed >2 days: Ship 1 BlueDart (3d), Ship 2 Delhivery (4d), Ship 4 Delhivery (3d), Ship 7 BlueDart (4d)
Q2 Hubs with no IN_TRANSIT outbound shipments: Hub-Chennai, Hub-Kolkata
Q3 Employees & supervisors: Ananya -> Vikram, Karthik -> Vikram, Sneha -> Karthik, Vikram -> NULL
Q4 Customers & shipments: Meera has NULL shipment
Q5 RIGHT JOIN events -> shipments: shows all 7 shipments including 4 without events
Q11 Shipped to every hub: Aarav
Q12 Carriers with avg delay > overall avg (2.00): Delhivery (3.50)
Q18 Second-highest cost per hub: Hub-Chennai (1200.00), Hub-Mumbai (950.00), Hub-Kolkata (NULL - only 1 shipment)

we solved all ten join questions using inner left right and self joins plus in exists any and all subqueries
we rewrote subqueries as joins and noticed joins are faster when tables grow large while subqueries read cleanly
we also wrote a nested subquery to return the second highest shipping cost for each hub
*/
