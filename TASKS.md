# Tasks

Legend: `[x]` done · `[ ]` todo · **owner** = agent in `.claude/agents/` (or `lead`, `user`, `client`)

## Phase 0 — Setup and discovery 🔄

### Repo scaffold — owner: lead
- [x] Folder layout for 4 apps, API, shared package, infra, docs, specs
- [x] CLAUDE.md (root and per module), PLAN.md, TASKS.md, README, CONTRIBUTING, SECURITY
- [x] `.claude/` agents, commands (incl. `/discovery`), rules, skills, settings
- [x] Spec templates and `specs/README.md`; ADR template and index
- [x] `.github/` PR template, issue templates, CODEOWNERS, docs CI, dependabot (actions only)
- [x] `scripts/check-docs.sh`
- [x] GitHub repo created and pushed; `main` protected (PR + `check-docs` + `gitleaks`, up to date, linear, squash-only, no force push, admins included) — user/lead
- [x] CODEOWNERS and SECURITY.md owner set to @nikhiltidke-coditas — lead

### Discovery — owner: architect / lead
- [x] Notes and ASR corrections from call #1 (`docs/discovery/2026-12-17-discovery-call.md`)
- [x] Open questions list, prioritised (`docs/discovery/open-questions.md`)
- [x] Domain invariants, glossary, lifecycles (draft)
- [x] MVP assumptions for all 45 questions (`docs/discovery/mvp-assumptions.md`) — lead
- [ ] Client confirms the ⚠ Risk assumptions first (A-C2, A-C3, A-C4, A-K7, A-D2, A-D3, A-D5, A-F1, A-S2) — client
- [ ] Follow-up call: confirm or change the remaining assumptions — client
- [ ] Get pilot data sample (anonymised) for reconciliation tests (Q-F4) — client

### Decisions — owner: lead + user
- [x] ADR 0003 accepted: three app codebases (customer web-first, partner cook+rider, ops) — user
- [x] ADR 0004 accepted: TypeScript, Expo, React, Node, PostgreSQL, Razorpay — user
- [ ] ADR 0008 (WhatsApp/SMS for critical messages): pick provider in spec 001 design
- [x] Cloud: AWS Mumbai assumed (A-P1); hosting ADR in spec 001 design
- [ ] Accept / change ADR 0005 (ledger), 0006 (offline rider), 0007 (meal order as billing unit)
- [ ] Payment gateway: Razorpay assumed (A-F1) → ADR when confirmed

### Next
- [x] `/spec foundation` → spec 001 requirements approved (19 FRs, 119 ACs) — user
- [ ] `/plan specs/001-foundation` → design + tasks 🔄

## Phase 1–3
Specs 001–011 are listed in `PLAN.md`. Each gets a heading here when `/plan` approves it.
