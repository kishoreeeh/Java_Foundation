# Day 3 – Agile and Scrum – Complete Assignment Document

---

## Set 1 – FreshCart Grocery Delivery

### Task1_Vision_And_Roles.md
# Set 1 – Task 1: Product Vision & Scrum Roles

## Product Vision Statement
For busy urban and semi-urban households who want fresh groceries delivered reliably without spending hours in traffic or store queues, **FreshCart** is a mobile and web grocery ordering platform that offers live inventory search, 1-hour slot checkout, and real-time delivery tracking—unlike traditional supermarket websites that lack live stock updates and doorstep ETA visibility.

---

## Scrum Roles & Anti-Patterns

| Scrum Role | Responsibilities in FreshCart | Common Anti-Pattern | Why It Hurts & How to Avoid |
| :--- | :--- | :--- | :--- |
| **Product Owner (PO)** | Owns product vision, prioritises backlog by customer value, clarifies acceptance criteria, and accepts completed increments. | **Stakeholder Proxy / Order-Taker:** Saying "yes" to every store manager's wish without prioritising or removing low-value items. | Bloats the backlog and delays core checkout features; avoid by ranking stories strictly via MoSCoW and business value. |
| **Scrum Master (SM)** | Coaches team on Scrum practices, facilitates events, removes blockers (e.g., payment gateway sandbox access), and protects sprint focus. | **Status Micromanager / Secretary:** Treating Daily Scrum as a status report to the SM and assigning tasks to developers like a traditional manager. | Kills team self-management; avoid by letting developers coordinate their own work while SM focuses on removing impediments. |
| **Developers** | Cross-functional builders (frontend, backend, QA, DevOps) who plan sprint tasks, build vertical increments, test, and maintain code quality. | **Siloed Handoffs ("Throw Over the Wall"):** Backend finishes APIs and waits days for separate QA/frontend handoff instead of collaborating daily. | Leaves half-done stories at sprint end; avoid by pairing and testing vertically within the same sprint. |

```text
we need a clear goal and ownership before building the grocery app so we wrote the product vision
each of the three scrum roles owns a distinct part of value delivery process coaching and building
spotting one anti pattern per role early helps the team avoid micromanagement bloated backlogs and silos
```

### Task2_Epics_And_Stories.md
# Set 1 – Task 2: Epics & 12 User Stories

## Epics
1. **Epic 1 (E1): Browse and Search** — Discovering products by category, keyword, and stock availability.
2. **Epic 2 (E2): Cart and Checkout** — Managing basket quantities, promo codes, delivery slots, and payments.
3. **Epic 3 (E3): Delivery Tracking** — Real-time order status updates and rider tracking after checkout.

---

## 12 User Stories (`As a / I want / so that`)

| ID | Epic | User Story |
| :--- | :--- | :--- |
| **US-101** | E1: Browse and Search | As a **shopper**, I want to **browse groceries by category such as Dairy, Produce, and Bakery**, so that **I can quickly find everyday items without scrolling through everything**. |
| **US-102** | E1: Browse and Search | As a **shopper**, I want to **search products by keyword with auto-suggestions**, so that **I can locate a specific item in seconds**. |
| **US-103** | E1: Browse and Search | As a **shopper**, I want to **filter search results by dietary tags (Vegan, Gluten-Free) and price range**, so that **I only see groceries that fit my diet and budget**. |
| **US-104** | E1: Browse and Search | As a **shopper**, I want to **see an "Out of Stock" badge on unavailable items at my nearest store**, so that **I do not waste time trying to buy items that cannot be delivered**. |
| **US-105** | E2: Cart and Checkout | As a **shopper**, I want to **add items and adjust quantities directly in my cart**, so that **I can prepare my weekly basket effortlessly**. |
| **US-106** | E2: Cart and Checkout | As a **shopper**, I want to **apply a promo code at checkout and see the updated total immediately**, so that **I know my exact savings before paying**. |
| **US-107** | E2: Cart and Checkout | As a **shopper**, I want to **choose an available 1-hour home-delivery slot**, so that **groceries arrive when someone is home to receive them**. |
| **US-108** | E2: Cart and Checkout | As a **shopper**, I want to **save multiple delivery addresses (Home, Office)**, so that **I do not have to re-type my address on every order**. |
| **US-109** | E2: Cart and Checkout | As a **shopper**, I want to **pay securely via UPI, card, or cash on delivery**, so that **I can complete my order using my preferred payment method**. |
| **US-110** | E3: Delivery Tracking | As a **shopper**, I want to **receive order confirmation and stage updates (Packed, Out for Delivery, Delivered)**, so that **I always know where my groceries are**. |
| **US-111** | E3: Delivery Tracking | As a **shopper**, I want to **view the delivery rider's live ETA and contact button once out for delivery**, so that **I can coordinate gate entry smoothly**. |
| **US-112** | E3: Delivery Tracking | As a **store picker**, I want to **mark an order as Packed with substitution notes if needed**, so that **the customer and rider receive accurate status updates immediately**. |

```text
we grouped the grocery features into three clear epics covering search checkout and tracking
each epic was broken down into twelve small user stories using the standard as a i want so that format
this keeps every requirement focused on real shopper and store picker value instead of technical tasks
```

### Task3_INVEST_Review.md
# Set 1 – Task 3: INVEST Checklist & Story Rewrites

## INVEST Criteria Legend
- **I**ndependent · **N**egotiable · **V**aluable · **E**stimable · **S**mall · **T**estable

---

## INVEST Evaluation Table (All 12 Stories)

| Story | I | N | V | E | S | T | Status | Notes |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- | :--- |
| **US-101** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Clean vertical slice for category browsing. |
| **US-102** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Clear search scope with measurable suggestions. |
| **US-103** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Independent filter enhancement over search. |
| **US-104** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Testable stock flag per store branch. |
| **US-105** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Core cart add/update behaviour. |
| **US-106** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Single promo validation & total recalculation. |
| **US-107** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Slot selection bounded to 1-hour windows. |
| **US-108** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Small standalone address book slice. |
| **US-109** | Pass | Pass | Pass | **Fail** | **Fail** | Pass | **Needs Rewrite** | Original draft bundled 3 payment methods + refunds + wallet into one huge story. |
| **US-110** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Event-driven status milestones. |
| **US-111** | Pass | Pass | Pass | Pass | Pass | **Fail** | **Needs Rewrite** | Original draft said "track delivery fast and smoothly" — vague and untestable. |
| **US-112** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Clear store picker action with substitution note. |

---

## Two Rewritten Stories That Failed INVEST

### Rewrite 1: US-109 (Failed **Small** & **Estimable**)
- **Original Draft (Failed):**  
  *As a shopper, I want to pay with UPI, credit/debit cards, digital wallets, cash on delivery, and get instant automated refunds so that payment always works.*
- **Why it failed:** Too large (**S**) and hard to estimate (**E**) because integrating multiple payment gateways and refund flows together exceeds a single sprint slice.
- **Rewritten Stories (Vertical Split):**
  - **US-109a:** *As a shopper, I want to pay using Cash on Delivery at checkout, so that I can place orders without entering online payment details.*
  - **US-109b:** *As a shopper, I want to pay online via UPI/Card using the payment gateway, so that my order is settled digitally before dispatch.*

### Rewrite 2: US-111 (Failed **Testable**)
- **Original Draft (Failed):**  
  *As a shopper, I want to track my delivery quickly and smoothly on a nice screen so that I feel confident about my order.*
- **Why it failed:** Words like "quickly", "smoothly", and "nice screen" are subjective—QA cannot write a pass/fail test (**T**).
- **Rewritten Story:**
  - **US-111:** *As a shopper, I want to view the rider's live ETA (updated every 30 seconds) and a masked call button once my order is "Out for Delivery", so that I can coordinate gate entry without sharing my personal phone number.*

```text
we checked all twelve stories against invest to verify they are small independent and testable
two weak drafts failed because one combined too many payment methods and the other used vague wording
rewriting them into focused testable slices makes sprint estimation accurate and qa testing clear
```

### Task4_Acceptance_Criteria.md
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

### Task5_Prioritisation_And_Estimation.md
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

### Task6_DoR_DoD_And_Jira_Board.md
# Set 1 – Task 6: Definition of Ready, Definition of Done & JIRA Board

## Definition of Ready (DoR)
A story can enter Sprint Planning only when:
1. Written in clear `As a / I want / so that` format and linked to an Epic.
2. Passes all **INVEST** criteria (small enough to complete in one sprint).
3. Has clear **Given / When / Then** acceptance criteria (including edge/negative cases).
4. UI wireframes or copy (if user-facing) are attached or linked.
5. External dependencies (e.g., payment sandbox keys, branch inventory API) are identified and unblocked.
6. Estimated in Fibonacci Story Points by the team via Planning Poker.

## Definition of Done (DoD)
A story is marked **Done** only when:
1. Code is implemented, peer-reviewed, and merged into `main` with no compiler/lint errors.
2. Unit tests and integration tests pass in CI (including negative test cases).
3. All Given / When / Then acceptance criteria are verified by QA on the staging environment.
4. No Severity 1 or Severity 2 bugs remain open for the story.
5. API/feature documentation and release notes are updated if applicable.
6. Product Owner has reviewed and accepted the working increment.

---

## JIRA Board View (`FRESH` Project)
*(See [`jira-export.csv`](./jira-export.csv) for the importable JIRA CSV export.)*

| To Do (Sprint 1 Ready) | In Progress | In Review | Done |
| :--- | :--- | :--- | :--- |
| **US-107** Select 1h delivery slot *(5 pts · Must)* | **US-102** Keyword search + suggestions *(3 pts · Must)* | **US-101** Browse by category *(3 pts · Must)* | **US-104** Out of stock badge *(1 pt · Must)* |
| **US-109a** Cash on Delivery checkout *(3 pts · Must)* | **US-105** Cart add & quantity update *(2 pts · Must)* | | |
| **US-109b** UPI/Card payment *(8 pts · Must · Backlog)* | | | |
| **US-110** Order stage notifications *(3 pts · Must · Backlog)* | | | |
| **US-112** Picker packed + notes *(3 pts · Must · Backlog)* | | | |
| **US-108** Saved addresses *(1 pt · Should · Backlog)* | | | |
| **US-106** Promo code at checkout *(3 pts · Should · Backlog)* | | | |
| **US-111** Live rider ETA + masked call *(5 pts · Should · Backlog)* | | | |
| **US-103** Dietary & price filters *(3 pts · Could · Backlog)* | | | |

```text
we recorded clear definition of ready and definition of done checklists to guard quality at start and finish
stories only enter a sprint when they are estimated testable and unblocked and finish only after po acceptance
the jira board and csv export organize all epics priorities and points across workflow columns
```

### jira-export.csv
```csv
Issue Type,Issue Key,Summary,Epic Name,Epic Link,Status,Priority,Story Points,Labels,Description
Epic,FRESH-1,Browse and Search,Browse and Search,,In Progress,Highest,,epic,"Discover groceries by category, keyword, filters, and live branch stock."
Epic,FRESH-2,Cart and Checkout,Cart and Checkout,,To Do,Highest,,epic,"Manage cart items, promo codes, saved addresses, 1-hour slots, and payments."
Epic,FRESH-3,Delivery Tracking,Delivery Tracking,,To Do,High,,epic,"Real-time order stages, picker updates, and rider ETA tracking."
Story,FRESH-101,Browse groceries by category,,Browse and Search,In Review,Highest,3,MoSCoW-Must,"As a shopper, I want to browse groceries by category, so that I can quickly find everyday items."
Story,FRESH-102,Search products by keyword with auto-suggestions,,Browse and Search,In Progress,Highest,3,MoSCoW-Must,"As a shopper, I want to search products by keyword with auto-suggestions, so that I can locate an item in seconds."
Story,FRESH-103,Filter search results by dietary tags and price range,,Browse and Search,To Do,Low,3,MoSCoW-Could,"As a shopper, I want to filter by dietary tags and price range, so that I only see groceries that fit my diet and budget."
Story,FRESH-104,Show Out of Stock badge per store branch,,Browse and Search,Done,Highest,1,MoSCoW-Must,"As a shopper, I want to see an Out of Stock badge on unavailable items, so that I do not waste time."
Story,FRESH-105,Add items and adjust cart quantities,,Cart and Checkout,In Progress,Highest,2,MoSCoW-Must;Reference,"As a shopper, I want to add items and adjust quantities in my cart, so that I can prepare my basket effortlessly."
Story,FRESH-106,Apply promo code at checkout,,Cart and Checkout,To Do,Medium,3,MoSCoW-Should,"As a shopper, I want to apply a promo code and see the updated total immediately, so that I know my exact savings."
Story,FRESH-107,Choose 1-hour home-delivery slot,,Cart and Checkout,To Do,Highest,5,MoSCoW-Must,"As a shopper, I want to choose an available 1-hour home-delivery slot, so that groceries arrive when someone is home."
Story,FRESH-108,Save multiple delivery addresses,,Cart and Checkout,To Do,Medium,1,MoSCoW-Should,"As a shopper, I want to save multiple delivery addresses, so that I do not re-type my address every time."
Story,FRESH-109,Pay via Cash on Delivery,,Cart and Checkout,To Do,Highest,3,MoSCoW-Must,"As a shopper, I want to pay using Cash on Delivery at checkout, so that I can place orders without online payment."
Story,FRESH-110,Pay online via UPI or Card gateway,,Cart and Checkout,To Do,Highest,8,MoSCoW-Must,"As a shopper, I want to pay online via UPI or Card, so that my order is settled digitally before dispatch."
Story,FRESH-111,Receive order stage updates (Packed / Out / Delivered),,Delivery Tracking,To Do,Highest,3,MoSCoW-Must,"As a shopper, I want to receive order confirmation and stage updates, so that I always know where my groceries are."
Story,FRESH-112,View rider live ETA and masked call button,,Delivery Tracking,To Do,Medium,5,MoSCoW-Should,"As a shopper, I want to view the rider live ETA every 30s and masked call button, so that I coordinate gate entry safely."
Story,FRESH-113,Mark order Packed with substitution notes,,Delivery Tracking,To Do,Highest,3,MoSCoW-Must,"As a store picker, I want to mark an order as Packed with substitution notes, so that customer and rider get accurate updates."
```

---

## Set 2 – ClaimCare Insurance Claims Portal

### Task1_Vision_And_Comparison.md
# Set 2 – Task 1: Product Vision & Waterfall vs Agile Comparison

## Product Vision Statement
For policyholders who experience stressful loss events and need a fast, transparent way to submit and follow insurance claims, **ClaimCare Portal** is a self-service web portal that enables guided online claim registration, instant document validation, live stage tracking, and proactive settlement alerts—unlike call-centre-only processes that leave customers waiting days without status visibility.

---

## Waterfall vs Agile Comparison (Why Agile Fits This Programme)

| Dimension | Waterfall Approach | Agile (Scrum) Approach |
| :--- | :--- | :--- |
| **Requirement Freeze** | Locks all claim workflows, document rules, and notification templates upfront before coding starts. | Welcomes evolving insurer compliance rules and customer feedback every 2-week Sprint. |
| **Value Delivery** | Policyholders wait 6–9 months until the entire portal goes live before any claim can be lodged online. | Releases Claim Registration in Sprint 1–2, Document Upload next, then live Tracking—delivering early value. |
| **Risk & Integration** | Legacy policy validation and malware/OCR scanning risks are discovered late during system integration. | Integrates risky external APIs (policy lookup, virus scan) in early sprints and tests vertically. |
| **Stakeholder Visibility** | Claims managers see only static status reports until late UAT testing. | Claims ops and compliance review working software every Sprint Review and refine priorities immediately. |

### Why Agile Suits the Insurance Claims Portal
Insurance claim rules, document formats, and fraud checks change frequently based on regulatory updates and customer support insights. Using Scrum allows the insurer to launch a usable Claim Registration + Status portal early for high-volume simple claims, gather real policyholder feedback, de-risk legacy core-insurance integrations incrementally, and adjust priorities without expensive change-request delays.

```text
we defined the self service portal vision and compared waterfall with agile on speed and risk
agile fits insurance claims because compliance rules and legacy api needs evolve continuously
delivering working features every sprint lets claim teams test early and adjust priorities fast
```

### Task2_Epics_And_Stories.md
# Set 2 – Task 2: Four Epics & 13 User Stories

## Epics
1. **E1: Claim Registration** — Validating policy details and creating a new claim online.
2. **E2: Document Upload** — Uploading, checking, and managing claim evidence files.
3. **E3: Claim Tracking** — Viewing live claim stage progress and assessor queries.
4. **E4: Settlement Notifications** — Sending proactive SMS/email updates on approvals and payouts.

---

## 13 User Stories

| ID | Epic | User Story |
| :--- | :--- | :--- |
| **US-201** | E1: Claim Registration | As a **policyholder**, I want to **verify my active policy number and date of birth**, so that **the portal confirms my coverage before I start a claim**. |
| **US-202** | E1: Claim Registration | As a **policyholder**, I want to **submit incident date, category, and description on a claim form**, so that **my claim is registered and receives a unique Claim ID immediately**. |
| **US-203** | E1: Claim Registration | As a **policyholder**, I want to **save an incomplete claim as a draft and resume it later**, so that **I do not lose my progress if I need to look up details**. |
| **US-204** | E2: Document Upload | As a **policyholder**, I want to **upload PDF or JPEG supporting documents (bills, photos) up to 10 MB**, so that **assessors have the evidence needed to review my claim**. |
| **US-205** | E2: Document Upload | As a **policyholder**, I want to **preview uploaded files and delete/replace a wrong upload before final submission**, so that **incorrect paperwork does not delay my claim**. |
| **US-206** | E2: Document Upload | As a **claims assessor**, I want **uploaded files to be virus-scanned automatically before opening**, so that **internal staff systems stay protected from malicious attachments**. |
| **US-207** | E3: Claim Tracking | As a **policyholder**, I want to **view a step-by-step progress timeline (Registered, Assessment, Surveyor, Approved, Settled)**, so that **I know the current status without calling support**. |
| **US-208** | E3: Claim Tracking | As a **policyholder**, I want to **filter and view all my open and past claims in one dashboard**, so that **I can track multiple policies or incidents easily**. |
| **US-209** | E3: Claim Tracking | As a **policyholder**, I want to **see clear action requests when an assessor asks for missing documents**, so that **I can respond quickly and keep my claim moving**. |
| **US-210** | E3: Claim Tracking | As a **claims assessor**, I want to **update a claim stage with an internal note and customer-facing reason**, so that **both audit logs and customer tracking stay accurate**. |
| **US-211** | E4: Settlement Notifications | As a **policyholder**, I want to **receive an email/SMS confirmation immediately after registering a claim**, so that **I have my Claim ID saved for future reference**. |
| **US-212** | E4: Settlement Notifications | As a **policyholder**, I want to **receive an alert whenever my claim stage changes or extra info is requested**, so that **I never miss an urgent follow-up**. |
| **US-213** | E4: Settlement Notifications | As a **policyholder**, I want to **receive a settlement breakdown notification with approved amount and payout ETA**, so that **I know exactly how much will be credited and when**. |

```text
we split the insurance portal into four logical epics matching the real claim lifecycle
thirteen user stories cover policy check form submission safe file upload tracking and payout alerts
each story delivers a clear outcome for either the policyholder or the claims assessor
```

### Task3_INVEST_And_Vertical_Split.md
# Set 2 – Task 3: INVEST Review & Vertical Story Splitting

## INVEST Review Summary

| Story | I | N | V | E | S | T | Result | Action Taken |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- | :--- |
| **US-201** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Single policy-lookup slice. |
| **US-202** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Core registration submission. |
| **US-203** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Draft persistence slice. |
| **US-204..206** *(Orig)* | Pass | Pass | Pass | **Fail** | **Fail** | Pass | **Split Vertically** | Originally 1 giant story: "Build complete document upload, preview, replace, OCR & malware scan". |
| **US-207..209** *(Orig)* | Pass | Pass | Pass | Pass | **Fail** | Pass | **Split Vertically** | Originally 1 story: "Full customer claim tracking dashboard + timeline + missing doc workflow". |
| **US-210** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Assessor stage update slice. |
| **US-211..213** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Separated by trigger event (register, stage change, settlement). |

---

## Vertical Split vs Horizontal (Technical Layer) Split

### Example 1: Oversized Document Management Story
- **Original Too-Large Story:** *"As a policyholder, I want to upload, preview, replace, virus-scan, and auto-extract claim documents so assessors can review everything."*
- **Wrong (Horizontal / Technical Layer) Split — Avoided:**
  - *Task A:* Create database `documents` table. *(Delivers zero user value alone)*
  - *Task B:* Build backend S3 upload API. *(Cannot be demoed to stakeholders)*
  - *Task C:* Build frontend upload UI. *(Depends on both A & B before testing)*
- **Correct (Vertical End-to-End) Split — Adopted:**
  1. **US-204:** End-to-end single-file upload (UI + API + storage) for PDF/JPEG up to 10 MB -> *Testable & demoable!*
  2. **US-205:** End-to-end preview & replace uploaded file before submit -> *Adds user safety!*
  3. **US-206:** End-to-end automated malware scan status before assessor view -> *Adds security!*

### Example 2: Oversized Claim Tracking Story
- **Original Too-Large Story:** *"As a policyholder, I want a full tracking dashboard with history filters, live timeline, and missing document replies."*
- **Correct (Vertical End-to-End) Split — Adopted:**
  1. **US-207:** Single-claim 5-stage progress timeline (UI + stage API + DB read).
  2. **US-208:** Multi-claim list dashboard with status filter.
  3. **US-209:** Missing-document action banner + direct re-upload link.

```text
we reviewed every story with invest and caught two oversized stories around document handling and tracking
instead of slicing by database api and ui layers we split them vertically into thin end to end user slices
each vertical slice works across all layers so the team can demo and ship real value every sprint
```

### Task4_Acceptance_Criteria.md
# Set 2 – Task 4: Acceptance Criteria for Claim Registration Stories

Below are **Given / When / Then** acceptance criteria for all **Claim Registration (E1)** stories, including **validation failure scenarios**.

---

### US-201 — Verify Active Policy Number & Date of Birth
- **Scenario A (Valid Active Policy):**
  - **Given** policyholder `"POL-90812"` is active with date of birth `"1992-07-15"`,
  - **When** the customer enters `"POL-90812"` and `"1992-07-15"` and clicks `"Verify"`,
  - **Then** the portal unlocks the Claim Registration form and pre-fills the policy type and coverage status.
- **Scenario B (Validation Failure — Inactive or Mismatched Policy):**
  - **Given** the customer enters an expired policy `"POL-00011"` or a mismatched date of birth,
  - **When** the customer clicks `"Verify"`,
  - **Then** the form stays locked and displays `"Policy details could not be verified. Please check your policy number and date of birth."`

### US-202 — Submit Claim Form & Generate Claim ID (Includes Validation Failure)
- **Scenario A (Valid Submission):**
  - **Given** the customer has verified an active policy and filled incident date `"2026-12-10"` (within policy period), category `"Motor Collision"`, and a 50-character description,
  - **When** the customer clicks `"Submit Claim"`,
  - **Then** the system saves the claim with status `"Registered"`, generates a unique ID (e.g., `"CLM-2026-0412"`), and displays the confirmation screen.
- **Scenario B (Validation Failure — Future Incident Date / Missing Required Fields):**
  - **Given** the customer leaves the incident description blank or enters an incident date in the future (after today's date),
  - **When** the customer clicks `"Submit Claim"`,
  - **Then** submission is blocked, no Claim ID is created, and inline field errors appear (`"Incident date cannot be in the future"` and `"Description is required"`).

### US-203 — Save & Resume Draft Claim
- **Given** a verified policyholder has entered partial claim details and clicks `"Save as Draft"`,
- **When** the customer logs back in within 30 days and opens `"My Drafts"`,
- **Then** the saved fields are restored in the form and the claim remains editable until final submission.

```text
we wrote given when then acceptance criteria for all three claim registration stories
we included explicit validation failure cases for mismatched policies missing fields and future dates
this guarantees bad claim data is stopped at the portal form before entering assessor queues
```

### Task5_Planning_Poker_And_Backlog.md
# Set 2 – Task 5: Planning Poker Estimation, Outlier Discussion & Backlog Size

## Planning Poker Outlier Discussion Record
During estimation of **US-206 (Automated Virus Scan for Uploaded Documents)**:
- **Round 1 Votes:** Dev A = `3`, Dev B = `5`, Dev C = `5`, QA = `8`, Security/Backend Dev D = `13`.
- **Why the Outlier Happened:**
  - *Dev A (`3`)* assumed a simple file-extension check (`pdf`/`jpg` only).
  - *Dev D (`13`)* flagged that real malware scanning requires asynchronous queue integration with an external ClamAV/cloud scanner, quarantine storage, and handling scan-timeout retries.
- **Resolution & Round 2 Vote:**
  - The Product Owner clarified that asynchronous antivirus scanning + quarantine bucket is mandatory, while OCR text extraction is out of scope for now.
  - With OCR removed and the async scanner scope clarified, **Dev D lowered from `13` to `8`** and **Dev A raised from `3` to `8`**. Team consensus = **`8 Story Points`**.

---

## Estimated Backlog Table (Planning Poker: 1, 2, 3, 5, 8, 13)

| Story ID | Epic | Story Title | Priority | Story Points |
| :--- | :--- | :--- | :--- | :---: |
| **US-201** | E1: Claim Registration | Verify active policy & date of birth | High | 3 |
| **US-202** | E1: Claim Registration | Submit claim form & generate Claim ID | High | 3 *(Ref)* |
| **US-203** | E1: Claim Registration | Save incomplete claim as draft | Medium | 2 |
| **US-204** | E2: Document Upload | Upload PDF/JPEG documents up to 10 MB | High | 5 |
| **US-205** | E2: Document Upload | Preview & delete/replace uploaded files | Medium | 2 |
| **US-206** | E2: Document Upload | Automated malware scan before assessor view | High | 8 *(Outlier resolved)* |
| **US-207** | E3: Claim Tracking | View 5-stage claim progress timeline | High | 3 |
| **US-208** | E3: Claim Tracking | Filter & view open and past claims dashboard | Medium | 3 |
| **US-209** | E3: Claim Tracking | View & reply to assessor missing-document requests | High | 5 |
| **US-210** | E3: Claim Tracking | Assessor updates claim stage with reason/audit log | High | 3 |
| **US-211** | E4: Settlement Notifications | Email/SMS alert on claim registration | High | 2 |
| **US-212** | E4: Settlement Notifications | Alert on stage change or missing-doc request | Medium | 3 |
| **US-213** | E4: Settlement Notifications | Settlement breakdown & payout ETA alert | Medium | 5 |

- **Total Backlog Size:** **`47 Story Points`** across 13 stories.
- **Suggested Capacity Plan (at ~16 pts/sprint):** `3 Sprints` (~6 weeks).

```text
we estimated all thirteen stories with fibonacci planning poker values from one to thirteen
we recorded the outlier debate on virus scanning where clarifying async scanner scope aligned votes on eight
adding up every story gives a total backlog size of forty seven story points
```

### Task6_Jira_Board_And_Roles_Note.md
# Set 2 – Task 6: JIRA Board, DoD & One-Page Scrum Framework Note

## JIRA Project Board (`CLAIM` Project)
*(See [`jira-export.csv`](./jira-export.csv) for the full JIRA import/export CSV.)*

| To Do | In Progress | In Review | Done |
| :--- | :--- | :--- | :--- |
| **US-204** Upload PDF/JPEG *(5 pts)* | **US-202** Submit claim form *(3 pts)* | **US-201** Verify policy & DOB *(3 pts)* | **US-211** Registration confirmation alert *(2 pts)* |
| **US-206** Malware scan *(8 pts)* | **US-207** 5-stage progress timeline *(3 pts)* | | |
| **US-203** Save/resume draft *(2 pts)* | | | |
| **US-205** Preview/replace upload *(2 pts)* | | | |
| **US-208** Claims dashboard filter *(3 pts)* | | | |
| **US-209** Missing-doc action banner *(5 pts)* | | | |
| **US-210** Assessor stage update *(3 pts)* | | | |
| **US-212** Stage-change alerts *(3 pts)* | | | |
| **US-213** Settlement payout alert *(5 pts)* | | | |

---

## Attached Definition of Done (DoD)
1. Code passes static analysis, security checks (OWASP input validation), and peer code review.
2. Unit and API integration tests pass in CI with >= 80% coverage on new claim logic.
3. All Given / When / Then scenarios—including validation failures—pass QA in staging.
4. Audit log records every claim state change and document access with user ID and timestamp.
5. Zero open P1/P2 defects; Product Owner accepts the story in Sprint Review.

---

## One-Page Note: Scrum Roles, Events, and Artifacts Used

### 1. Scrum Roles
- **Product Owner (Claims Business Lead):** Owns the ClaimCare vision, orders the 47-point backlog so registration and safe uploads ship first, and clarifies compliance rules.
- **Scrum Master:** Facilitates Planning Poker and Scrum events, coaches the team on vertical splitting, and clears external blockers such as core-policy API credentials and scanner setup.
- **Developers (Full-Stack, QA, Security):** Self-organise sprint work to deliver tested, deployable vertical claim slices each sprint.

### 2. Scrum Events (2-Week Sprint Cadence)
- **Sprint Planning:** Team pulls top priority Ready stories matching velocity (~16 pts) and commits to a Sprint Goal (e.g., *"Policyholders can verify policy and register a claim online"*).
- **Daily Scrum (15 min):** Developers inspect progress toward the Sprint Goal, surface API/environment blockers early, and replan daily tasks.
- **Sprint Review:** Team demos live working increments (e.g., policy verification + registration failure handling) to Claims Operations and collects feedback.
- **Sprint Retrospective:** Team inspects collaboration, testing bottlenecks, and estimation accuracy (e.g., outlier lessons) and picks one concrete improvement for the next sprint.

### 3. Scrum Artifacts & Commitments
- **Product Backlog *(Commitment: Product Goal)*:** Ordered list of the 4 epics and 13 stories driving toward full self-service claims processing.
- **Sprint Backlog *(Commitment: Sprint Goal)*:** Selected sprint stories plus the actionable tasks developers create to deliver them.
- **Increment *(Commitment: Definition of Done)*:** Working, secure, QA-verified portal software added every sprint that meets the attached DoD.

```text
we mapped the four epics and thirteen stories onto a four column jira board with an attached definition of done
we also wrote a one page guide explaining how scrum roles events and artifacts fit the claims project
this connects daily developer work directly to sprint goals stakeholder demos and compliance quality
```

### jira-export.csv
```csv
Issue Type,Issue Key,Summary,Epic Name,Epic Link,Status,Priority,Story Points,Labels,Description
Epic,CLAIM-1,Claim Registration,Claim Registration,,In Progress,Highest,,epic,"Verify active policy and register new insurance claims online."
Epic,CLAIM-2,Document Upload,Document Upload,,To Do,Highest,,epic,"Upload, preview, replace, and malware-scan claim evidence files."
Epic,CLAIM-3,Claim Tracking,Claim Tracking,,In Progress,High,,epic,"Live customer progress timeline, multi-claim dashboard, and assessor updates."
Epic,CLAIM-4,Settlement Notifications,Settlement Notifications,,In Progress,Medium,,epic,"Automated email and SMS alerts for registration, stage updates, and payouts."
Story,CLAIM-201,Verify active policy number and date of birth,,Claim Registration,In Review,Highest,3,Sprint-1,"As a policyholder, I want to verify my active policy and DOB, so that coverage is confirmed before filing."
Story,CLAIM-202,Submit claim form and generate Claim ID,,Claim Registration,In Progress,Highest,3,Sprint-1;Reference,"As a policyholder, I want to submit incident details, so that my claim receives a unique Claim ID."
Story,CLAIM-203,Save incomplete claim as draft and resume,,Claim Registration,To Do,Medium,2,Sprint-2,"As a policyholder, I want to save a draft claim, so that I do not lose progress."
Story,CLAIM-204,Upload PDF/JPEG documents up to 10 MB,,Document Upload,To Do,Highest,5,Sprint-1,"As a policyholder, I want to upload PDF or JPEG files up to 10 MB, so that assessors have evidence."
Story,CLAIM-205,Preview and replace uploaded document before submit,,Document Upload,To Do,Medium,2,Sprint-2,"As a policyholder, I want to preview and replace wrong uploads, so that bad files do not delay claims."
Story,CLAIM-206,Automated malware scan on uploaded attachments,,Document Upload,To Do,Highest,8,Sprint-2;Outlier-8,"As a claims assessor, I want files virus-scanned automatically, so that internal systems stay safe."
Story,CLAIM-207,View 5-stage claim progress timeline,,Claim Tracking,In Progress,Highest,3,Sprint-1,"As a policyholder, I want a 5-stage progress timeline, so that I know claim status without calling."
Story,CLAIM-208,Filter open and past claims in dashboard,,Claim Tracking,To Do,Medium,3,Sprint-3,"As a policyholder, I want to filter open and past claims, so that I can track multiple incidents."
Story,CLAIM-209,View and respond to missing document requests,,Claim Tracking,To Do,High,5,Sprint-2,"As a policyholder, I want clear missing-document action items, so that I can reply quickly."
Story,CLAIM-210,Assessor updates claim stage with audit note,,Claim Tracking,To Do,High,3,Sprint-2,"As a claims assessor, I want to update claim stages with notes, so that logs and tracking stay accurate."
Story,CLAIM-211,Send email/SMS alert upon claim registration,,Settlement Notifications,Done,High,2,Sprint-1,"As a policyholder, I want immediate registration confirmation, so that my Claim ID is saved."
Story,CLAIM-212,Send alert on stage change or document request,,Settlement Notifications,To Do,Medium,3,Sprint-3,"As a policyholder, I want alerts when stages change, so that I never miss an update."
Story,CLAIM-213,Send settlement breakdown and payout ETA alert,,Settlement Notifications,To Do,Medium,5,Sprint-3,"As a policyholder, I want settlement amount and payout ETA alerts, so that I know when funds arrive."
```

---

## Set 3 – MedBook Hospital Appointment

### Task1_Vision_And_Stakeholders.md
# Set 3 – Task 1: Vision Statement & Stakeholder-to-Scrum Mapping

## Vision Statement
For patients and outpatients who want to book, reschedule, or cancel doctor visits without waiting on busy hospital phone lines, **MediSlot** is a mobile appointment app that provides live doctor slot availability, one-tap rescheduling/cancellation, and timely visit reminders—helping hospitals reduce no-shows while keeping patients informed.

---

## Stakeholders Mapped to Scrum Categories

| Stakeholder | Interest / Role in Hospital Group | Mapped Category | Why This Mapping Fits |
| :--- | :--- | :--- | :--- |
| **Patients (Outpatients & Caregivers)** | End users booking, rescheduling, cancelling, and receiving reminders. | **Customer** | Primary beneficiaries whose problems MediSlot solves. |
| **Doctors & Specialists** | Rely on accurate daily schedules and fewer no-shows; use schedule views. | **Customer** | Internal end users of the Doctor Schedule Management features. |
| **Front-Desk Clinic Receptionists** | Handle walk-ins, cancellations, and slot adjustments on behalf of patients. | **Customer** | Operational users who benefit from self-service offloading. |
| **Hospital Operations Manager** | Represents business priorities, clinic policies, and ROI across departments. | **Product Owner** | Accountable for product vision, value ordering, and backlog decisions. |
| **Agile Delivery Coach / Project Lead** | Guides Scrum adoption, clears hospital IT/policy blockers, protects sprint flow. | **Scrum Master** | Coaches the team on Scrum practices and removes impediments. |
| **Mobile, Backend, QA & DevOps Engineers** | Design, build, integrate HIS (Hospital Info System), test, and release MediSlot. | **Developer** | Cross-functional builders delivering each working sprint increment. |
| **Hospital IT / Security Admin** | Provides HIS APIs, HIPAA/privacy compliance checks, and SMS gateway setup. | **Developer / Enabler** | Contributes technical integration & compliance support alongside the engineering team *(or Stakeholder/Dependency for PO & SM to coordinate)*. |

```text
we created the vision statement for the hospital appointment app and listed all key stakeholders
each stakeholder was mapped clearly to product owner scrum master developer or customer
this clarifies who owns backlog priorities who coaches the process and who builds or uses the app
```

### Task2_Epics_And_Stories.md
# Set 3 – Task 2: Epics & 12 User Stories

## Epics
1. **E1: Booking** — Searching doctors/specialties and reserving an available appointment slot.
2. **E2: Rescheduling and Cancellation** — Changing or releasing booked slots smoothly.
3. **E3: Reminders** — Automated notifications to reduce missed appointments.
4. **E4: Doctor Schedule Management** — Managing clinic hours, leaves, and slot capacities.

---

## 12 User Stories

| ID | Epic | User Story |
| :--- | :--- | :--- |
| **US-301** | E1: Booking | As a **patient**, I want to **search doctors by specialty, name, or department**, so that **I can quickly find the right doctor for my consultation**. |
| **US-302** | E1: Booking | As a **patient**, I want to **view open 15-minute appointment slots for the next 14 days**, so that **I can pick a time that fits my schedule**. |
| **US-303** | E1: Booking | As a **patient**, I want to **book an available slot and receive a booking reference ID**, so that **my consultation is confirmed without calling reception**. |
| **US-304** | E2: Rescheduling & Cancellation | As a **patient**, I want to **reschedule an existing appointment to another open slot with the same doctor**, so that **I can adjust my visit when plans change without cancelling first**. |
| **US-305** | E2: Rescheduling & Cancellation | As a **patient**, I want to **cancel a booked appointment at least 2 hours before start time**, so that **the slot becomes free for another patient**. |
| **US-306** | E2: Rescheduling & Cancellation | As a **front-desk receptionist**, I want to **cancel or rebook a patient's slot when they call in**, so that **phone bookings and mobile app slots stay synchronized**. |
| **US-307** | E3: Reminders | As a **patient**, I want to **receive an appointment reminder 24 hours and 2 hours before my visit**, so that **I do not forget my consultation**. |
| **US-308** | E3: Reminders | As a **patient**, I want to **tap "Confirm" or "Cancel" directly from my 24-hour reminder notification**, so that **the clinic knows immediately if I am attending**. |
| **US-309** | E3: Reminders | As a **patient**, I want to **choose my preferred reminder channel (Push, SMS, or Email)**, so that **alerts reach me on the channel I check most**. |
| **US-310** | E4: Doctor Schedule Management | As a **doctor**, I want to **set my weekly recurring consultation hours and slot duration**, so that **patients only book during times I am available**. |
| **US-311** | E4: Doctor Schedule Management | As a **doctor**, I want to **block out leave dates or emergency surgery hours**, so that **no new bookings are accepted during my absence**. |
| **US-312** | E4: Doctor Schedule Management | As a **doctor**, I want to **view my daily appointment list with patient name and visit reason**, so that **I can prepare for consultations before each session**. |

```text
we structured the hospital app into four epics covering booking rescheduling reminders and doctor schedules
we wrote twelve user stories representing patients doctors and receptionists
every story captures a complete user goal that can be built and tested in one sprint
```

### Task3_INVEST_Review.md
# Set 3 – Task 3: INVEST Review & Rewrites (Independence & Testability)

## INVEST Evaluation Table (All 12 Stories)

| Story | I | N | V | E | S | T | Status | Notes |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- | :--- |
| **US-301** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Standalone search by specialty/name. |
| **US-302** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Clean read-only slot view. |
| **US-303** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Atomic booking with concurrency guard. |
| **US-304** | **Fail** | Pass | Pass | Pass | Pass | Pass | **Rewritten** | Original draft depended directly on US-305 (Cancel) finishing first. |
| **US-305** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Clear 2-hour cutoff rule. |
| **US-306** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Receptionist desk parity slice. |
| **US-307** | Pass | Pass | Pass | Pass | Pass | **Fail** | **Rewritten** | Original draft said "timely reminders so patients are happy" — not testable. |
| **US-308** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Two testable actions inside reminder. |
| **US-309** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Channel preference setting. |
| **US-310** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Weekly template setup. |
| **US-311** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Leave / blockout action. |
| **US-312** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Daily schedule list view. |

---

## Rewritten Stories Failing **Independent** or **Testable**

### Rewrite 1: US-304 (Failed **Independent**)
- **Original Draft (Failed):**  
  *As a patient, after the Cancel story is built, I want to trigger cancellation and then rebook a new slot so that I can change my appointment.*
- **Why it failed:** Explicitly coupled to `US-305` (**I**), blocking parallel development or independent testing.
- **Rewritten Story:**  
  - **US-304:** *As a patient, I want to move my existing appointment atomically to another open slot with the same doctor, so that my old slot is freed and my new slot is confirmed in a single step.*  
  *(Now independently testable with a seeded existing appointment, even if the separate Cancel UI screen is in another sprint.)*

### Rewrite 2: US-307 (Failed **Testable**)
- **Original Draft (Failed):**  
  *As a patient, I want to get timely reminders before my visit so that I am happy and never miss an appointment.*
- **Why it failed:** "Timely" and "happy" cannot be verified objectively by QA (**T**).
- **Rewritten Story:**  
  - **US-307:** *As a patient, I want to receive automated push/SMS reminders at exactly 24 hours and 2 hours before my scheduled slot start time, so that I do not forget my consultation.*  
  *(QA can now test exact scheduling timestamps and delivery logs.)*

```text
we audited all twelve stories against invest and fixed two stories that failed independence and testability
removing the dependency on the cancel screen lets rescheduling be built and tested on its own
replacing vague words like timely with exact twenty four hour and two hour triggers makes testing objective
```

### Task4_Acceptance_Criteria.md
# Set 3 – Task 4: Acceptance Criteria (Booking & Cancellation + Slot Already Taken)

Below are **Given / When / Then** acceptance criteria for the **Booking** and **Cancellation** stories, including the **`slot already taken`** race-condition scenario.

---

### US-303 — Book an Available Slot (Includes "Slot Already Taken" Case)
- **Scenario A (Successful Booking):**
  - **Given** Dr. Mehta has an open slot on `"2026-12-23 at 10:30 AM"` and the patient is logged in,
  - **When** the patient selects `"10:30 AM"` and taps `"Confirm Booking"`,
  - **Then** the slot status changes to `"Booked"`, a booking ID (e.g., `"APT-8841"`) is shown, and the slot disappears from available slots.
- **Scenario B ("Slot Already Taken" Concurrency Case):**
  - **Given** two patients both opened `"Dr. Mehta — 10:30 AM"` while it was open, and Patient A completed booking 1 second earlier,
  - **When** Patient B taps `"Confirm Booking"` for `"10:30 AM"`,
  - **Then** the system rejects Patient B's booking with HTTP 409 / atomic lock check, creates no duplicate appointment, refreshes the slot list, and shows `"Sorry, this slot was just taken. Please select another available time."`

### US-304 — Reschedule Appointment
- **Given** the patient has a confirmed appointment `"APT-8841"` at `"10:30 AM"` and `"04:00 PM"` is open on the same day,
- **When** the patient selects `"04:00 PM"` and taps `"Confirm Reschedule"`,
- **Then** `"APT-8841"` updates to `"04:00 PM"` and the `"10:30 AM"` slot immediately becomes `"Available"` again.

### US-305 — Cancel Appointment (Valid vs Late Cutoff)
- **Scenario A (Cancelled >= 2 Hours Before Visit):**
  - **Given** the patient has a confirmed appointment at `"04:00 PM"` and current time is `"01:00 PM"` (3 hours ahead),
  - **When** the patient taps `"Cancel Appointment"` and confirms,
  - **Then** the appointment status changes to `"Cancelled"`, the `"04:00 PM"` slot is released back to `"Available"`, and a cancellation confirmation is shown.
- **Scenario B (Negative — Within 2-Hour Cutoff):**
  - **Given** the appointment starts at `"04:00 PM"` and current time is `"03:15 PM"` (45 minutes ahead),
  - **When** the patient opens the appointment details,
  - **Then** self-service cancellation is disabled with the message `"Online cancellation closes 2 hours before the visit. Please call clinic reception."`

```text
we wrote given when then criteria for booking rescheduling and cancellation stories
we explicitly covered the slot already taken case so two patients never double book the same time
clear timing rules for the two hour cancel cutoff make both backend checks and ui messages consistent
```

### Task5_Prioritisation_And_Estimation.md
# Set 3 – Task 5: Business Value vs Effort, Planning Poker & Story Points vs Hours

## Business Value vs Effort Matrix (Prioritisation)
- **High Value / Low Effort (Quick Wins — Do First):** `US-301`, `US-302`, `US-305`, `US-312`
- **High Value / Medium-High Effort (Core MVP — Do Next):** `US-303`, `US-304`, `US-307`, `US-310`, `US-311`
- **Medium Value / Medium Effort (Operational Parity — Sprint 2/3):** `US-306`, `US-308`, `US-309`

---

## Planning Poker Round & Prioritised Backlog

**Reference Story:** `US-302 (View open 15-min slots = 2 Points)`.

| Rank | Story ID | Epic | Summary | Business Value | Effort (Story Points) | Priority Tier |
| :---: | :--- | :--- | :--- | :---: | :---: | :--- |
| 1 | **US-301** | Booking | Search doctors by specialty/name | High | 2 | Quick Win (Sprint 1) |
| 2 | **US-302** | Booking | View open 15-min slots for 14 days | High | 2 *(Ref)* | Quick Win (Sprint 1) |
| 3 | **US-303** | Booking | Confirm booking + slot-taken concurrency guard | High | 5 | Core MVP (Sprint 1) |
| 4 | **US-310** | Doctor Schedule | Set recurring weekly hours & slot size | High | 5 | Core MVP (Sprint 1) |
| 5 | **US-312** | Doctor Schedule | Doctor daily appointment list view | High | 2 | Quick Win (Sprint 1) |
| 6 | **US-305** | Reschedule/Cancel | Patient self-service cancel (>= 2h) | High | 2 | Quick Win (Sprint 2) |
| 7 | **US-304** | Reschedule/Cancel | Atomic reschedule to another open slot | High | 3 | Core MVP (Sprint 2) |
| 8 | **US-307** | Reminders | Automated 24h & 2h visit reminders | High | 5 | Core MVP (Sprint 2) |
| 9 | **US-311** | Doctor Schedule | Block leave dates / emergency surgery | High | 3 | Core MVP (Sprint 2) |
| 10 | **US-306** | Reschedule/Cancel | Receptionist cancel/rebook sync | Medium | 3 | Sprint 3 |
| 11 | **US-308** | Reminders | Confirm/Cancel action inside reminder | Medium | 3 | Sprint 3 |
| 12 | **US-309** | Reminders | Choose reminder channel (Push/SMS/Email) | Medium | 2 | Sprint 3 |

**Total Backlog Size:** `37 Story Points`

---

## How a Story Point Differs from an Hour
1. **Relative Size vs Clock Time:** Story points measure **relative complexity, effort, and uncertainty/risk** compared to a reference story (`US-302 = 2`), whereas hours measure raw elapsed wall-clock time.
2. **Person-Independent vs Developer-Specific:** A 5-point story (like `US-303` with concurrency locking) stays `5 points` whether a senior finishes it in 6 hours or a junior takes 14 hours—velocity naturally accounts for team speed.
3. **Avoids False Precision:** Trying to guess exact hours upfront for unknown HIS integrations fails; Fibonacci spacing (`1, 2, 3, 5, 8, 13`) reflects growing uncertainty cleanly without wasting time debating "5 hours vs 6 hours".

```text
we prioritized the twelve stories by business value versus effort so quick wins and core booking ship first
planning poker estimated the whole backlog at thirty seven story points against a two point reference story
unlike hours story points capture complexity risk and uncertainty without depending on who codes the task
```

### Task6_DoR_DoD_And_Jira_Board.md
# Set 3 – Task 6: DoR / DoD Checklists (6+ Items Each) & JIRA Board

## Definition of Ready (DoR) — 7 Checklist Items
1. Story follows `As a / I want / so that` format and maps to one of the 4 Epics.
2. Story passes all **INVEST** criteria (independent of unstarted UI screens and small enough for one sprint).
3. **Given / When / Then** acceptance criteria exist, covering both happy path and failure cases (e.g., slot already taken, 2-hour cutoff).
4. Mobile UI mockups and error message texts are reviewed by PO and attached.
5. External dependencies (HIS doctor-schedule API, SMS provider credentials) are available or mocked cleanly.
6. Team has estimated the story in Fibonacci Story Points via Planning Poker.
7. Non-functional limits (response time < 500 ms, patient data privacy rules) are noted on the ticket.

## Definition of Done (DoD) — 7 Checklist Items
1. Code is clean, peer-reviewed via pull request, and merged into `main`.
2. Automated unit tests and API concurrency/integration tests pass in CI.
3. All Given / When / Then scenarios—including `slot already taken`—are verified by QA on staging.
4. No P1/P2 bugs or security/privacy issues remain open (patient phone/details masked in logs).
5. Push/SMS/Email notification templates tested end-to-end in staging sandbox.
6. Feature runs cleanly on both Android and iOS target test builds.
7. Product Owner has seen the working demo and formally accepted the story.

---

## JIRA Board View (`MEDI` Project)
*(See [`jira-export.csv`](./jira-export.csv) for the importable JIRA CSV export.)*

| To Do | In Progress | In Review | Done |
| :--- | :--- | :--- | :--- |
| **US-310** Recurring doctor hours *(5 pts)* | **US-303** Confirm booking + concurrency lock *(5 pts)* | **US-302** View 15-min open slots *(2 pts)* | **US-301** Search doctors by specialty *(2 pts)* |
| **US-312** Doctor daily list *(2 pts)* | | | |
| **US-305** Self-service cancel >= 2h *(2 pts · Sprint 2)* | | | |
| **US-304** Atomic reschedule *(3 pts · Sprint 2)* | | | |
| **US-307** 24h & 2h reminders *(5 pts · Sprint 2)* | | | |
| **US-311** Leave / emergency block *(3 pts · Sprint 2)* | | | |
| **US-306** Receptionist rebook sync *(3 pts · Sprint 3)* | | | |
| **US-308** Confirm/Cancel in reminder *(3 pts · Sprint 3)* | | | |
| **US-309** Channel preference *(2 pts · Sprint 3)* | | | |

```text
we created seven item checklists for both definition of ready and definition of done to protect quality
every story is mapped across four jira board columns and exported to csv with points and priority
this keeps booking concurrency testing privacy rules and po acceptance consistent across sprints
```

### jira-export.csv
```csv
Issue Type,Issue Key,Summary,Epic Name,Epic Link,Status,Priority,Story Points,Labels,Description
Epic,MEDI-1,Booking,Booking,,In Progress,Highest,,epic,"Doctor search, open 15-minute slot viewing, and atomic booking."
Epic,MEDI-2,Rescheduling and Cancellation,Rescheduling and Cancellation,,To Do,High,,epic,"Atomic rescheduling, patient cancellation, and receptionist desk sync."
Epic,MEDI-3,Reminders,Reminders,,To Do,High,,epic,"Automated 24h/2h alerts, inline actions, and channel preferences."
Epic,MEDI-4,Doctor Schedule Management,Doctor Schedule Management,,To Do,Highest,,epic,"Recurring clinic hours, leave blockouts, and daily visit lists."
Story,MEDI-301,Search doctors by specialty name or department,,Booking,Done,Highest,2,QuickWin;Sprint-1,"As a patient, I want to search doctors by specialty or name, so that I find the right doctor quickly."
Story,MEDI-302,View open 15-minute appointment slots for 14 days,,Booking,In Review,Highest,2,QuickWin;Reference;Sprint-1,"As a patient, I want to view open 15-min slots for 14 days, so that I can pick a convenient time."
Story,MEDI-303,Book available slot with concurrency check,,Booking,In Progress,Highest,5,CoreMVP;Sprint-1,"As a patient, I want to book an available slot and get a reference ID, so that my visit is confirmed."
Story,MEDI-304,Reschedule appointment atomically to open slot,,Rescheduling and Cancellation,To Do,High,3,CoreMVP;Sprint-2,"As a patient, I want to move my appointment to another open slot in one step, so that plans adjust smoothly."
Story,MEDI-305,Cancel appointment at least 2 hours before start,,Rescheduling and Cancellation,To Do,Highest,2,QuickWin;Sprint-2,"As a patient, I want to cancel at least 2 hours early, so that the slot opens for someone else."
Story,MEDI-306,Receptionist cancel or rebook phone appointments,,Rescheduling and Cancellation,To Do,Medium,3,Sprint-3,"As a receptionist, I want to cancel or rebook by phone, so that phone and app slots stay synced."
Story,MEDI-307,Send automated 24h and 2h visit reminders,,Reminders,To Do,High,5,CoreMVP;Sprint-2,"As a patient, I want 24h and 2h reminders before my visit, so that I do not forget my consultation."
Story,MEDI-308,Tap Confirm or Cancel inside 24h reminder,,Reminders,To Do,Medium,3,Sprint-3,"As a patient, I want to confirm or cancel from my reminder, so that the clinic knows if I am attending."
Story,MEDI-309,Choose preferred reminder channel (Push/SMS/Email),,Reminders,To Do,Medium,2,Sprint-3,"As a patient, I want to pick Push, SMS, or Email alerts, so that reminders reach me reliably."
Story,MEDI-310,Set weekly recurring hours and slot duration,,Doctor Schedule Management,To Do,Highest,5,CoreMVP;Sprint-1,"As a doctor, I want to set recurring hours and slot size, so that patients only book open times."
Story,MEDI-311,Block leave dates or emergency surgery hours,,Doctor Schedule Management,To Do,High,3,CoreMVP;Sprint-2,"As a doctor, I want to block leave or emergency hours, so that no bookings arrive while away."
Story,MEDI-312,View daily appointment list with visit reason,,Doctor Schedule Management,To Do,Highest,2,QuickWin;Sprint-1,"As a doctor, I want to view my daily appointment list, so that I can prepare before each session."
```

