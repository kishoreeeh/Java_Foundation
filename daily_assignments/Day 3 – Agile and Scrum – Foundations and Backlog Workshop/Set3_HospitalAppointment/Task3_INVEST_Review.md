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
