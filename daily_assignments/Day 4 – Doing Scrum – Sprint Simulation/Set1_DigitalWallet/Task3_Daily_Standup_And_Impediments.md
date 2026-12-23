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
