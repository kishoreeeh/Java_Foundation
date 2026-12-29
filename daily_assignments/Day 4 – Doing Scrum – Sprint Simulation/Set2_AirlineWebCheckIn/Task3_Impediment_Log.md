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
