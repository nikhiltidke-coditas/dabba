# NNN — <Feature title>: Tasks

**Status:** draft · **Spec:** NNN · **Updated:** YYYY-MM-DD
**Design:** [design.md](design.md) · **Requirements:** [requirements.md](requirements.md)

Rules:
- One owner per task and per file. Owners: `lead`, `architect`, `backend-developer`, `app-developer:customer`, `app-developer:cook`, `app-developer:rider`, `app-developer:ops`, `test-engineer`.
- `lead` tasks (shared package, SPEC types, app shells incl. `apps/partner/src/shell/`) come first.
- Tick `[x]` only after the task's verification passes.

## Tasks

### 0. Shared foundation — owner: `lead`
- [ ] **T0.1** <task>
  - Files: `packages/shared/…`
  - Satisfies: AC-n.m
  - Verify: …

### 1. API — owner: `backend-developer`
- [ ] **T1.1** <task>
  - Files: `services/api/…`
  - Satisfies: AC-n.m · INV-n
  - Verify: happy + negative + invariant test

### 2. Customer app — owner: `app-developer:customer`
- [ ] **T2.1** …

### 3. Partner app, cook screens (`apps/partner/src/cook/`) — owner: `app-developer:cook`
- [ ] **T3.1** …

### 4. Partner app, rider screens (`apps/partner/src/rider/`) — owner: `app-developer:rider`
- [ ] **T4.1** …

### 5. Ops console — owner: `app-developer:ops`
- [ ] **T5.1** …

### 6. Verification — owner: `test-engineer`
- [ ] **T6.1** e2e steps for every AC marked e2e; one breaking test per touched INV
  - Files: `tests/…`, `docs/testing/test-strategy.md`

### 7. Review and close — owner: `lead`
- [ ] **T7.1** `/review`: code-reviewer no blocking findings; domain-auditor PASS
- [ ] **T7.2** SPEC.md, SDD §3 and ADRs match what was built
- [ ] **T7.3** Roll up into `TASKS.md`; status `done`

## Progress
| Owner | Done / total |
|---|---|
| lead | 0 / n |
