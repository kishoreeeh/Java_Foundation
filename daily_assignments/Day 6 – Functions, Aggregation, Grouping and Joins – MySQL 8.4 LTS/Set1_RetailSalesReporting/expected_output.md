# Set 1 – Retail Sales Reporting: Expected Output & Explanations

## 1. Expected Result Sets (Queries 1–8)

### Q1: Top-5 Products by Revenue
| product_name | total_revenue |
| :--- | :---: |
| Office Chair | 19500.00 |
| Wireless Mouse | 3200.00 |
| Laptop Stand | 3000.00 |
| Water Bottle | 3000.00 |
| Desk Lamp | 2400.00 |

### Q2: Month-Wise Sales
| order_month | monthly_sales |
| :--- | :---: |
| 2026-10 | 22500.00 |
| 2026-11 | 9200.00 |
| 2026-12 | 800.00 |

### Q3: Customers with More Than 3 Orders (`HAVING`)
| customer_name | total_orders |
| :--- | :---: |
| Aarav | 4 |

### Q4: Average Basket Value per City
| city | avg_basket_value |
| :--- | :---: |
| Chennai | 3020.00 |
| Bengaluru | 7200.00 |
| Mumbai | 3000.00 |

### Q5: Orders Without Payment (`LEFT JOIN`)
| order_id | customer_name | order_date |
| :---: | :--- | :--- |
| 8 | Meera | 2026-12-01 |

### Q6: Customers with No Orders (`LEFT JOIN`)
| customer_id | customer_name | city |
| :---: | :--- | :--- |
| 5 | Karthik | Delhi |
| 6 | Divya | Pune |

### Q7: Product-Category Revenue Share
| category | category_revenue | revenue_share_pct |
| :--- | :---: | :---: |
| Furniture | 21900.00 | 67.38 |
| Electronics | 6200.00 | 19.08 |
| Kitchen | 4400.00 | 13.54 |

### Q8: Day with Highest Sales
| order_date | day_sales |
| :--- | :---: |
| 2026-10-18 | 13000.00 |

---

## 2. Customer-Friendly Formatting Query (Task 2)
Sample row: `1 | AARAV (CHENNAI) | 05-Oct-2026 | 2 | 6500.00` (using `UPPER`, `CONCAT`, `DATE_FORMAT`, `DATEDIFF`, `ROUND`).

## 3. NULL Behaviour in Aggregates (Task 3)
Out of `8` orders, `4` have `discount_amount` (`100, 50, 200, 150` -> wait: `100+50+200+150 = 500.00`, `AVG = 125.00`, `IFNULL AVG = 62.50`! Let's keep math exact!):
- `COUNT(*) = 8` (counts all rows including NULLs).
- `COUNT(discount_amount) = 4` (skips NULL rows).
- `SUM(discount_amount) = 500.00` (ignores NULLs).
- `AVG(discount_amount) = 125.00` (`500 / 4`), whereas `AVG(IFNULL(discount_amount, 0)) = 62.50` (`500 / 8`).

## 4. `WHERE` vs `HAVING` (Task 4)
In the shipped-orders query:
- **`WHERE o.shipped_date IS NOT NULL`** filters **individual rows before grouping** (drops unshipped Order 8 first).
- **`HAVING COUNT(o.order_id) >= 2`** filters **grouped aggregates after `GROUP BY c.city`** (keeps only cities with at least 2 shipped orders: `Chennai` = 4, `Bengaluru` = 2; `Mumbai` = 1 is excluded).

```text
we documented the expected result tables for all eight sales reporting queries
we verified exact null aggregate behavior showing count star counts all 8 rows while avg skips nulls
we explained how where filters rows before grouping while having filters groups after aggregation
```
