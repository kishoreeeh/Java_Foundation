# Set 1 – Task 6: Sprint Retrospective & Definition of Done Pipeline Mapping

## 1. Sprint 4 Retrospective

### What Went Well
- Team completed all `21` committed points including the mid-sprint `DW-109` refund story.
- Fast pair-programming between backend and frontend on Day 3 resolved the API contract mismatch immediately.

### What Can Be Improved
- UPI sandbox credentials were not checked before Sprint Planning, causing a Day 3 blocker (`IMP-01`).
- Too many stories finished QA on Days 8–10 instead of flowing smoothly mid-sprint.

### Two Action Items (with Owners)
1. **Verify all third-party sandbox keys during Backlog Refinement (DoR check)** — *Owner: Scrum Master* — *Due: Before Sprint 5 Planning.*
2. **Enforce WIP limit of 2 stories in QA/In Review at once** so stories reach Done earlier in the sprint — *Owner: Dev 4 (QA Lead)* — *Due: Start of Sprint 5.*

---

## 2. Definition of Done (DoD) Mapped to Build Pipeline

| Pipeline Stage | Automated / Manual Checks | Definition of Done (DoD) Criteria Satisfied |
| :--- | :--- | :--- |
| **1. Build** | `mvn clean compile` / static lint check | Code compiles with zero errors and follows team coding standards. |
| **2. Test** | JUnit unit tests + REST API integration tests | All unit & integration tests pass (>=80% coverage, including refund/edge cases). |
| **3. Review** | Pull Request peer review (min 1 approval) + security scan | Code is peer-reviewed, free of hard-coded secrets, and meets acceptance criteria. |
| **4. Merge** | Merge to `main` + deploy to staging + PO sign-off | Increment is integrated on `main`, verified on staging, and accepted by the PO. |

```text
in the retrospective we celebrated completing 21 points and noted the need to check sandbox keys earlier
we assigned two concrete improvement actions with owners for checking keys and limiting wip in qa
each definition of done rule maps directly to one stage of our build test review and merge pipeline
```
