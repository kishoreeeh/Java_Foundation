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
