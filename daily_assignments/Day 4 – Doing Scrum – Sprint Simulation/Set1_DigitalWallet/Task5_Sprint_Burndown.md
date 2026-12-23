# Set 1 – Task 5: 10-Day Sprint Burndown Chart & Trend Interpretation

**Starting Commitment:** `22` points (re-baselined to `21` points on Day 4 after swapping 6 pts out for 5 pts `DW-109`).

## Completed Points Table (10-Day Sprint)

| Sprint Day | Ideal Remaining (pts) | Points Completed Today | Scope Change | Actual Remaining (pts) |
| :---: | :---: | :---: | :---: | :---: |
| **Day 0 (Start)** | 22.0 | 0 | 0 | 22 |
| **Day 1** | 19.8 | 0 | 0 | 22 |
| **Day 2** | 17.6 | 0 | 0 | 22 |
| **Day 3** | 15.4 | 3 (`DW-103`) | 0 | 19 |
| **Day 4** | 13.2 | 0 | -1 *(swap -6 / +5)* | 18 |
| **Day 5** | 11.0 | 5 (`DW-101`) | 0 | 13 |
| **Day 6** | 8.8 | 3 (`DW-104`) | 0 | 10 |
| **Day 7** | 6.6 | 0 | 0 | 10 |
| **Day 8** | 4.4 | 5 (`DW-102`) | 0 | 5 |
| **Day 9** | 2.2 | 0 | 0 | 5 |
| **Day 10 (End)** | 0.0 | 5 (`DW-109`) | 0 | **0** |

## Burndown Chart (ASCII)

```text
Pts |
 22 | *  *  *
 19 |          *
 18 |             *
 13 |                *
 10 |                   *  *
  5 |                         *  *
  0 |                               *
    +----------------------------------
     D0 D1 D2 D3 D4 D5 D6 D7 D8 D9 D10
```

## Trend Interpretation
- **Days 1–2 (Flat line at 22):** Normal early-sprint ramp-up while stories are in development and code review (no story reaches Done yet).
- **Days 3–6 (Steady drop 22 -> 10):** First stories finish (`DW-103`, `DW-101`, `DW-104`) and the Day 4 scope swap keeps remaining work aligned near the ideal line.
- **Days 7–10 (Stair-step finish to 0):** Larger 5-point stories (`DW-102`, `DW-109`) complete in pairs after QA verification, finishing the sprint at **0 remaining points**.

```text
we tracked completed story points across all 10 sprint days against the ideal remaining line
the flat start on days 1 and 2 reflects coding in progress before stories pass qa to become done
because we swapped scope cleanly on day 4 the burndown recovered and reached zero on day 10
```
