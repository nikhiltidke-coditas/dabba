# apps/customer — owner: `app-developer` (module: customer)

> Not scaffolded yet (spec 001). Users: subscribers and their members (office workers, students, flatmates, families).
> **Expo app shipped as a mobile web app (PWA) at launch** (ADR 0003); store builds later from the same code. Critical messages (cutoff reminder, cook changed, delivered, credits) go over WhatsApp/SMS, not only push (ADR 0008). Must open from a shared link (e.g. a cook's page) without install.

## Screens (planned)
| Screen | Spec | Notes |
|---|---|---|
| Sign-in (phone OTP) | 001 | |
| Find a cook nearby, menu, price | 002/003 | diet filters; show allergen tags |
| Subscribe, add members + diet profiles, pay | 003 | group subscription; trial (010) |
| Calendar: skip / pause / redirect | 004 | cutoff countdown; clear late-change message (INV-6) |
| Today: meal status, cook, ETA | 005 | reassignment notice (007) |
| Wallet and history | 003/006 | per-meal charges, refunds, credits |
| Report a problem, rate | 008/011 | late/wrong/missing |
| Refer a friend | 010 | |

Rules: never decide cutoff, price or diet compatibility locally; show money with the shared formatter.
