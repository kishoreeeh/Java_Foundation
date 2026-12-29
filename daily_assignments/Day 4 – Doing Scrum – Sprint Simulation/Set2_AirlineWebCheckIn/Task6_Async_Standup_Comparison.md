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
