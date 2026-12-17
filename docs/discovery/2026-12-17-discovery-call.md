# Discovery call #1 — Dabba

**Date:** 2026-12-17 · **Source:** auto-generated call transcript (ASR) · **Status:** call ended early (Aniruddha dropped; Shatakshi had another call). A follow-up call is needed.
**Prepared by:** FDE · **Next:** answer [open-questions.md](open-questions.md), then `/spec` for spec 001.

## People
| Name | Role (inferred) | Cares about |
|---|---|---|
| Aniruddha | Founder / product owner | Customer promise, "pay only for what you get", fairness, growth (trial, referrals) |
| Rahul | Operations lead (+2 people) | Cook capacity, cook dropouts, knowing about problems before customers call |
| Mitul | Delivery / logistics | Multi-kitchen pickup, steel boxes, reception-only offices, no network in basements |
| Shatakshi | Finance | Month-end books tally "every rupee": advances, refunds, cook payouts |
| Vandith | Interviewer (our side) | — |

## Transcript corrections (ASR errors)
The transcript is machine-generated. We read these words as follows (confirm the ones marked ⚠):
| Transcript says | Means |
|---|---|
| home books | home **cooks** |
| the bar / Dabba | product name **Dabba** |
| near buy | nearby |
| paws | pause |
| energies | **allergies** (e.g. peanut) |
| jane | **Jain** diet (no onion, no garlic, usually no root vegetables ⚠) |
| launch | lunch |
| writers | riders |
| permission | **commission** |
| bare the cost | bear the cost |
| what's up groups | WhatsApp groups |
| re funds | refunds |
| fifteen cooks … "fifty" | ⚠ conflicting: 15 or 50 cooks at launch (see Q-S1) |

## What the business is
A two-sided marketplace for home-cooked lunch. **Home cooks** (homemakers, retired people) sell; **office workers and students** buy a monthly prepaid subscription for daily *ghar ka khana*. **Riders** collect from several kitchens and deliver before lunch in **returnable steel boxes**. Dabba earns a **commission per meal**.

## Requirements heard (raw, by actor)

### Customer (subscriber)
- R1 Find a cook **nearby** and subscribe **monthly, paid in advance**.
- R2 **Skip a day**, **pause** for holidays, or **redirect** a day's delivery to another address (e.g. other office) — "as long as they tell us in time".
- R3 Cutoff must exist (cooks shop early) but be **forgiving** ("someone wakes up with fever"). Who pays for already-bought vegetables is **undecided** (Rahul vs Aniruddha).
- R4 **Customer pays only for what they actually get** — the core promise.
- R5 Diet constraints: **allergies** (peanut, …) and **Jain** (no onion/garlic).
- R6 **Shared subscriptions**: flatmates or a family on one subscription.
- R7 **Guaranteed lunch every working day** — printed on the poster.
- R8 **Free trial** for new customers — abused in pilot (one person took it 4 times).
- R9 **Referral reward** — not decided.
- R10 **Compensation** when food is late, wrong or missing — "fairly".
- R11 **Ratings** of food/cooks.

### Cook
- C1 Publishes a **weekly menu** and **how many meals she can do**.
- C2 **Never push more than capacity** — "bilkul nahi". Two pilot cooks quit over this.
- C3 Cook often can't cook (sick, gas cylinder, festival) → customer must still eat; today ops call other cooks manually. **System should handle it.**
- C4 **Paid weekly**.
- C5 **Sets and changes own prices** — Dabba does not control pricing.
- C6 Good cooks get more orders, **new cooks still get a chance**.

### Rider / delivery
- D1 **Multi-kitchen pickup**, drop **before lunch**.
- D2 **Steel boxes** must come back; many are being lost.
- D3 Some offices **don't allow riders past reception**.
- D4 **No network** in IT-park basements; app hangs, rider doesn't know whether the action was recorded.
- D5 Late/wrong food: rider blames kitchen, kitchen blames rider → need **evidence** for fault attribution.

### Operations (Rahul's team, 3 people)
- O1 Know about a problem **before the customer calls**. Today: WhatsApp groups.
- O2 Handle cook unavailability, reassignment, incidents.

### Finance (Shatakshi)
- F1 Books must **tally at month end, to the rupee**: advance money, refunds, cook payouts, (commission).
- F2 Last month was off by an amount she would not say → reconciliation is a current pain.

### Scale and delivery
- S1 Launch: **2,000 subscribers**, **15 or 50 cooks** (conflict).
- S2 Four apps: **customer, cook, rider, ops** (finance presumably inside ops).
- S3 Deadline: asked "can we get it by…" — **cut off, unknown**.

## Tensions we must resolve (not just build)
| # | Tension | Why it matters |
|---|---|---|
| T1 | Forgiving cutoff vs. cook already bought vegetables | Decides who absorbs late-skip cost; affects ledger and cook trust |
| T2 | "Pay only for what you get" vs. monthly advance | Advance must be a **wallet/credit**, not revenue; unused meals → refund or carry-forward |
| T3 | Guaranteed lunch vs. never exceeding cook capacity | Needs **spare capacity** / backup cooks; reassignment can't overload anyone |
| T4 | Cook sets prices vs. prepaid monthly price | What happens to a prepaid subscriber when the cook raises the price mid-month? |
| T5 | Reassignment vs. diet safety | A backup cook must satisfy every member's allergens and Jain constraint |
| T6 | Ratings-based allocation vs. new-cook fairness | Needs an explicit exposure rule, not just "sort by rating" |
| T7 | Fair compensation vs. "he said / she said" | Needs timestamped events (ready, picked up, delivered) and a written attribution policy |
| T8 | 2,000 subs / 15 cooks ≈ 133 meals per cook per day | Implausible for home kitchens; 50 cooks ≈ 40/day is plausible → confirm |

## What this means for the repo setup
These items shape the scaffold even before any code exists:
- **Domain invariants** written down and enforced by rules/agents: [docs/domain/invariants.md](../domain/invariants.md).
- **Money as a double-entry ledger** in integer paise (ADR 0005), and a `ledger-change` skill.
- **Diet safety** as a hard check (`diet-safety-check` skill).
- **Offline-first rider app** with idempotent actions (ADR 0006, `offline-action` skill).
- **Four app modules + one API + shared package**, each with its own CLAUDE.md and owner agent (ADR 0003).
- A `domain-auditor` agent that reviews every change against the invariants.
