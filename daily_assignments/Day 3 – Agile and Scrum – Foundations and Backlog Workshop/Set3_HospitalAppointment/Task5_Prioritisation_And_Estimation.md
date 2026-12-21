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
