---
description: Project status — discovery questions, specs and their statuses, task progress, ADR decisions, and the recommended next command
---
1. `docs/discovery/open-questions.md`: count unanswered questions by priority; list unanswered **P0** ones with who to ask.
2. `specs/README.md` Index plus each spec's `**Status:**` line and unchecked tasks: list `NNN title — status — done/total`; for `in-progress` specs, open tasks and owners. Flag status drift between files and the Index.
3. `TASKS.md`: done/open per phase; open items no spec covers.
4. `docs/adr/README.md`: ADRs still `proposed`.
5. If app code exists, check the API health endpoint (from `services/api/CLAUDE.md`).
Output a short table and the next command: `/discovery` (new client input), `/spec` (P0s answered, nothing in flight), `/plan`, `/implement` or `/test`.
