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
