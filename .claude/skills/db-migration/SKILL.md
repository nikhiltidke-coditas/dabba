---
name: db-migration
description: Makes a Dabba schema change through forward-only migrations — next-numbered migration file, constraints that enforce invariants, SPEC data-model update, serializer/seed changes, and a test on a fresh and a copied database. Use when asked to add a table/column/index/constraint, change the schema, or write a migration.
---

# Database migration

Tooling (migration runner, file location) is fixed by spec 001 / ADR 0004 and recorded in `services/api/CLAUDE.md`. These rules apply regardless.

## Rules
- **Forward-only.** Never edit a merged migration; fix with a new one. Additive first (nullable or defaulted columns); renames/drops go new column → backfill → switch code → drop later.
- **Money columns:** `*_paise` integer (bigint), `NOT NULL`, never float/decimal-as-float. Ledger tables are append-only (no UPDATE/DELETE grants for the app role if the DB supports it).
- **Enforce invariants in the schema where possible:**
  - capacity: `CHECK (allocated <= capacity)` on the cook-day row, updated in the assignment transaction (INV-1);
  - one meal order per member per `service_date` (`UNIQUE`);
  - idempotency keys `UNIQUE` (INV-8);
  - one current holder per box (INV-9);
  - balanced ledger transactions (deferred constraint or check in the posting function) (INV-5).
- `service_date` is a `DATE`; timestamps are UTC with time zone.
- State columns are text enums documented in `docs/domain/lifecycles.md`.
- New personal or diet columns → `privacy-check`.

## Steps
1. Update `docs/SPEC.md` Data model (+ `design.md` §3).
2. Write the next migration file.
3. Update serializers and seed (synthetic data only).
4. Run the migration on a fresh DB and on a copy of a populated DB; run it twice (second run is a no-op).
5. Run the e2e and invariant tests.
