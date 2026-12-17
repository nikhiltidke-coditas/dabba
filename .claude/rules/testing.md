# Testing rules

Tooling is chosen in spec 001 (ADR 0004). These rules apply regardless.

- A task is done only when lint, type-check, unit tests and the API e2e suite pass on a fresh database.
- **Invariants are tested at the API level.** Every `INV-n` a change touches has at least one test that tries to break it (overbook a cook, assign a peanut dish to a peanut-allergic member, skip after cutoff, replay a delivery scan, post an unbalanced transaction) and asserts the refusal.
- New endpoints get a happy path plus at least one negative case (validation, wrong role, or invariant).
- **Time is injected.** Cutoff, working-day and payout logic take a clock; tests set the time, they never sleep.
- **Money tests assert exact paise** and that every transaction balances; month-end reconciliation has a fixture test.
- **Offline tests** for field apps: queue actions offline, replay twice, assert one effect.
- Tests create their own data and use synthetic people only.
- Report results as PASS/FAIL with evidence. Never claim a pass you didn't run.
