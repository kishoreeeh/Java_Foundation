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
