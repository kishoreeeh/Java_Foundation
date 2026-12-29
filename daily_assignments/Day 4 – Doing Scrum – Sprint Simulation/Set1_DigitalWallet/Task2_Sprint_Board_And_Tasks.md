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
