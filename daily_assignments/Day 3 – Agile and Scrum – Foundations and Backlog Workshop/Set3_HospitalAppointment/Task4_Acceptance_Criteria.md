# Set 3 – Task 4: Acceptance Criteria (Booking & Cancellation + Slot Already Taken)

Below are **Given / When / Then** acceptance criteria for the **Booking** and **Cancellation** stories, including the **`slot already taken`** race-condition scenario.

---

### US-303 — Book an Available Slot (Includes "Slot Already Taken" Case)
- **Scenario A (Successful Booking):**
  - **Given** Dr. Mehta has an open slot on `"2026-12-23 at 10:30 AM"` and the patient is logged in,
  - **When** the patient selects `"10:30 AM"` and taps `"Confirm Booking"`,
  - **Then** the slot status changes to `"Booked"`, a booking ID (e.g., `"APT-8841"`) is shown, and the slot disappears from available slots.
- **Scenario B ("Slot Already Taken" Concurrency Case):**
  - **Given** two patients both opened `"Dr. Mehta — 10:30 AM"` while it was open, and Patient A completed booking 1 second earlier,
  - **When** Patient B taps `"Confirm Booking"` for `"10:30 AM"`,
  - **Then** the system rejects Patient B's booking with HTTP 409 / atomic lock check, creates no duplicate appointment, refreshes the slot list, and shows `"Sorry, this slot was just taken. Please select another available time."`

### US-304 — Reschedule Appointment
- **Given** the patient has a confirmed appointment `"APT-8841"` at `"10:30 AM"` and `"04:00 PM"` is open on the same day,
- **When** the patient selects `"04:00 PM"` and taps `"Confirm Reschedule"`,
- **Then** `"APT-8841"` updates to `"04:00 PM"` and the `"10:30 AM"` slot immediately becomes `"Available"` again.

### US-305 — Cancel Appointment (Valid vs Late Cutoff)
- **Scenario A (Cancelled >= 2 Hours Before Visit):**
  - **Given** the patient has a confirmed appointment at `"04:00 PM"` and current time is `"01:00 PM"` (3 hours ahead),
  - **When** the patient taps `"Cancel Appointment"` and confirms,
  - **Then** the appointment status changes to `"Cancelled"`, the `"04:00 PM"` slot is released back to `"Available"`, and a cancellation confirmation is shown.
- **Scenario B (Negative — Within 2-Hour Cutoff):**
  - **Given** the appointment starts at `"04:00 PM"` and current time is `"03:15 PM"` (45 minutes ahead),
  - **When** the patient opens the appointment details,
  - **Then** self-service cancellation is disabled with the message `"Online cancellation closes 2 hours before the visit. Please call clinic reception."`

```text
we wrote given when then criteria for booking rescheduling and cancellation stories
we explicitly covered the slot already taken case so two patients never double book the same time
clear timing rules for the two hour cancel cutoff make both backend checks and ui messages consistent
```
