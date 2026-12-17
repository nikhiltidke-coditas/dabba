# Dabba — Claude Code project guide

Home-cooked lunch subscriptions. Home cooks publish a weekly menu and capacity; office workers and students subscribe monthly (prepaid) and can skip, pause or redirect days; riders collect from several kitchens and deliver in returnable steel boxes before lunch; ops and finance run the day and close the books. Dabba earns a commission per meal.

> **Phase 0: setup only.** No application code exists yet. Layout and stack are accepted (ADR 0003, 0004); details are settled in spec 001. Do not scaffold app code until spec 001's design is approved.

## Read first
- `docs/discovery/`: what the client said (call notes), the **open questions**, and the **MVP assumptions** (`mvp-assumptions.md`, `A-…` IDs) we build on until the client confirms. Never invent a value that isn't there; assumptions are settings, not constants.
- `docs/domain/invariants.md`: **the rules the business cannot break** (`INV-n`). Every design states which ones it touches.
- `docs/domain/glossary.md` (use these words in code and UI) · `docs/domain/lifecycles.md` (state machines) · `docs/process-glossary.md` (FR, NFR, AC, ADR, INV… explained).
- `docs/SPEC.md`: the API and data contract as it is today (empty until spec 001). Apps and API are built against it independently.
- `specs/`: change proposals, `specs/NNN-title/` with `requirements.md` → `design.md` → `tasks.md` (see `specs/README.md`).
- `docs/SDD.md`: system design and FR/NFR traceability · `docs/adr/`: decisions.
- `PLAN.md`: roadmap (specs per phase) · `TASKS.md`: roll-up of spec progress.
- `.claude/rules/`: architecture, coding standards, money, domain, privacy, testing and git rules. Follow them.
- `CONTRIBUTING.md`: GitHub Flow. **Never commit to `main`**.

## Modules (planned — ADR 0003: three app codebases)
| Module | Path | Guide | Owner agent |
|---|---|---|---|
| API + jobs | `services/api/` | `services/api/CLAUDE.md` | `backend-developer` |
| Shared contracts, money, diet rules | `packages/shared/` | `packages/shared/CLAUDE.md` | lead (designed with `architect`) |
| Customer app (Expo, web/PWA first) | `apps/customer/` | `apps/customer/CLAUDE.md` | `app-developer` (module: customer) |
| Partner app shell (Expo, Android; auth, role nav, offline outbox) | `apps/partner/src/shell/` | `apps/partner/CLAUDE.md` | lead |
| Partner app — cook screens | `apps/partner/src/cook/` | `apps/partner/CLAUDE.md` | `app-developer` (module: cook) |
| Partner app — rider screens (offline-first) | `apps/partner/src/rider/` | `apps/partner/CLAUDE.md` | `app-developer` (module: rider) |
| Ops + finance console | `apps/ops/` | `apps/ops/CLAUDE.md` | `app-developer` (module: ops) |
| Tests (API e2e, contract) | `tests/` (created by spec 001) | `docs/testing/test-strategy.md` | `test-engineer` |
| Infrastructure | `infra/` | `infra/README.md` | lead |
| CI/CD | `.github/` | `CONTRIBUTING.md` | lead |
| Claude tooling | `.claude/` | this file | lead |
| Discovery, domain, design docs | `docs/`, `specs/` | `specs/README.md` | `architect` |

Agents edit only their own module. `packages/shared/`, `apps/partner/src/shell/` and `docs/SPEC.md` are changed by the lead only, before feature agents start.

## Claude workflow (spec-driven)
| Step | Command | Agent(s) |
|---|---|---|
| Turn a client call/transcript into notes + open questions | `/discovery <file or paste>` | `architect` |
| Requirements for a feature | `/spec <feature>` | `architect` |
| Design + task split | `/plan specs/NNN-…` | `architect` |
| Build in parallel | `/implement specs/NNN-…` | `backend-developer` + `app-developer` ×N |
| Verify | `/test` | `test-engineer` |
| Review (code + invariants) | `/review` | `code-reviewer` + `domain-auditor` (read-only) |
| Where are we? | `/status` | — |

Each step stops for approval before the next.

**Skills** (`.claude/skills/`): `write-adr`, `add-endpoint`, `db-migration`, `ledger-change`, `diet-safety-check`, `offline-action`, `privacy-check`.

## Commands
None yet. They are added here by spec 001 once ADR 0004 (stack) is accepted. Available now:
```bash
bash scripts/check-docs.sh     # spec headers/index agree, ADR index complete, no broken relative links
```

## Conventions (stack-independent)
- **Money:** integer paise only, never floats; every movement is a balanced ledger transaction (`.claude/rules/money.md`, ADR 0005).
- **Time:** store UTC ISO-8601; business days, cutoffs and delivery windows are computed in `Asia/Kolkata`.
- **Diet safety, capacity, guarantee:** see `.claude/rules/domain.md`. They are server-side checks, never UI-only.
- **Rider/cook actions** are idempotent with a client-generated ID (ADR 0006).
- **Personal data:** addresses, phone numbers, allergy/diet data (health-adjacent), bank/UPI details. See `.claude/rules/privacy.md` (DPDP Act).
- No new dependency without an ADR.

## Definition of done
1. Matches `docs/SPEC.md` (or the spec was updated in the same change).
2. Touched invariants are listed in the design and covered by tests; `domain-auditor` has no blocking finding.
3. Lint, type-check, unit and e2e tests pass (commands defined by spec 001); CI is green.
4. Money changes pass the `ledger-change` checklist; diet changes pass `diet-safety-check`; personal-data changes pass `privacy-check`.
5. Merged to `main` via a reviewed PR (squash, Conventional Commit title).
6. The spec's `tasks.md` is ticked, its status set, and `TASKS.md` rolled up.

## Status
Phase 0 (repo setup and discovery) — see `TASKS.md`. All open questions have MVP assumptions (`docs/discovery/mvp-assumptions.md`); the ⚠ Risk ones still need client confirmation. Next: accept ADR 0003/0004, then `/spec foundation`.
