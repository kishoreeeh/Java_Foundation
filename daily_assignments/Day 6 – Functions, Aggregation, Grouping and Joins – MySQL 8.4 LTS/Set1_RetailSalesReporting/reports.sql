USE retail_sales_db;

SELECT p.product_name, SUM(oi.line_total) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 5;

SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS order_month, SUM(oi.line_total) AS monthly_sales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY order_month;

SELECT c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3;

SELECT c.city, ROUND(AVG(order_totals.basket_value), 2) AS avg_basket_value
FROM customers c
JOIN (
    SELECT o.order_id, o.customer_id, SUM(oi.line_total) AS basket_value
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.customer_id
) order_totals ON c.customer_id = order_totals.customer_id
GROUP BY c.city;

SELECT o.order_id, c.customer_name, o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;

SELECT c.customer_id, c.customer_name, c.city
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

SELECT p.category,
       SUM(oi.line_total) AS category_revenue,
       ROUND(SUM(oi.line_total) * 100.0 / (SELECT SUM(line_total) FROM order_items), 2) AS revenue_share_pct
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

SELECT o.order_date, SUM(oi.line_total) AS day_sales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_date
ORDER BY day_sales DESC
LIMIT 1;

SELECT o.order_id,
       CONCAT(UPPER(c.customer_name), ' (', UPPER(c.city), ')') AS customer_label,
       DATE_FORMAT(o.order_date, '%d-%b-%Y') AS formatted_date,
       DATEDIFF(o.shipped_date, o.order_date) AS days_to_ship,
       ROUND(SUM(oi.line_total), 2) AS order_total
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, c.customer_name, c.city, o.order_date, o.shipped_date
ORDER BY o.order_id;

SELECT COUNT(*) AS total_orders,
       COUNT(discount_amount) AS orders_with_discount,
       SUM(discount_amount) AS total_discount,
       ROUND(AVG(discount_amount), 2) AS avg_over_non_null,
       ROUND(AVG(IFNULL(discount_amount, 0)), 2) AS avg_across_all_orders
FROM orders;

SELECT c.city, COUNT(o.order_id) AS shipped_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.shipped_date IS NOT NULL
GROUP BY c.city
HAVING COUNT(o.order_id) >= 2;

/*
output
Q1 Top-5 products: Office Chair (19500.00), Wireless Mouse (3200.00), Laptop Stand (3000.00), Water Bottle (3000.00), Desk Lamp (2400.00)
Q2 Month-wise sales: 2026-10 (22500.00), 2026-11 (9200.00), 2026-12 (800.00)
Q3 >3 orders: Aarav (4 orders)
Q4 Avg basket by city: Bengaluru (7200.00), Chennai (3020.00), Mumbai (3000.00)
Q5 Orders without payment: Order 8 (Meera, 2026-12-01)
Q6 Customers with no orders: Karthik (Delhi), Divya (Pune)
Q7 Category share: Furniture (67.38%), Electronics (19.08%), Kitchen (13.54%)
Q8 Highest sales day: 2026-10-18 (13000.00)
NULL demo: COUNT(*) = 8, COUNT(discount_amount) = 4, SUM = 500.00, AVG = 125.00 vs IFNULL AVG = 62.50

we wrote all eight retail sales reporting queries using group by having left joins and subqueries
we formatted customer labels and shipping durations using upper concat datediff date_format and round
we also demonstrated how null values are ignored by count column sum and avg unless handled with ifnull
*/
