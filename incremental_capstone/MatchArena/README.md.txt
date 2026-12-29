# Incremental Capstone Projects

This folder contains incremental capstone project work as part of the Java Foundation training program.

## Projects

### 1. MatchArena
A MySQL 8 database design and implementation for a gaming matchmaking and leaderboard system (`MatchArenaDB`).

* **Location:** `MatchArena/`
* **Sprint 1 (Database):**
  * `sql/01_ddl.sql` — Schema creation with 6 entities (`Player`, `MatchmakingQueue`, `Matche`, `MatchParticipant`, `MatchResult`, `LeaderboardEntry`), PK/FK/UNIQUE/DEFAULT constraints, and composite index on `MatchmakingQueue(Region, Status)`.
  * `sql/02_sample_data.sql` — Seed data for all tables.
  * `sql/03_verification.sql` — Row counts, index inspection, join verification, and constraint tests.
  * `screenshots/` — ER diagram and query execution screenshots.
  * `README.md` — Setup and run instructions for MatchArena Sprint 1.

## How to Run
Navigate to the specific project folder (e.g., `MatchArena/`) and follow its `README.md` instructions.