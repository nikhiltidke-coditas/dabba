---
name: add-endpoint
description: Adds a Dabba API endpoint end to end — SPEC.md contract row, route with role guard and ownership check, validation, domain service call, invariant checks, ledger posting if money moves, idempotency for field apps, audit, serializer, and happy + negative + invariant tests. Use when asked to add an endpoint/API route or when a new /api/... path is needed.
---

# Add an API endpoint

Read first: `.claude/rules/architecture.md`, `coding-standards.md`, `domain.md`, `testing.md`, `services/api/CLAUDE.md` (stack-specific paths and helpers are filled in by spec 001).

## 1. Contract first
- Add the row to `docs/SPEC.md` Endpoints: `| METHOD | /api/... | roles | request → response | errors |`.
- New shapes under Object shapes; new error `code`s (e.g. `CAPACITY_EXCEEDED`) under Errors.
- If a spec exists, list it in `design.md` §2. SPEC.md is lead-owned: as `backend-developer`, propose the diff.

## 2. Route
- Role guard on every route. **Ownership check** too: a subscriber only their subscriptions/members; a cook only their menus and orders; a rider only meal orders on their run (and only today).
- Validate input first → 400. Invalid state transition or invariant → 409 with `code`.
- Field-app mutations require `Idempotency-Key`; store the key with the result and return the stored result on replay (`offline-action` skill).

## 3. Service
- Business logic in the domain module's service, never in the route.
- Touches assignment → capacity + diet check in the same transaction (INV-1, INV-3; `diet-safety-check`).
- Moves money → ledger posting only (`ledger-change`).
- Writes an audit record (INV-14); emits a domain event if other modules or apps react.

## 4. Serializer
List fields explicitly. Never return addresses/phones beyond the caller's right to see them, bank details, or internal IDs of other parties.

## 5. Tests
Happy path, one validation/role negative, one ownership (IDOR) negative, and one breaking attempt per touched invariant. Replay test for idempotent routes.

## Checklist
- [ ] SPEC row and error codes
- [ ] Role + ownership guard
- [ ] Invariant checks in-transaction; ledger for money
- [ ] Idempotency (field apps, webhooks)
- [ ] Audit; serializer lists fields
- [ ] Tests: happy, negative, IDOR, invariant, replay
- [ ] Personal data? → `privacy-check`
