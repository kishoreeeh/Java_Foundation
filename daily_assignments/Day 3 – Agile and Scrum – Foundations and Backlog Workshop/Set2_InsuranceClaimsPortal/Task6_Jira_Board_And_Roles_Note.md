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
