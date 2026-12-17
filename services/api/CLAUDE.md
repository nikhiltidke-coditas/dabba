# services/api — API and jobs — owner: `backend-developer`

> Not scaffolded yet. Spec 001 fills in stack, layout and commands (ADR 0004).

## Domain modules (planned)
| Module | Owns | Key invariants |
|---|---|---|
| identity | users, roles, OTP login, sessions | — |
| catalog | cooks, kitchens, menus, dishes + diet tags, cook days (capacity), prices | INV-1, INV-3, INV-13 |
| subscriptions | subscriptions, members, diet profiles, trials, referrals | INV-3, INV-11 |
| scheduling | working-day calendar, skip/pause/redirect, cutoff job, meal orders | INV-6, INV-7 |
| allocation | allocation, reassignment on cook cancel, new-cook exposure | INV-1, INV-2, INV-3, INV-12 |
| delivery | runs, stops, pickup/drop/reception handoff, boxes + custody, offline action intake | INV-8, INV-9 |
| incidents | late/wrong/missing, attribution, compensation | INV-2, INV-10 |
| ledger | accounts, transactions, wallet, commission, payouts, reconciliation, gateway webhooks | INV-4, INV-5 |
| notifications | push, WhatsApp/SMS, ops alerts | — |
| audit | audit records | INV-14 |

Modules talk through each other's service functions, never each other's tables.

## Jobs (planned, all idempotent, clock injected, `Asia/Kolkata`)
cutoff (create meal orders) · capacity/guarantee check · reassignment · run planning · late-delivery watcher (ops alerts) · box overdue · weekly payout draft · month-end reconciliation.

## Rules
`.claude/rules/*.md`. Skills: `add-endpoint`, `db-migration`, `ledger-change`, `diet-safety-check`, `offline-action`, `privacy-check`.

## Commands
_Added by spec 001._
