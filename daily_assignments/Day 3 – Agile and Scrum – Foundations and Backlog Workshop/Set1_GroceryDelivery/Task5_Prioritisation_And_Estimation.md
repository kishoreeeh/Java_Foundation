# Set 1 – Task 5: MoSCoW Prioritisation & Planning Poker Estimation

## Reference Story Justification
- **Chosen Reference Story:** **US-105 — Add Items & Adjust Quantities in Cart (`2 Story Points`)**
- **Why US-105 is the baseline:** Every developer on the team understands CRUD cart state + simple total math. It has low technical uncertainty, touches UI + local/backend cart state, and takes roughly a day to build and test end-to-end. All other stories are sized relative to `US-105 = 2`:
  - Simpler static/UI-only or single-flag changes -> **1 point** (`US-104`, `US-108`)
  - Moderate logic with validation or filtering -> **3 points** (`US-101`, `US-102`, `US-103`, `US-106`, `US-109a`, `US-110`, `US-112`)
  - Higher complexity / concurrency / external integrations -> **5–8 points** (`US-107`, `US-109b`, `US-111`)

---

## Prioritised & Estimated Product Backlog Table

| Story ID | Epic | Story Summary | MoSCoW Priority | Story Points (Fibonacci) | Target Release |
| :--- | :--- | :--- | :--- | :---: | :--- |
| **US-101** | Browse & Search | Browse groceries by category | **Must Have** | 3 | Sprint 1 (MVP) |
| **US-102** | Browse & Search | Search products by keyword + suggestions | **Must Have** | 3 | Sprint 1 (MVP) |
| **US-104** | Browse & Search | Show Out of Stock badge per branch | **Must Have** | 1 | Sprint 1 (MVP) |
| **US-105** | Cart & Checkout | Add items and update cart quantities | **Must Have** | 2 *(Ref)* | Sprint 1 (MVP) |
| **US-107** | Cart & Checkout | Select 1-hour home-delivery slot | **Must Have** | 5 | Sprint 1 (MVP) |
| **US-109a** | Cart & Checkout | Pay via Cash on Delivery | **Must Have** | 3 | Sprint 1 (MVP) |
| **US-109b** | Cart & Checkout | Pay online via UPI / Card gateway | **Must Have** | 8 | Sprint 2 (MVP) |
| **US-110** | Delivery Tracking | Order stage updates (Packed / Out / Delivered) | **Must Have** | 3 | Sprint 2 (MVP) |
| **US-112** | Delivery Tracking | Picker marks Packed with substitution notes | **Must Have** | 3 | Sprint 2 (MVP) |
| **US-108** | Cart & Checkout | Save multiple delivery addresses | **Should Have** | 1 | Sprint 2 |
| **US-106** | Cart & Checkout | Apply promo code at checkout | **Should Have** | 3 | Sprint 3 |
| **US-111** | Delivery Tracking | Live rider ETA and masked call button | **Should Have** | 5 | Sprint 3 |
| **US-103** | Browse & Search | Filter by dietary tags and price range | **Could Have** | 3 | Sprint 3 |
| **Won't Have (This Release)** | — | Voice-assistant grocery reordering & subscription boxes | **Won't Have** | — | Future Phase |

**Total Estimated Backlog Size:** `43 Story Points` (`31` Must Have · `9` Should Have · `3` Could Have)

```text
we picked cart quantity update as a two point reference story because its logic is clear to everyone
all remaining stories were sized relative to that baseline using fibonacci numbers and planning poker
moscow ranking ensures core browsing slot booking and payment ship first while extras wait for later sprints
```
