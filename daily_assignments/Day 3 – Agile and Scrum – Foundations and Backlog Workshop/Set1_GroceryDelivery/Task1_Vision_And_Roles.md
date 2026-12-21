# Set 1 – Task 1: Product Vision & Scrum Roles

## Product Vision Statement
For busy urban and semi-urban households who want fresh groceries delivered reliably without spending hours in traffic or store queues, **FreshCart** is a mobile and web grocery ordering platform that offers live inventory search, 1-hour slot checkout, and real-time delivery tracking—unlike traditional supermarket websites that lack live stock updates and doorstep ETA visibility.

---

## Scrum Roles & Anti-Patterns

| Scrum Role | Responsibilities in FreshCart | Common Anti-Pattern | Why It Hurts & How to Avoid |
| :--- | :--- | :--- | :--- |
| **Product Owner (PO)** | Owns product vision, prioritises backlog by customer value, clarifies acceptance criteria, and accepts completed increments. | **Stakeholder Proxy / Order-Taker:** Saying "yes" to every store manager's wish without prioritising or removing low-value items. | Bloats the backlog and delays core checkout features; avoid by ranking stories strictly via MoSCoW and business value. |
| **Scrum Master (SM)** | Coaches team on Scrum practices, facilitates events, removes blockers (e.g., payment gateway sandbox access), and protects sprint focus. | **Status Micromanager / Secretary:** Treating Daily Scrum as a status report to the SM and assigning tasks to developers like a traditional manager. | Kills team self-management; avoid by letting developers coordinate their own work while SM focuses on removing impediments. |
| **Developers** | Cross-functional builders (frontend, backend, QA, DevOps) who plan sprint tasks, build vertical increments, test, and maintain code quality. | **Siloed Handoffs ("Throw Over the Wall"):** Backend finishes APIs and waits days for separate QA/frontend handoff instead of collaborating daily. | Leaves half-done stories at sprint end; avoid by pairing and testing vertically within the same sprint. |

```text
we need a clear goal and ownership before building the grocery app so we wrote the product vision
each of the three scrum roles owns a distinct part of value delivery process coaching and building
spotting one anti pattern per role early helps the team avoid micromanagement bloated backlogs and silos
```
