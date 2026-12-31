# Set 1 – Retail Price Change Audit: Trigger Behaviour & Pitfalls

## 1. Row-Level Execution (`FOR EACH ROW`)
MySQL supports only row-level triggers (`FOR EACH ROW`), **not** statement-level triggers (`FOR EACH STATEMENT`). When our single `UPDATE` changed `2` products (`product_id IN (2, 3)`), `trg_product_price_after_update` fired **twice** and wrote `2` distinct rows into `price_audit`.

## 2. Two Risks of Triggers
1. **Hidden Business Logic:** Developers reading only Java/application code cannot see database triggers firing automatically, making debugging unexpected errors or extra table writes harder.
2. **Cascading Effects & Performance Overhead:** A trigger updating another table can chain into other triggers (or cause lock contention during bulk price imports of 50,000 SKUs, running 50,000 times instead of once).

## 3. When Application Code Is Better
Sending an email/Slack alert to the pricing manager or calling an external e-commerce storefront cache invalidation API belongs in **application code** (not a database trigger), because triggers cannot roll back external HTTP calls if the DB transaction later fails.

## 4. `information_schema.TRIGGERS` Listing
Running `SELECT TRIGGER_NAME, EVENT_MANIPULATION, EVENT_OBJECT_TABLE, ACTION_TIMING FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA = 'price_audit_db'` lists:
- `trg_product_price_after_update` (`UPDATE` / `product_price` / `AFTER`)
- `trg_product_price_before_update` (`UPDATE` / `product_price` / `BEFORE`)

```text
we verified that mysql triggers fire once per affected row during multi row updates
we noted two risks hidden logic and cascading bulk overhead plus when external alerts belong in app code
we also listed all schema triggers cleanly from information_schema triggers
```
