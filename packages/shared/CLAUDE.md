# packages/shared — owner: lead (designed with `architect`)

> Not scaffolded yet. Changed only by the lead, before feature agents start (see `/implement`).

Code used by the API **and** the apps, written once:
| Area | Contents | Why shared |
|---|---|---|
| `contract` | Types for SPEC.md shapes, error codes, API client | Apps and API built independently against one contract |
| `money` | paise type, rounding rule, `₹` formatter | INV-5; no hand formatting |
| `diet` | allergen/diet vocabulary, `isCompatible(dish, member)` | INV-3; same answer in app preview and server |
| `calendar` | working days, holidays, cutoff for a `service_date` in `Asia/Kolkata` | INV-6 |
| `lifecycles` | state enums and allowed transitions | `docs/domain/lifecycles.md` |

Rules: pure functions, no I/O, 100% unit-tested, no app or server dependencies.
