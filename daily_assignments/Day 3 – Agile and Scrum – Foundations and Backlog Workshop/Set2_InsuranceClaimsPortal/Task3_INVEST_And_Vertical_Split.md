# Set 2 – Task 3: INVEST Review & Vertical Story Splitting

## INVEST Review Summary

| Story | I | N | V | E | S | T | Result | Action Taken |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- | :--- |
| **US-201** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Single policy-lookup slice. |
| **US-202** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Core registration submission. |
| **US-203** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Draft persistence slice. |
| **US-204..206** *(Orig)* | Pass | Pass | Pass | **Fail** | **Fail** | Pass | **Split Vertically** | Originally 1 giant story: "Build complete document upload, preview, replace, OCR & malware scan". |
| **US-207..209** *(Orig)* | Pass | Pass | Pass | Pass | **Fail** | Pass | **Split Vertically** | Originally 1 story: "Full customer claim tracking dashboard + timeline + missing doc workflow". |
| **US-210** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Assessor stage update slice. |
| **US-211..213** | Pass | Pass | Pass | Pass | Pass | Pass | Ready | Separated by trigger event (register, stage change, settlement). |

---

## Vertical Split vs Horizontal (Technical Layer) Split

### Example 1: Oversized Document Management Story
- **Original Too-Large Story:** *"As a policyholder, I want to upload, preview, replace, virus-scan, and auto-extract claim documents so assessors can review everything."*
- **Wrong (Horizontal / Technical Layer) Split — Avoided:**
  - *Task A:* Create database `documents` table. *(Delivers zero user value alone)*
  - *Task B:* Build backend S3 upload API. *(Cannot be demoed to stakeholders)*
  - *Task C:* Build frontend upload UI. *(Depends on both A & B before testing)*
- **Correct (Vertical End-to-End) Split — Adopted:**
  1. **US-204:** End-to-end single-file upload (UI + API + storage) for PDF/JPEG up to 10 MB -> *Testable & demoable!*
  2. **US-205:** End-to-end preview & replace uploaded file before submit -> *Adds user safety!*
  3. **US-206:** End-to-end automated malware scan status before assessor view -> *Adds security!*

### Example 2: Oversized Claim Tracking Story
- **Original Too-Large Story:** *"As a policyholder, I want a full tracking dashboard with history filters, live timeline, and missing document replies."*
- **Correct (Vertical End-to-End) Split — Adopted:**
  1. **US-207:** Single-claim 5-stage progress timeline (UI + stage API + DB read).
  2. **US-208:** Multi-claim list dashboard with status filter.
  3. **US-209:** Missing-document action banner + direct re-upload link.

```text
we reviewed every story with invest and caught two oversized stories around document handling and tracking
instead of slicing by database api and ui layers we split them vertically into thin end to end user slices
each vertical slice works across all layers so the team can demo and ship real value every sprint
```
