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
