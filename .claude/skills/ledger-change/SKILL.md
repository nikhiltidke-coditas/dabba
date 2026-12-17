---
name: ledger-change
description: Adds or changes how money moves in Dabba — subscription payments, wallet holds, meal delivery charges, commission, late-skip fees, compensation credits, refunds, cook/rider payouts, box deposits or manual adjustments — as balanced double-entry postings in integer paise, with idempotency on external references and reconciliation tests. Use for any change that creates, moves, refunds or reports money.
---

# Ledger change

Read: `.claude/rules/money.md`, `docs/adr/0005-double-entry-ledger-in-paise.md`, `docs/adr/0007-meal-order-is-the-billing-unit.md`, `docs/domain/invariants.md` (INV-4, 5, 7, 10).

## Chart of accounts (draft — finalised in spec 003/006)
| Account | Type | Per |
|---|---|---|
| `gateway_clearing` | asset | — (money at the payment gateway, not yet settled) |
| `bank` | asset | — |
| `subscriber_wallet` | liability | subscriber |
| `cook_payable` | liability | cook |
| `rider_payable` | liability | rider (if paid per run) |
| `commission_revenue` | revenue | — |
| `late_skip_expense` | expense | — (Dabba pays the cook for free late skips, A-C2) |
| `backup_price_diff_expense` | expense | — (backup cook pricier than snapshot, A-K3) |
| `trial_expense` | expense | — (trial meals, A-G1) |
| `lost_box_expense` | expense | — (A-R2) |
| `compensation_expense` | expense | — (when Dabba is at fault) |
| `refunds_payable` | liability | subscriber |

## Steps
1. **Write the posting table** in the spec's `design.md` (money section): event → entries (account, debit/credit, amount formula in paise) → external reference. Example, meal delivered (price P, commission C):
   | Account | Dr | Cr |
   |---|---|---|
   | subscriber_wallet (subscriber) | P | |
   | cook_payable (cook) | | P − C |
   | commission_revenue | | C |
2. **Idempotency:** every posting has a unique `source` (`meal_order:<id>:delivered`, `gateway:<payment_id>`); posting the same source twice is a no-op.
3. **Reversal, not edit:** corrections post a reversing transaction linked to the original.
4. **Fault cost (INV-10):** compensation debits the at-fault party's payable (cook/rider) or `compensation_expense` (Dabba), never silently.
5. **Rounding** with the shared money helper, per meal order.
6. **Reports:** if the change affects month-end, update the reconciliation report spec (wallet liability roll-forward, payouts vs bank, gateway settlement vs clearing).

## Tests (required)
- Each new posting balances (sum = 0) and moves exactly the expected paise per account.
- Replay the same source → no new entries.
- Month-end fixture: opening wallet + payments − delivered − refunds = closing wallet, to the paise.

## Checklist
- [ ] Posting table in design; accounts exist
- [ ] Integer paise; shared rounding
- [ ] Idempotent on source; reversals linked
- [ ] Fault attribution respected
- [ ] Tests: balance, replay, reconciliation fixture
- [ ] Finance (Shatakshi) reviewed the posting table
