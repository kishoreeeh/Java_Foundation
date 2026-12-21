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
