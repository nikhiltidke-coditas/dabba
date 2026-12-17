# Architecture rules

- **Contract first.** `docs/SPEC.md` is the source of truth for endpoints, fields, roles, events and shapes. Change it (via `/plan` and the `architect` agent) before code.
- **Module ownership.** One owner per file (module table in `CLAUDE.md`). Parallel agents never edit the same file; `packages/shared/` and `docs/SPEC.md` are changed by the lead before agents start.
- **Business rules live on the server.** Capacity, diet safety, cutoff, pricing, eligibility and money are decided in `services/api/`. Apps may pre-check for UX using `packages/shared/`, but the server re-checks and is authoritative.
- **One shared rule set.** Diet compatibility, money formatting/rounding and the working-day calendar are written once in `packages/shared/` and imported by API and apps. Never copy them.
- **Domain modules, not layers.** The API is split by domain (identity, catalog, subscriptions, scheduling, allocation, delivery, incidents, ledger, notifications, audit). A module reaches another only through its public service functions, never its tables.
- **Ledger is the only writer of money.** No module updates a balance directly; it asks the ledger to post a transaction (ADR 0005).
- **Field apps are offline-first.** Rider (and cook "ready" actions) go through a local outbox with idempotency keys (ADR 0006). Never assume a request succeeded because it was sent.
- **Jobs are idempotent and re-runnable.** Cutoff, reassignment, payout and alert jobs can run twice for the same day without double effects.
- **Invariants.** A design that touches an `INV-n` in `docs/domain/invariants.md` says how it is enforced and tested.
- **Decisions.** Record dependency, architecture, storage or vendor choices as an ADR (`write-adr` skill).
