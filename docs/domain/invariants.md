# Domain invariants

**Status:** draft (from discovery call #1) · **Updated:** 2026-12-17

These are the rules the business cannot break. Every spec's design must say which invariants it touches and how it keeps them, and the `domain-auditor` agent checks every change against this list. IDs are permanent; never renumber. Items marked ⚠ depend on an open question in [../discovery/open-questions.md](../discovery/open-questions.md); the MVP uses the matching assumption in [../discovery/mvp-assumptions.md](../discovery/mvp-assumptions.md) (e.g. Q-C2 → A-C2).

| ID | Invariant | Source | Enforced where (planned) |
|---|---|---|---|
| INV-1 | **Capacity.** A cook is never allocated more meals for a day than the capacity they declared for that day. Not by allocation, not by reassignment, not by ops override. | C2 ("bilkul nahi") | DB constraint + allocation service; ops override cannot bypass |
| INV-2 | **Guaranteed lunch.** Every active subscriber member who has not skipped/paused gets a meal on every working day. A cook cancellation triggers reassignment; a meal that still cannot be served is an incident with compensation. | R7, C3 | Reassignment engine + ops alert |
| INV-3 | **Diet safety.** A meal is never assigned to a member whose allergens or diet (e.g. Jain) conflict with the dish. Allergen conflict is a hard block, also during reassignment and ops overrides. | R5 | Shared `diet` rules in `packages/shared`, checked server-side at every assignment |
| INV-4 | **Pay for what you get.** A customer is charged only for meals delivered. Advance money is a liability (wallet), not revenue, until a meal is delivered. ⚠ Q-C2 late-skip fee, Q-C3 unused meals | R4 | Ledger posting rules (ADR 0005, 0007) |
| INV-5 | **Books balance.** Every money movement is a balanced, append-only, double-entry ledger transaction in integer paise. Month-end trial balance and gateway/bank reconciliation have zero unexplained difference. | F1 | Ledger module; `ledger-change` skill |
| INV-6 | **Changes before cutoff always apply.** A skip/pause/redirect made before the cutoff is never lost. After the cutoff, the late-change policy applies and the customer is told the outcome. ⚠ Q-C1, Q-C2 | R2, R3 | Order materialisation at cutoff |
| INV-7 | **Price snapshot.** The price of a meal is fixed when the meal order is created; a cook's later price change never changes it. ⚠ Q-K4 | C5, T4 | Meal order stores price + commission |
| INV-8 | **Idempotent field actions.** Every rider/cook action (picked up, delivered, box returned, ready) carries a client-generated ID and device timestamp; replaying it never duplicates an effect. | D4 | Offline outbox (ADR 0006); `offline-action` skill |
| INV-9 | **Box custody.** Every steel box has exactly one current holder (warehouse, cook, rider, customer, lost). Every handoff is recorded. ⚠ Q-R2 | D2 | Box ledger (custody events) |
| INV-10 | **Fault-based cost.** Compensation cost is charged to the party at fault, decided from recorded event timestamps against the written attribution policy; if unattributable, Dabba absorbs it. ⚠ Q-G3, Q-G4 | R10, D5 | Incident module + ledger |
| INV-11 | **One trial per person.** A free trial is granted at most once per person, matched on phone, payment instrument, address and device. ⚠ Q-G1 | R8 | Trial eligibility check |
| INV-12 | **New-cook exposure.** Allocation reserves a share of demand for new cooks for a defined period, regardless of rating. ⚠ Q-G5 | C6 | Allocation service |
| INV-13 | **Cook owns price and menu.** Only the cook (or ops on the cook's documented request, audited) changes their menu, price or capacity. | C1, C5 | Role guard + audit |
| INV-14 | **Audit.** Every state change on money, capacity, assignment, compensation or diet data writes an audit record (who, when, before/after). | F1, O1 | Audit log |

## How to use this file
- `/spec`: list the invariants the feature touches in `requirements.md` §6.
- `/plan`: `design.md` §7 says how each touched invariant is enforced and tested.
- `/review`: `domain-auditor` reports any change that could violate one, with file:line.
- A new invariant is added only with the client's agreement, and gets the next `INV-n`.
