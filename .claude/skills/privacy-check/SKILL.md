---
name: privacy-check
description: DPDP Act oriented privacy review for any Dabba change touching personal data — phone, name, home/office address, delivery location, allergy/diet data, bank/UPI details, delivery photos — checking minimisation, access by role and ownership, rider address scoping, logs, exports, retention and consent. Reports PASS/FAIL per item with file:line. Use when a change adds or exposes personal fields, touches addresses, diet profiles, payouts, exports, logging or photos.
---

# Privacy check (DPDP Act)

Baseline: `.claude/rules/privacy.md`, `SECURITY.md` (data table). Scope: the diff plus the code paths it reaches. Read-only unless asked to fix.

## Checklist — PASS / FAIL / N/A with file:line
1. **Minimisation:** every new personal field is needed for the stated purpose.
2. **Access:** routes returning personal data have a role guard **and** an ownership check (subscriber ↔ own members; cook ↔ own day's meal constraints, no customer phone unless the spec says so; rider ↔ today's run only).
3. **Diet/allergy data:** only shown as constraints to the assigned cook and on box labels; not in analytics or broad exports.
4. **Addresses:** hidden from riders after the run closes; not in notifications sent to other parties.
5. **Bank/UPI:** encrypted at rest, finance role only, masked (last 4) in UI and logs.
6. **Logs:** `grep` new log statements for phone, address, diet, bank fields → none.
7. **Exports/reports:** columns justified; finance exports contain IDs and amounts, not addresses or diet.
8. **Retention:** new stored data (esp. delivery photos) has a retention rule or an open task.
9. **Consent:** new purposes are covered by sign-up consent text.
10. **Test data:** synthetic only; no pilot data committed.

Output `| # | Item | Result | Evidence | Fix |` and a verdict **PASS**/**FAIL**.
