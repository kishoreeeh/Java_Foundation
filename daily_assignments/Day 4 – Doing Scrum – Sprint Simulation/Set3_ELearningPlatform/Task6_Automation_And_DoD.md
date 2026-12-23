# Set 3 – Task 6: How Automation Supports the Definition of Done (DoD)

Automation makes the **Definition of Done (DoD)** fast, repeatable, and objective rather than relying on manual memory at the end of a sprint:

1. **Automated Unit & Integration Tests (`JUnit` / API tests):**
   - Verify core business rules (e.g., quiz scoring, video progress percentage, certificate eligibility) on every commit in seconds.
   - Catch regressions immediately when mid-sprint changes happen, protecting existing working stories.
2. **Automated Linting & Static Analysis (`Checkstyle` / `SpotBugs` / `ESLint`):**
   - Enforce consistent formatting, naming, and null-safety rules before human peer review so reviewers focus on logic instead of style nitpicks.
3. **CI/CD Build Pipeline (Build -> Test -> Scan -> Deploy to Staging):**
   - Acts as an automated quality gate: a Pull Request cannot merge to `main` if compilation fails, test coverage drops, or lint errors exist.
   - Ensures every increment deployed to staging is always potentially releasable at the Sprint Review.

```text
automation enforces our definition of done automatically on every code commit without manual guesswork
unit tests catch regressions linting keeps style clean and the pipeline blocks broken merges
this keeps our increment always ready for staging demo and product owner acceptance
```
