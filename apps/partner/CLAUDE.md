# apps/partner — cooks + riders, one Android app (ADR 0003)

> Not scaffolded yet (spec 001). Expo, Android only (A-R5: Android 9+, 2 GB RAM). After login the app shows **cook** or **rider** screens by role. Keep text large and copy simple; language support decided in spec 001.

## Ownership
| Folder | Owner | Contents |
|---|---|---|
| `src/shell/` | lead | Login (phone OTP), role-based navigation, API client wiring, **offline outbox + sync worker** (ADR 0006), sync-status UI, local DB |
| `src/cook/` | `app-developer` (module: cook) | Cook screens |
| `src/rider/` | `app-developer` (module: rider) | Rider screens |

Cook and rider code never import each other; both use `src/shell/` and `packages/shared/`.

## Cook screens (planned)
| Screen | Spec | Notes |
|---|---|---|
| Onboarding: kitchen address, FSSAI, PAN, bank/UPI | 001/002 | A-K6; bank details masked |
| Weekly menu + dish diet/allergen tags + attestation | 002 | untagged = unsafe (INV-3, A-D5) |
| Capacity per day, optional extra (backup) meals, prices | 002 | hard ceiling (INV-1); price changes from next cycle (A-K4) |
| Tomorrow's orders after cutoff (shopping list) | 004 | |
| Today's prep list with member constraints, mark ready | 004/005 | offline action |
| "I can't cook today" | 007 | alerts ops (A-K2) |
| Earnings, weekly payouts | 006 | |

## Rider screens (planned) — OFFLINE-FIRST
| Screen | Spec | Notes |
|---|---|---|
| Today's run (downloaded before leaving) | 005 | works fully offline |
| Pickup at kitchen: scan boxes | 005 | custody event (INV-9) |
| Drop to member, or reception handoff (photo + name) | 005 | A-R3 |
| Box returns | 005 | A-R4 |
| Sync status (saved on phone / sending / synced) | 005 | always visible |
| Report issue | 008 | timestamps for attribution (INV-10) |

Rules: every field action goes through the outbox with a client ID and device time (`offline-action` skill); addresses visible only for today's run.
