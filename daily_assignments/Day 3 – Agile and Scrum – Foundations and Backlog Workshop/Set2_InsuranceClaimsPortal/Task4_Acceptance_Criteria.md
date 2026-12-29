# Set 2 – Task 4: Acceptance Criteria for Claim Registration Stories

Below are **Given / When / Then** acceptance criteria for all **Claim Registration (E1)** stories, including **validation failure scenarios**.

---

### US-201 — Verify Active Policy Number & Date of Birth
- **Scenario A (Valid Active Policy):**
  - **Given** policyholder `"POL-90812"` is active with date of birth `"1992-07-15"`,
  - **When** the customer enters `"POL-90812"` and `"1992-07-15"` and clicks `"Verify"`,
  - **Then** the portal unlocks the Claim Registration form and pre-fills the policy type and coverage status.
- **Scenario B (Validation Failure — Inactive or Mismatched Policy):**
  - **Given** the customer enters an expired policy `"POL-00011"` or a mismatched date of birth,
  - **When** the customer clicks `"Verify"`,
  - **Then** the form stays locked and displays `"Policy details could not be verified. Please check your policy number and date of birth."`

### US-202 — Submit Claim Form & Generate Claim ID (Includes Validation Failure)
- **Scenario A (Valid Submission):**
  - **Given** the customer has verified an active policy and filled incident date `"2026-12-10"` (within policy period), category `"Motor Collision"`, and a 50-character description,
  - **When** the customer clicks `"Submit Claim"`,
  - **Then** the system saves the claim with status `"Registered"`, generates a unique ID (e.g., `"CLM-2026-0412"`), and displays the confirmation screen.
- **Scenario B (Validation Failure — Future Incident Date / Missing Required Fields):**
  - **Given** the customer leaves the incident description blank or enters an incident date in the future (after today's date),
  - **When** the customer clicks `"Submit Claim"`,
  - **Then** submission is blocked, no Claim ID is created, and inline field errors appear (`"Incident date cannot be in the future"` and `"Description is required"`).

### US-203 — Save & Resume Draft Claim
- **Given** a verified policyholder has entered partial claim details and clicks `"Save as Draft"`,
- **When** the customer logs back in within 30 days and opens `"My Drafts"`,
- **Then** the saved fields are restored in the form and the claim remains editable until final submission.

```text
we wrote given when then acceptance criteria for all three claim registration stories
we included explicit validation failure cases for mismatched policies missing fields and future dates
this guarantees bad claim data is stopped at the portal form before entering assessor queues
```
