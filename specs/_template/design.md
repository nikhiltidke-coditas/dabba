# NNN — <Feature title>: Design

**Status:** draft · **Spec:** NNN · **Updated:** YYYY-MM-DD
**Requirements:** [requirements.md](requirements.md)

## 1. Overview
Approach, and which modules change (api, shared, customer, cook, rider, ops, infra, CI, docs).

## 2. Contract changes (`docs/SPEC.md`)
```diff
+| POST | /api/... | role | request → response | errors (code) |
```
Object shapes, events, error codes.

## 3. Data model and migration
Tables/columns (money as `*_paise`), constraints that enforce invariants, migration, backfill, PII class and retention per column.

## 4. Domain logic and jobs
Services, state transitions (`docs/domain/lifecycles.md`), jobs (schedule in `Asia/Kolkata`, idempotency), domain events, audit actions.

## 5. Money postings
| Event | Account | Dr (paise) | Cr (paise) | Source (idempotency) |
|---|---|---|---|---|
Or "No money movement".

## 6. Invariant enforcement
| INV | Enforced by (constraint / lock / shared check) | Breaking test |
|---|---|---|

## 7. Apps
Per app: screens, states (loading, error, empty, offline), copy, small-phone layout. Offline behaviour and conflict rules for field actions. **Shared changes** in `packages/shared/` the lead makes first.

## 8. Security, privacy, operations
STRIDE rows; role + ownership guards; personal data handling; new settings/env vars; alerts for ops; rollback notes.

## 9. Decisions
| ADR | Title | Status |
|---|---|---|

## 10. Test plan
| AC / INV | How verified | Where |
|---|---|---|

## 11. Alternatives considered

## 12. Approval
- [ ] Design approved by the user (date, name)
- [ ] domain-auditor verdict: PASS (date)
