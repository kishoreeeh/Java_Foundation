# Set 2 – Task 5: Planning Poker Estimation, Outlier Discussion & Backlog Size

## Planning Poker Outlier Discussion Record
During estimation of **US-206 (Automated Virus Scan for Uploaded Documents)**:
- **Round 1 Votes:** Dev A = `3`, Dev B = `5`, Dev C = `5`, QA = `8`, Security/Backend Dev D = `13`.
- **Why the Outlier Happened:**
  - *Dev A (`3`)* assumed a simple file-extension check (`pdf`/`jpg` only).
  - *Dev D (`13`)* flagged that real malware scanning requires asynchronous queue integration with an external ClamAV/cloud scanner, quarantine storage, and handling scan-timeout retries.
- **Resolution & Round 2 Vote:**
  - The Product Owner clarified that asynchronous antivirus scanning + quarantine bucket is mandatory, while OCR text extraction is out of scope for now.
  - With OCR removed and the async scanner scope clarified, **Dev D lowered from `13` to `8`** and **Dev A raised from `3` to `8`**. Team consensus = **`8 Story Points`**.

---

## Estimated Backlog Table (Planning Poker: 1, 2, 3, 5, 8, 13)

| Story ID | Epic | Story Title | Priority | Story Points |
| :--- | :--- | :--- | :--- | :---: |
| **US-201** | E1: Claim Registration | Verify active policy & date of birth | High | 3 |
| **US-202** | E1: Claim Registration | Submit claim form & generate Claim ID | High | 3 *(Ref)* |
| **US-203** | E1: Claim Registration | Save incomplete claim as draft | Medium | 2 |
| **US-204** | E2: Document Upload | Upload PDF/JPEG documents up to 10 MB | High | 5 |
| **US-205** | E2: Document Upload | Preview & delete/replace uploaded files | Medium | 2 |
| **US-206** | E2: Document Upload | Automated malware scan before assessor view | High | 8 *(Outlier resolved)* |
| **US-207** | E3: Claim Tracking | View 5-stage claim progress timeline | High | 3 |
| **US-208** | E3: Claim Tracking | Filter & view open and past claims dashboard | Medium | 3 |
| **US-209** | E3: Claim Tracking | View & reply to assessor missing-document requests | High | 5 |
| **US-210** | E3: Claim Tracking | Assessor updates claim stage with reason/audit log | High | 3 |
| **US-211** | E4: Settlement Notifications | Email/SMS alert on claim registration | High | 2 |
| **US-212** | E4: Settlement Notifications | Alert on stage change or missing-doc request | Medium | 3 |
| **US-213** | E4: Settlement Notifications | Settlement breakdown & payout ETA alert | Medium | 5 |

- **Total Backlog Size:** **`47 Story Points`** across 13 stories.
- **Suggested Capacity Plan (at ~16 pts/sprint):** `3 Sprints` (~6 weeks).

```text
we estimated all thirteen stories with fibonacci planning poker values from one to thirteen
we recorded the outlier debate on virus scanning where clarifying async scanner scope aligned votes on eight
adding up every story gives a total backlog size of forty seven story points
```
