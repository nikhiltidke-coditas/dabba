# 0001 — Spec-driven development with Claude Code
**Status:** accepted · **Date:** 2026-12-17
**Context:** Dabba has four apps, one API and many business rules that the client has not finished deciding (see `docs/discovery/open-questions.md`). We need requirements reviewable before code, parallel agents that don't collide, and traceability from a client sentence to code and test. The same approach worked on GateKeeper.
**Decision:** Client input goes through `/discovery` into `docs/discovery/`. Every change starts as `specs/NNN-title/`: `requirements.md` (EARS) → approval → `design.md` + `tasks.md` (owner per file) → approval → `/implement` → `/test` + `/review`. `docs/SPEC.md` is the current contract; `docs/SDD.md` keeps FR/NFR traceability; `docs/domain/invariants.md` holds the non-negotiable rules.
**Alternatives considered:** Tickets only (rationale and client quotes get lost); one big up-front design (the client's answers will keep changing it).
**Consequences:** More writing up front; in return, two review gates per change, clean task splits, and open questions surfaced instead of guessed. Small fixes skip straight to a PR.
