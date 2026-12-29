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
