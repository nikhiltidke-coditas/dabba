# Dabba — Software Design Document

| | |
|---|---|
| **System** | Dabba — home-cooked lunch subscriptions |
| **Version** | 0.1 (setup; no specs approved) |
| **Updated** | 2026-12-17 |
| **Owner** | `architect` agent, approved by the lead |
| **Status** | Living document; each section says what is true now and links the spec/ADR that made it so |

## 1. Introduction
Purpose, scope and references. Scope: see `PLAN.md`. Discovery: `docs/discovery/`. Contract: `docs/SPEC.md`. Glossary: `docs/domain/glossary.md`.

## 2. Context
Actors: subscriber, member, cook, rider, ops, finance, admin. External systems: Razorpay (A-F1), WhatsApp/SMS provider (ADR 0008), push, maps/geocoding, bank payouts, accounting export (Q-F2).

## 3. Requirements traceability
### 3.1 Functional
| FR | Requirement | Spec | Main code | Verified by |
|---|---|---|---|---|

### 3.2 Non-functional (draft from discovery)
| NFR | Requirement | Target (to confirm) | Source |
|---|---|---|---|
| NFR-1 | Launch scale | 2,000 subscribers, 50 cooks, one city; designed for 5,000 / 100 (A-S1) | S1 |
| NFR-2 | Cutoff job completes and notifies cooks | before cooks shop (time per Q-C1) | R3, C1 |
| NFR-3 | Rider actions work with no network | 100% of run actions recordable offline; sync on reconnect | D4 |
| NFR-4 | Month-end reconciliation | zero unexplained paise | F1 |
| NFR-5 | Ops learns of a likely-late or unserved meal | before the delivery window starts | O1 |
| NFR-6 | Low-end Android support for the partner app | Android 9+, 2 GB RAM (A-R5) | Q-R5 |
| NFR-7 | Personal data per DPDP Act | see §8 | — |

## 4. Architecture
See `PLAN.md` diagram and ADR 0003/0004. Detailed by spec 001.

## 5. Data
Entities (draft): subscriber, member, diet profile, cook, menu, dish, cook day (capacity), subscription, schedule change (skip/pause/redirect), meal order, run, stop, box, custody event, incident, ledger account, ledger transaction/entry, payout, rating, trial grant, referral, audit record. Lifecycles: `docs/domain/lifecycles.md`.

### 5.5 Data classification
| Class | Examples |
|---|---|
| Public | menus, cook display name, prices |
| Personal | name, phone, addresses |
| Sensitive | allergies, diet |
| Financial | bank/UPI, ledger, payouts |

## 6. Interfaces
`docs/SPEC.md`.

## 7. Security
### 7.2 Threats (STRIDE) — added by specs

## 8. Privacy
`.claude/rules/privacy.md`.

## 9. Invariants
`docs/domain/invariants.md` (INV-1 … INV-14).

## 10. Testing
`docs/testing/test-strategy.md`.

## 11. Operations
### 11.2 Configuration — added by specs

## 12. Risks
| Risk | Mitigation |
|---|---|
| Client decisions still open (cutoff, refunds, price changes) | Assumptions as configurable settings; P0 questions before spec 001 |
| Capacity vs guarantee with few cooks | Backup-cook capacity model in spec 007; confirm cook count (Q-S1) |
| Offline sync bugs cause double charges/credits | Idempotency everywhere (ADR 0006), replay tests |

## 13. Decision log
`docs/adr/README.md`.
