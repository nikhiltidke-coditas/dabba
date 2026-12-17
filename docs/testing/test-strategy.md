# Test strategy

Tools and commands are filled in by spec 001 (ADR 0004).

## Layers
| Layer | What | Gate |
|---|---|---|
| Static | lint + type-check per module | no errors |
| Unit | domain services, `packages/shared` (diet, money, calendar) | pass |
| API e2e | `tests/e2e/` against a fresh DB | every step passes |
| Invariants | `tests/invariants/`: one breaking attempt per `INV-n` | every attempt refused |
| Ledger | posting balance, replay, month-end fixture | exact paise |
| Offline | rider outbox: offline queue, replay, out-of-order, conflicts | one effect per action |
| Manual | device checklist below | before a release |

## Invariant suite (to build, one row per INV)
| INV | Breaking attempt | Expected |
|---|---|---|
| INV-1 | allocate/reassign/override beyond capacity, incl. two concurrent requests | 409 `CAPACITY_EXCEEDED`, no partial writes |
| INV-2 | cook cancels with no backup | incident created, ops alerted, meal not silently dropped |
| INV-3 | peanut dish to peanut-allergic member via every assignment path | 409 `DIET_CONFLICT` |
| INV-4 | skipped/failed meal | no charge to wallet |
| INV-5 | any posting | sum of entries = 0 |
| INV-6 | skip at cutoff − 1 s and + 1 s (Asia/Kolkata) | free / late policy |
| INV-7 | cook changes price after confirmation | meal order price unchanged |
| INV-8 | replay delivery scan | one effect |
| INV-9 | box handoff | exactly one holder |
| INV-10 | late meal with timestamps | cost to the at-fault party |
| INV-11 | second trial (same phone/payment/address/device) | 409 `TRIAL_NOT_ELIGIBLE` |
| INV-12 | allocation with new cooks | reserved share honoured |

## Manual device checklist (draft)
- [ ] Rider app: airplane mode in a "basement" → complete a run → reconnect → all synced, no duplicates
- [ ] Cook and rider apps on a low-end Android phone (Q-R5)
- [ ] Customer skip/pause/redirect near the cutoff
- [ ] Diet/allergy labels visible on cook prep list and rider stop
