# Day 4 – Doing Scrum – Complete Assignment Document

---

## Set 1 – Digital Wallet Application

### Task1_Velocity_And_SprintGoal.md
# Set 1 – Task 1: Velocity Calculation, Backlog Selection & Sprint Goal

## 1. Average Velocity Calculation
- Previous 3 sprint velocities: **21**, **24**, and **23** story points.
- Average velocity = `(21 + 24 + 23) / 3 = 68 / 3 = 22.67` story points.
- **Sprint 4 Commitment:** **22 story points** (rounded conservatively to protect predictability).

## 2. Supplied Product Backlog & Sprint 4 Selection

| ID | User Story | Priority | Points | Selected? |
| :--- | :--- | :--- | :---: | :---: |
| **DW-101** | As a user, I can add money to my wallet via UPI so that I can make instant payments. | Must | 5 | Yes |
| **DW-102** | As a user, I can send money to a contact's phone number so that I can split bills quickly. | Must | 5 | Yes |
| **DW-103** | As a user, I can view my last 20 wallet transactions so that I can track my spending. | Must | 3 | Yes |
| **DW-104** | As a user, I can receive an instant SMS/push alert on every debit so that I spot fraud fast. | Must | 3 | Yes |
| **DW-105** | As a user, I can set a daily transfer limit so that my wallet balance stays protected. | Should | 3 | Yes |
| **DW-106** | As a user, I can download a monthly PDF statement so that I can file expense claims. | Should | 3 | Yes |
| **DW-107** | As a user, I can switch to dark mode in wallet settings so that it is easier on my eyes. | Could | 2 | No (Backlog) |
| **DW-108** | As a user, I can earn loyalty scratch cards on transfers so that I get cashback rewards. | Could | 5 | No (Backlog) |

**Total Selected Points:** `5 + 5 + 3 + 3 + 3 + 3 = 22 points` (matches average velocity).

## 3. Measurable Sprint Goal
> **Sprint 4 Goal:** Enable core peer-to-peer wallet usage by delivering UPI top-up, contact transfers, transaction history, debit alerts, and daily spend controls—achieving 100% pass rate on all acceptance tests and end-to-end checkout demos by Day 10.

```text
we calculated the average velocity from 21 24 and 23 which gives 22.67 and committed to 22 points
we picked six high priority stories from the backlog totaling 22 points to match team capacity
we wrote a measurable sprint goal focused on working core wallet transfers and alerts by day 10
```

### Task2_Sprint_Board_And_Tasks.md
# Set 1 – Task 2: Task Breakdown & Sprint Board

Three selected stories (`DW-101`, `DW-102`, `DW-103`) broken down into engineering tasks with hour estimates.

## Task Breakdown with Hour Estimates

| Story | Task ID | Task Description | Owner | Estimate (hrs) |
| :--- | :--- | :--- | :--- | :---: |
| **DW-101** *(UPI Top-up, 5 pts)* | T-101a | Design wallet ledger & top-up API endpoint | Dev 1 (Backend) | 6 |
| | T-101b | Integrate UPI payment gateway callback handler | Dev 2 (Backend) | 8 |
| | T-101c | Build Add Money screen & amount validation UI | Dev 3 (Frontend) | 6 |
| | T-101d | Write unit & integration tests for success/failed UPI | Dev 4 (QA) | 5 |
| **DW-102** *(Contact Transfer, 5 pts)* | T-102a | Implement atomic debit-credit wallet transfer service | Dev 1 (Backend) | 8 |
| | T-102b | Build phone-number lookup & transfer confirmation UI | Dev 3 (Frontend) | 6 |
| | T-102c | Test insufficient-balance & concurrent transfer cases | Dev 4 (QA) | 5 |
| **DW-103** *(Transaction History, 3 pts)* | T-103a | Create paginated GET transactions endpoint | Dev 2 (Backend) | 4 |
| | T-103b | Build transaction list UI with credit/debit badges | Dev 5 (Frontend) | 4 |
| | T-103c | Verify pagination & sorting order in staging | Dev 4 (QA) | 3 |

## Sprint Board (Day 3 Snapshot)

| To Do | In Progress | In Review | Done |
| :--- | :--- | :--- | :--- |
| T-101d (QA UPI tests - 5h) | T-101b (UPI callback - 8h) | T-101a (Ledger API - 6h) | T-103a (GET txns API - 4h) |
| T-102c (Transfer tests - 5h) | T-101c (Add Money UI - 6h) | T-103b (History UI - 4h) | |
| T-103c (History QA - 3h) | T-102a (Transfer service - 8h) | | |
| | T-102b (Transfer UI - 6h) | | |

```text
we broke down three committed stories into small backend frontend and qa tasks with hour estimates
each task takes between 3 and 8 hours so progress is easy to track daily on the sprint board
moving tasks across todo in progress in review and done keeps all five developers aligned
```

### Task3_Daily_Standup_And_Impediments.md
# Set 1 – Task 3: Day 3 Daily Stand-Up & Impediment Log

## Daily Stand-Up Updates (Day 3)

| Team Member | Yesterday | Today | Impediment |
| :--- | :--- | :--- | :--- |
| **Dev 1 (Backend)** | Finished `T-101a` wallet ledger API and pushed PR for review. | Start `T-102a` atomic debit-credit transfer logic with `Dev 2`. | None. |
| **Dev 2 (Backend)** | Completed `T-103a` transaction history endpoint and started `T-101b` UPI callback. | Complete UPI callback signature verification in sandbox. | **Blocked:** UPI sandbox webhook secret key is expired in staging config. |
| **Dev 3 (Frontend)** | Built amount input screen for `T-101c` Add Money UI. | Wire Add Money UI to `T-101a` API and begin `T-102b` phone lookup UI. | Waiting on updated error-code JSON format from `Dev 2` for failed UPI calls. |

## Impediment Log

| ID | Description | Raised On | Owner | Action / Status |
| :--- | :--- | :---: | :--- | :--- |
| **IMP-01** | Expired UPI sandbox webhook secret key blocking callback verification (`T-101b`). | Day 3 | Scrum Master | Escalated to Payments Infra team; temporary test key requested for Day 3 EOD. |
| **IMP-02** | Error-code contract mismatch between frontend (`T-101c`) and backend (`T-101b`). | Day 3 | Dev 2 & Dev 3 | 15-minute pairing call scheduled right after stand-up to freeze JSON schema. |

```text
we wrote yesterday today and impediment standup updates for three developers on day 3
the scrum master logged the expired upi sandbox key as an impediment and started resolving it
team members also paired directly to align on the error json contract without delaying the sprint
```

### Task4_MidSprint_Reprioritisation.md
# Set 1 – Task 4: Mid-Sprint Backlog Re-Prioritisation (Day 4)

## Mid-Sprint Change Request
On **Day 4**, the business requests a new high-urgency story:
- **DW-109 (5 pts):** *As a user, I can receive failed-transaction refunds directly into my wallet so that I don't wait 5–7 bank days.*

## Re-Prioritisation Decision
- **Who Decides:**
  - **Product Owner (PO)** decides **what** enters and leaves the sprint backlog based on business value and the Sprint Goal.
  - **Developers** assess **how much** effort (`5 points`) it takes and confirm which unstarted work of equal size must be swapped out so total capacity (`22 points`) is not overloaded.
  - **Scrum Master** facilitates the trade-off and protects the team from silent scope creep.
- **What Is Added:** `DW-109` (Refund-to-wallet feature — **5 points**).
- **What Is Removed (Returned to Product Backlog):**
  - `DW-105` (Daily transfer limit — **3 points**, not yet started)
  - `DW-106` (Monthly PDF statement — **3 points**, not yet started)
  - Removing **6 points** (`DW-105` + `DW-106`) and adding **5 points** (`DW-109`) keeps the sprint at **21 points** (safely within the 22-point velocity).

## Updated Sprint 4 Backlog (21 Points)
- `DW-101` UPI Top-up (5 pts — In Progress)
- `DW-102` Contact Transfer (5 pts — In Progress)
- `DW-103` Transaction History (3 pts — In Review)
- `DW-104` Debit Alerts (3 pts — To Do)
- `DW-109` **Refund-to-Wallet (5 pts — Added on Day 4)**
- *Deferred to Sprint 5:* `DW-105` (3 pts), `DW-106` (3 pts)

```text
on day 4 the product owner asked to add the 5 point refund to wallet story mid sprint
to keep total work within team capacity we removed unstarted stories dw 105 and dw 106 worth 6 points
the product owner owns the priority decision while developers confirm effort and keep the sprint goal safe
```

### Task5_Sprint_Burndown.md
# Set 1 – Task 5: 10-Day Sprint Burndown Chart & Trend Interpretation

**Starting Commitment:** `22` points (re-baselined to `21` points on Day 4 after swapping 6 pts out for 5 pts `DW-109`).

## Completed Points Table (10-Day Sprint)

| Sprint Day | Ideal Remaining (pts) | Points Completed Today | Scope Change | Actual Remaining (pts) |
| :---: | :---: | :---: | :---: | :---: |
| **Day 0 (Start)** | 22.0 | 0 | 0 | 22 |
| **Day 1** | 19.8 | 0 | 0 | 22 |
| **Day 2** | 17.6 | 0 | 0 | 22 |
| **Day 3** | 15.4 | 3 (`DW-103`) | 0 | 19 |
| **Day 4** | 13.2 | 0 | -1 *(swap -6 / +5)* | 18 |
| **Day 5** | 11.0 | 5 (`DW-101`) | 0 | 13 |
| **Day 6** | 8.8 | 3 (`DW-104`) | 0 | 10 |
| **Day 7** | 6.6 | 0 | 0 | 10 |
| **Day 8** | 4.4 | 5 (`DW-102`) | 0 | 5 |
| **Day 9** | 2.2 | 0 | 0 | 5 |
| **Day 10 (End)** | 0.0 | 5 (`DW-109`) | 0 | **0** |

## Burndown Chart (ASCII)

```text
Pts |
 22 | *  *  *
 19 |          *
 18 |             *
 13 |                *
 10 |                   *  *
  5 |                         *  *
  0 |                               *
    +----------------------------------
     D0 D1 D2 D3 D4 D5 D6 D7 D8 D9 D10
```

## Trend Interpretation
- **Days 1–2 (Flat line at 22):** Normal early-sprint ramp-up while stories are in development and code review (no story reaches Done yet).
- **Days 3–6 (Steady drop 22 -> 10):** First stories finish (`DW-103`, `DW-101`, `DW-104`) and the Day 4 scope swap keeps remaining work aligned near the ideal line.
- **Days 7–10 (Stair-step finish to 0):** Larger 5-point stories (`DW-102`, `DW-109`) complete in pairs after QA verification, finishing the sprint at **0 remaining points**.

```text
we tracked completed story points across all 10 sprint days against the ideal remaining line
the flat start on days 1 and 2 reflects coding in progress before stories pass qa to become done
because we swapped scope cleanly on day 4 the burndown recovered and reached zero on day 10
```

### Task6_Retrospective_And_DoD_Pipeline.md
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

---

## Set 2 – Airline Web Check-in

### Task1_Capacity_And_Commitment.md
# Set 2 – Task 1: Team Capacity & Story Points Commitment

## 1. Capacity Calculation
- Team size: **6 members**
- Working days in sprint: **8 working days**
- Focus factor: **70%** (0.70)
- **Available Capacity (Person-Days):** `6 × 8 × 0.70 = 33.6 person-days`
- At `6 productive hours/day`: `6 × 8 × 6 × 0.70 = 201.6 hours` (approx. `33–34` person-days of focus).

## 2. Points to Commit
- Historical delivery rate for this team is **~0.75 story points per focus person-day** (`33.6 × 0.75 = 25.2`).
- **Committed Points:** **25 story points** (conservative buffer for external payment-gateway dependency).

```text
we multiplied 6 team members by 8 working days and 70 percent focus factor to get 33.6 person days
using our historical ratio we committed to 25 story points for this sprint
leaving a small buffer keeps the sprint predictable when working with external dependencies
```

### Task2_SprintGoal_And_DoR.md
# Set 2 – Task 2: Sprint Goal, Selected Stories & Definition of Ready Check

## 1. Sprint Goal
> **Sprint Goal:** Allow passengers to complete online check-in, select or upgrade seats, and download mobile boarding passes cleanly on web and mobile before departure.

## 2. Selected Stories (25 Points) & Definition of Ready (DoR) Check

| Story ID | Story Summary | Points | Clear AC? | Estimated? | Dependencies Ready? | DoR Status |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| **AIR-201** | Passenger booking lookup by PNR + Last Name | 3 | Yes | Yes | Yes (Reservation DB) | **Ready** |
| **AIR-202** | Interactive cabin seat map display | 5 | Yes | Yes | Yes (Seat inventory API) | **Ready** |
| **AIR-203** | Standard free seat selection & lock | 5 | Yes | Yes | Yes (Seat inventory API) | **Ready** |
| **AIR-204** | Paid seat-upgrade checkout | 5 | Yes | Yes | **Risk:** Sandbox keys shared | **Conditional** |
| **AIR-205** | Generate & download PDF/Apple Wallet boarding pass | 5 | Yes | Yes | Yes (PDF service) | **Ready** |
| **AIR-206** | Email & SMS check-in confirmation | 2 | Yes | Yes | Yes (Notification gateway) | **Ready** |

```text
we wrote a clear sprint goal covering passenger lookup seat selection and boarding pass download
we selected six stories totaling 25 points and verified acceptance criteria and estimates for each
five stories were fully ready while air 204 depended on the shared payment gateway sandbox
```

### Task3_Impediment_Log.md
# Set 2 – Task 3: Impediment Log & Scrum Master Resolution Plan

## Impediment Log

| Field | Details |
| :--- | :--- |
| **Impediment ID** | `IMP-AIR-01` |
| **Description** | Payment-gateway sandbox required for paid seat-upgrade (`AIR-204`) is down (`HTTP 503`) mid-sprint. |
| **Impact** | Blocks integration testing and QA sign-off for `AIR-204` (`5` story points); puts paid-upgrade demo at risk. |
| **Owner** | **Scrum Master** (escalation & unblocking) + **Backend Lead** (mock stub fallback). |
| **Escalation Path** | 1. Vendor sandbox support portal (Priority-1 ticket) -> 2. Airline Payments Tech Lead -> 3. Vendor Account Manager if unresolved in 24h. |
| **Expected Resolution** | Vendor sandbox restored within **24–36 hours**; local WireMock stub ready in **4 hours** so frontend/unit tests continue unblocked. |

## How the Scrum Master Removes the Impediment
1. Immediately logs `IMP-AIR-01` with owner and escalation SLA after stand-up.
2. Contacts Vendor Support + Airline Payments Lead directly so developers stay focused on coding instead of chasing emails.
3. Organizes a 2-hour pairing session to spin up a deterministic **mock payment stub** using the published API contract so `AIR-204` UI and error paths keep progressing.
4. Alerts the **Product Owner** early so if the vendor outage exceeds 48h, `AIR-204` can be de-scoped cleanly without breaking core free check-in (`AIR-201`–`203`, `205`–`206`).

```text
we logged the payment gateway sandbox outage with its impact owner escalation path and target resolution time
the scrum master escalates directly to vendor support so developers do not lose coding hours
a local mock payment stub keeps ui and unit tests moving while the sandbox is being restored
```

### Task4_Backlog_Refinement.md
# Set 2 – Task 4: Backlog Refinement & Story Splitting

## Top 5 Stories for Next Sprint

| ID | Story Title | Original Estimate | Action in Refinement |
| :--- | :--- | :---: | :--- |
| **AIR-301** | Manage excess baggage, lounge pass, and priority boarding add-ons in one checkout flow | **13 pts** *(Oversized)* | **Split** into 3 smaller vertical stories below |
| **AIR-302** | Multi-passenger group check-in (up to 6 travellers) | 5 pts | Ready (clear AC) |
| **AIR-303** | Passport & visa expiry validation for international flights | 5 pts | Ready (clear AC) |
| **AIR-304** | Special assistance (wheelchair/meal) request toggle | 3 pts | Ready (clear AC) |
| **AIR-305** | Show live gate number & boarding time countdown | 3 pts | Ready (clear AC) |

## Splitting the Oversized Story (`AIR-301` — 13 Points)

| New Story ID | Split Vertical Slice | Re-Estimated Points |
| :--- | :--- | :---: |
| **AIR-301a** | Add extra checked baggage weight during web check-in | **5 pts** |
| **AIR-301b** | Purchase priority boarding pass during web check-in | **3 pts** |
| **AIR-301c** | Add airport lounge access pass during web check-in | **3 pts** |

*Total after split & clarification: `11 points` across 3 independent, single-sprint testable stories.*

```text
in refinement we reviewed the top five stories for the next sprint and spotted one 13 point story
we split air 301 into three smaller vertical slices for baggage priority boarding and lounge pass
after splitting the three focused stories re estimated to 5 3 and 3 points so each fits cleanly in one sprint
```

### Task5_Sprint_Review_And_Demo.md
# Set 2 – Task 5: Sprint Review Agenda & Demo Script

## 1. Sprint Review Agenda (60 Minutes)
1. **00–05 min:** Welcome & Sprint Goal recap *(Product Owner)*.
2. **05–15 min:** Sprint metrics summary — `25` committed vs `20` completed (`AIR-204` deferred due to `IMP-AIR-01` sandbox outage) *(Scrum Master)*.
3. **15–40 min:** Live product demonstration against Acceptance Criteria *(Developers)*.
4. **40–55 min:** Stakeholder feedback, airline ops Q&A, and next-sprint priority review *(PO & Stakeholders)*.
5. **55–60 min:** Close & confirm next Sprint Review date.

## 2. Live Demonstration Script (Against Acceptance Criteria)

| Step | Story Demoed | Actions During Demo | Acceptance Criteria Verified |
| :---: | :--- | :--- | :--- |
| **1** | `AIR-201` PNR Lookup | Enter valid 6-char PNR + last name; also enter invalid PNR. | Valid booking loads within 2s; invalid input shows friendly error message. |
| **2** | `AIR-202` Seat Map | Open seat map for Boeing 737 flight. | Occupied seats greyed out; exit-row & standard seats clearly labeled. |
| **3** | `AIR-203` Seat Selection | Pick available window seat `14A` and confirm. | Seat locks immediately and updates passenger check-in summary. |
| **4** | `AIR-205` Boarding Pass | Click "Download Boarding Pass" after check-in completes. | PDF downloads with QR code, gate placeholder, seat `14A`, and passenger name. |
| **5** | `AIR-206` Confirmation | Check test inbox & SMS log. | Email/SMS confirmation received within 10 seconds of check-in. |

```text
we prepared a structured 60 minute sprint review agenda covering sprint goal metrics demo and stakeholder feedback
the demo script walks through each finished story step by step against its acceptance criteria
sharing the payment sandbox deferment transparently builds trust with airline stakeholders
```

### Task6_Async_Standup_Comparison.md
# Set 2 – Task 6: Asynchronous Distributed Stand-Up vs Live Stand-Up

## 1. Written Asynchronous Stand-Up (IST + EST Time Zones)
Posted in `#sprint-standup` Slack/Teams thread by `10:00 AM` local time:

- **Dev 1 (Backend · Pune, IST):**
  - *Yesterday:* Completed `AIR-201` PNR lookup API and merged PR `#42`.
  - *Today:* Building seat-lock validation in `AIR-203`.
  - *Impediment:* None.
- **Dev 2 (Frontend · Chennai, IST):**
  - *Yesterday:* Built cabin seat-map grid (`AIR-202`) on staging.
  - *Today:* Connecting seat click handler to `AIR-203` API.
  - *Impediment:* Needs CORS header enabled on staging seat API.
- **QA Engineer (Toronto, EST):**
  - *Yesterday:* Verified `AIR-201` & `AIR-205` boarding pass PDF test cases.
  - *Today:* Running negative checks on `AIR-204` mock payment stub.
  - *Impediment:* Waiting for updated `AIR-204` mock endpoint URL (`@Dev1` please share before EOD IST).

## 2. Written Async Stand-Up vs Live Stand-Up Comparison

| Dimension | Written Async Stand-Up | Live Video / In-Person Stand-Up |
| :--- | :--- | :--- |
| **Time-Zone Fit** | Ideal when overlap hours are small; no late-night calls needed. | Hard for distant time zones (e.g., IST & EST). |
| **Written Audit Trail** | Clear searchable record of blockers & owners. | Easy to forget details unless someone takes notes. |
| **Real-Time Collaboration** | Slower back-and-forth if a blocker needs quick clarification. | Immediate 2-minute resolution & stronger team energy. |
| **Best Practice** | Combine daily async posts with a short 15-min live overlap sync twice a week. | Best when the whole team shares core working hours. |

```text
we wrote an asynchronous standup thread for developers in india and qa in toronto across two time zones
each member shared yesterday today and blockers clearly so the next timezone starts without waiting
we compared async updates with live standups showing that async protects focus while live calls speed up blocker fixes
```

---

## Set 3 – E-Learning Platform

### Task1_Sprint_Plan_And_Goal.md
# Set 3 – Task 1: Sprint Plan & Sprint Goal (Velocity = 30 Points)

## 1. Supplied Backlog & Sprint Selection (30 Points)

| ID | User Story | Priority | Points | Selected? |
| :--- | :--- | :--- | :---: | :---: |
| **EL-101** | Browse & filter video courses by topic | Must | 5 | Yes |
| **EL-102** | Watch course video with playback speed & resume | Must | 8 | Yes |
| **EL-103** | Mark lesson complete & update course progress bar | Must | 5 | Yes |
| **EL-104** | Attempt end-of-module MCQ quiz with instant score | Must | 8 | Yes |
| **EL-105** | Learner enrollment confirmation email | Should | 4 | Yes |
| **EL-106** | Course discussion Q&A comments | Could | 5 | No (Backlog) |

**Total Planned:** `5 + 8 + 5 + 8 + 4 = 30 points` (matches velocity of `30`).

## 2. Sprint Goal
> **Sprint Goal:** Deliver the end-to-end core learner journey—course discovery, video playback with progress tracking, module quizzes, and enrollment confirmation—verified on staging for the upcoming launch.

```text
using the team velocity of 30 points we selected five high priority stories totaling exactly 30 points
the sprint goal focuses on finishing the core learner journey from course browsing to module quiz completion
leaving el 106 in the backlog keeps the commitment realistic for a 10 day sprint
```

### Task2_Scope_Change_Impact.md
# Set 3 – Task 2: Day 6 Scope Change Impact Analysis

## New Request on Day 6
The Product Owner requests adding **EL-107: Certificate Download (8 points)** on **Day 6** of the 10-day sprint for an upcoming launch.

## Impact Analysis & Options

| Question | Analysis & Decision |
| :--- | :--- |
| **1. Current State (Day 6)** | `EL-101` (5) and `EL-105` (4) are **Done** (`9 pts`). `EL-102` (8) and `EL-103` (5) are **In Progress/QA** (`13 pts`). `EL-104` (8 pts, Quiz) has **not started** yet. |
| **2. Can we add 8 pts without removing anything?** | **No.** Adding 8 points to a 30-point sprint on Day 6 would overload capacity to 38 points and risk incomplete work or broken quality. |
| **3. What can be swapped out?** | Swap **out `EL-104` (End-of-module MCQ quiz, 8 pts — not started)** if the PO judges Certificate Download higher launch priority than the quiz, OR **wait until Sprint 2** for Certificate Download. |
| **4. What must wait?** | If Certificate Download requires `EL-104` quiz pass status as a rule, then `EL-107` **must wait for Sprint 2** (or deliver a basic completion-based certificate in Sprint 1 while `EL-104` waits). |
| **5. How is the Sprint Goal protected?** | Either keep `EL-104` and schedule `EL-107` as Top-1 in Sprint 2, OR get explicit PO approval to update the Sprint Goal with an equal 8-point swap (`-EL-104 / +EL-107`) so total work stays at `30 points`. |

```text
on day 6 adding an 8 point certificate feature without removing work would overload the 30 point sprint
since el 104 quiz is 8 points and not started yet it can be swapped out if the po prioritizes certificates
if certificates depend on quiz scores then certificate download waits for sprint 2 to protect the sprint goal
```

### Task3_Blocked_Standup_Action.md
# Set 3 – Task 3: Blocked Developer Stand-Up & Scrum Master Follow-Up

## Developer Stand-Up Statement
- **Yesterday:** Finished building the certificate PDF template layout and local unit tests with dummy student data.
- **Today:** Planned to integrate the backend completion-status call into the certificate download service.
- **Impediment:** **Blocked** — The Course Completion Service team has not published the REST API JSON contract (field names for `completedAt` and `courseTitle`), so I cannot write the client integration or contract tests.

## Scrum Master's Follow-Up Action
1. **Log Impediment Immediately:** Record the missing API contract in the Sprint Impediment Log with owner and target resolution time (same day).
2. **Facilitate Direct Alignment:** Set up a quick **15-minute call** right after stand-up between the blocked developer and the Course Completion Service tech lead to agree on the JSON payload schema.
3. **Unblock Parallel Work:** Have both teams commit an agreed OpenAPI/JSON example to the repo within 2 hours so the developer can test against a mock response while the live endpoint is finalized.
4. **Track & Escalate:** Check progress at midday; if the external team cannot respond, escalate to the Engineering Manager before Day 7.

```text
the developer reported being blocked on a missing json api contract from the course completion service
the scrum master logs the impediment and sets up a fast 15 minute alignment call right after standup
agreeing on a sample json schema lets the developer continue integration with mocks instead of staying idle
```

### Task4_Velocity_Partial_Work.md
# Set 3 – Task 4: Sprint Velocity Calculation with Partially Done Work

## Completed-Points Table (End of 10-Day Sprint)

| Story ID | Story Summary | Story Points | Status at Sprint End | Points Counted in Velocity |
| :--- | :--- | :---: | :--- | :---: |
| **EL-101** | Browse & filter courses | 5 | **Done** (100% + PO accepted) | **5** |
| **EL-102** | Video playback & resume | 8 | **Done** (100% + PO accepted) | **8** |
| **EL-103** | Lesson completion & progress bar | 5 | **Done** (100% + PO accepted) | **5** |
| **EL-104** | End-of-module MCQ quiz | 8 | **80% Done** *(QA bug open)* | **0** |
| **EL-105** | Enrollment confirmation email | 4 | **Done** (100% + PO accepted) | **4** |

## Velocity Calculation
- **Committed Points:** `5 + 8 + 5 + 8 + 4 = 30 points`
- **Actual Sprint Velocity:** `5 + 8 + 5 + 0 + 4 = 22 points`

## How Partially Done Work (`80%`) Is Counted in Scrum
- In Scrum, velocity counts **only stories that are 100% Done** (meeting the full Definition of Done and accepted by the Product Owner).
- A story that is `80%` complete (`EL-104`) counts as **0 points** in this sprint's velocity (`no partial credit`, e.g., we do NOT count `6.4` points).
- The unfinished `EL-104` story moves back to the Product Backlog, is re-estimated for the remaining work (e.g., `2 points` left) by the team, and can be prioritized into the next sprint—when completed there, those remaining points count toward the next sprint's velocity.

```text
four stories finished completely giving a sprint velocity of 22 points out of 30 committed
the 8 point story that is 80 percent done counts as zero points because scrum never gives partial velocity credit
the remaining work returns to the product backlog to be re estimated and finished in the next sprint
```

### Task5_Retrospective_StartStopContinue.md
# Set 3 – Task 5: Start-Stop-Continue Retrospective & SMART Action Items

## Start – Stop – Continue Board

| Category | Team Observations |
| :--- | :--- |
| **Start** | - Agreeing on API JSON contracts during Backlog Refinement before stories enter a sprint.<br>- Merging smaller PRs daily so QA does not get flooded on Days 8–10. |
| **Stop** | - Starting integration stories when upstream endpoint schemas are still undefined.<br>- Leaving code review comments unaddressed for more than half a day. |
| **Continue** | - Daily stand-up focus on blockers and quick pairing between frontend and backend.<br>- Demoing working features on staging before Sprint Review. |

## Three SMART Action Items

| # | SMART Action Item | Specific & Measurable | Owner | Time-bound |
| :---: | :--- | :--- | :--- | :--- |
| **1** | **API Contract DoR Rule** | Every story with external/service integration must attach a signed JSON schema before entering Sprint Planning (100% compliance). | Product Owner & Tech Lead | Before Sprint 2 Planning |
| **2** | **PR Review SLA** | All Pull Requests under 300 lines receive first peer review within **4 working hours**. | Development Team | Starting Sprint 2 Day 1 |
| **3** | **Mid-Sprint QA Checkpoint** | At least **50% of committed points** enter QA by **Day 5 EOD** to prevent end-of-sprint carryover like `EL-104`. | Scrum Master & QA | Every sprint starting Sprint 2 |

```text
we ran a start stop continue retrospective to reflect on why one story carried over at 80 percent
from the board we defined three smart action items with clear targets owners and deadlines
adding api contract checks and mid sprint qa checkpoints directly prevents future carryover
```

### Task6_Automation_And_DoD.md
# Set 3 – Task 6: How Automation Supports the Definition of Done (DoD)

Automation makes the **Definition of Done (DoD)** fast, repeatable, and objective rather than relying on manual memory at the end of a sprint:

1. **Automated Unit & Integration Tests (`JUnit` / API tests):**
   - Verify core business rules (e.g., quiz scoring, video progress percentage, certificate eligibility) on every commit in seconds.
   - Catch regressions immediately when mid-sprint changes happen, protecting existing working stories.
2. **Automated Linting & Static Analysis (`Checkstyle` / `SpotBugs` / `ESLint`):**
   - Enforce consistent formatting, naming, and null-safety rules before human peer review so reviewers focus on logic instead of style nitpicks.
3. **CI/CD Build Pipeline (Build -> Test -> Scan -> Deploy to Staging):**
   - Acts as an automated quality gate: a Pull Request cannot merge to `main` if compilation fails, test coverage drops, or lint errors exist.
   - Ensures every increment deployed to staging is always potentially releasable at the Sprint Review.

```text
automation enforces our definition of done automatically on every code commit without manual guesswork
unit tests catch regressions linting keeps style clean and the pipeline blocks broken merges
this keeps our increment always ready for staging demo and product owner acceptance
```

