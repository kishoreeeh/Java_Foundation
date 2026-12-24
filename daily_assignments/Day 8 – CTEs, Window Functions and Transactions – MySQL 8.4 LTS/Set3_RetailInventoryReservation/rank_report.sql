USE inventory_reservation_db;

SELECT p.product_id, p.product_name, p.category, p.stock
FROM products p
WHERE p.stock < (
    SELECT AVG(p2.stock)
    FROM products p2
    WHERE p2.category = p.category
)
ORDER BY p.category, p.stock;

WITH category_sales AS (
    SELECT p.product_id,
           p.product_name,
           p.category,
           SUM(ms.total_sales) AS total_revenue,
           ROW_NUMBER() OVER (PARTITION BY p.category ORDER BY SUM(ms.total_sales) DESC) AS rn
    FROM products p
    INNER JOIN monthly_sales ms ON p.product_id = ms.product_id
    GROUP BY p.product_id, p.product_name, p.category
)
SELECT category, rn AS rank_in_category, product_name, total_revenue
FROM category_sales
WHERE rn <= 3
ORDER BY category, rn;

SELECT p.product_name,
       ms.sales_month,
       ms.total_sales,
       LAG(ms.total_sales) OVER (PARTITION BY ms.product_id ORDER BY ms.sales_month) AS prev_month_sales,
       LEAD(ms.total_sales) OVER (PARTITION BY ms.product_id ORDER BY ms.sales_month) AS next_month_sales,
       (ms.total_sales - LAG(ms.total_sales) OVER (PARTITION BY ms.product_id ORDER BY ms.sales_month)) AS mom_change
FROM monthly_sales ms
INNER JOIN products p ON ms.product_id = p.product_id
ORDER BY p.product_id, ms.sales_month;

/*
output
Below category avg stock (Electronics avg = 28.25, Furniture avg = 15.50):
  Electronics: Wireless Mouse (10), Webcam HD (15)
  Furniture  : Study Desk (5), Bookshelf (12)
Top 3 per category (CTE + ROW_NUMBER):
  Electronics: 1. Laptop Stand (120000), 2. USB-C Hub (79200), 3. Webcam HD (73500)
  Furniture  : 1. Office Chair (188500), 2. Study Desk (108000), 3. Bookshelf (67500)
LAG/LEAD sample (Laptop Stand):
  2026-10: 30000 | prev: NULL | next: 42000 | mom_change: NULL
  2026-11: 42000 | prev: 30000 | next: 48000 | mom_change: +12000
  2026-12: 48000 | prev: 42000 | next: NULL  | mom_change: +6000

we used a correlated subquery to find products whose stock is below their category average
we ranked products per category in a cte using row number and partition by to return the top three
we also used lag and lead window functions to compute month on month sales changes per product
*/
