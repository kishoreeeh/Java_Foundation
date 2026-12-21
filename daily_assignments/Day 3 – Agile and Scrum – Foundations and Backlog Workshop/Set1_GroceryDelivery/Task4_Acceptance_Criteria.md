# Set 1 – Task 4: Acceptance Criteria (Given / When / Then)

Below are Behaviour-Driven acceptance criteria for **5 stories**, including a **negative scenario** on promo codes.

---

### 1. US-102 — Keyword Product Search
- **Given** the shopper is on the home screen and store `"Downtown Branch"` is selected,
- **When** the shopper types `"milk"` (at least 2 characters) in the search bar,
- **Then** auto-suggestions appear within 500 ms showing matching active products from that branch along with their price.

### 2. US-104 — Out of Stock Indicator
- **Given** item `"Organic Whole Milk 1L"` has quantity `0` in `"Downtown Branch"` inventory,
- **When** the shopper views the search results or product page,
- **Then** the item displays an `"Out of Stock"` badge and the `"Add to Cart"` button is disabled.

### 3. US-106 — Apply Promo Code (Includes Negative Scenario)
- **Scenario A (Valid Promo):**
  - **Given** the shopper has items totalling `$60.00` in the cart and promo `"FRESH10"` gives 10% off orders `$50+`,
  - **When** the shopper enters `"FRESH10"` and taps `"Apply"`,
  - **Then** a `$6.00` discount line is shown and the payable total updates to `$54.00`.
- **Scenario B (Negative — Expired or Below Minimum Promo):**
  - **Given** the shopper enters an expired code `"OLD20"` or has a cart total below the `$50` minimum,
  - **When** the shopper taps `"Apply"`,
  - **Then** no discount is applied, the cart total stays unchanged, and an error message explains why (`"Promo code expired"` or `"Minimum order of $50 required"`).

### 4. US-107 — 1-Hour Home-Delivery Slot Selection
- **Given** the shopper is on the delivery-slot screen with slots `"5–6 PM"` (available) and `"3–4 PM"` (full),
- **When** the shopper selects `"5–6 PM"` and proceeds to payment,
- **Then** the slot is temporarily held for 10 minutes during checkout, while `"3–4 PM"` cannot be selected.

### 5. US-110 — Order Stage Notifications
- **Given** an order has been placed and confirmed,
- **When** the store picker marks the order as `"Packed"` and later the rider marks it `"Out for Delivery"`,
- **Then** the shopper's order screen and push notification update to the new status with a timestamp within 5 seconds.

```text
we wrote given when then acceptance criteria for five key stories so developers and qa share exact expectations
including a negative scenario for expired or ineligible promo codes prevents billing bugs at checkout
clear triggers and measurable outcomes remove guesswork during sprint review and testing
```
