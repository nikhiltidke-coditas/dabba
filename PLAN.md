# Dabba — Plan

## Problem
Good home cooks have no reliable way to sell daily; office workers and students want home food every day without thinking about it. Today the pilot runs on WhatsApp groups and manual calls: cooks get overloaded and quit, cook no-shows are patched by phone, boxes get lost, riders can't record deliveries in basements, nobody can say whose fault a late meal was, and the books don't tally at month end.

Source: [discovery call #1](docs/discovery/2026-12-17-discovery-call.md).

## Goals (launch)
1. Subscribers find a nearby cook, prepay monthly, and skip / pause / redirect days before a cutoff, paying only for meals they get.
2. Cooks publish weekly menus, capacity and their own prices; are never overloaded; get paid weekly.
3. Lunch is guaranteed every working day: cook cancellations are handled automatically within capacity and diet rules.
4. Riders run multi-kitchen pickups and drops that work offline, including reception handoffs, and track every steel box.
5. Ops sees problems before customers call; incidents are compensated fairly and charged to whoever caused them.
6. Finance closes the month to the rupee from a double-entry ledger.

**Launch scale (assumed, A-S1/A-S2):** one city, 2,000 subscribers, 50 cooks, lunch only, Mon–Fri. Target launch **2027-04-01**. All open questions have MVP assumptions in [docs/discovery/mvp-assumptions.md](docs/discovery/mvp-assumptions.md).

## Architecture (ADR 0003, 0004 — accepted)
```
 apps/customer (Expo → PWA)   apps/partner (Expo, Android: cook + rider, offline outbox)   apps/ops (React web)
          │                                   │  outbox + sync                                    │
          └───────────────────────────────────┴──────────── HTTPS /api ───────────────────────────┘
                                              │
                         services/api  ── modules: identity · catalog (cooks, menus, capacity)
                                         · subscriptions · scheduling (cutoff, meal orders)
                                         · allocation & reassignment · delivery (runs, boxes)
                                         · incidents · ledger (wallet, commission, payouts)
                                         · notifications · audit
                                              │  jobs: cutoff, reassignment, payouts, alerts
                                         PostgreSQL   Razorpay (A-F1)   WhatsApp/SMS (ADR 0008)
 packages/shared: contract types, money (paise), diet rules, calendar (Asia/Kolkata)
```

## Phases and specs
Each phase is delivered as specs (`/spec` → `/plan` → `/implement`). Numbers are reserved in order; titles may change.

- **Phase 0: Setup and discovery** 🔄 — this repo scaffold, discovery notes, open questions, proposed ADRs.
- **Phase 1: Core loop (MVP)**
  - 001 `foundation` — monorepo, environments + CI/CD, auth (phone OTP), roles, settings, audit, notifications module, three app shells deployed
  - 002 `cooks-menus-capacity` — cook onboarding, weekly menu, dish diet tags, daily capacity, prices
  - 003 `subscriptions-wallet` — discovery, subscribe, group members + diet profiles, prepayment, wallet ledger
  - 004 `daily-schedule` — working-day calendar, skip / pause / redirect, cutoff, meal-order materialisation
  - 005 `delivery-runs` — runs, pickup/drop, reception handoff, offline rider app, box custody
  - 006 `payouts-reconciliation` — commission, weekly cook payouts, month-end reports
- **Phase 2: Reliability and fairness**
  - 007 `cook-cancellation-reassignment` — guaranteed lunch, backup cooks
  - 008 `incidents-compensation` — late/wrong/missing, fault attribution, credits
  - 009 `ops-monitoring` — live board and alerts before the customer calls
- **Phase 3: Growth**
  - 010 `trials-referrals` — referral rewards (off at launch, A-G2). Note: the basic one-trial-per-person check ships in 003
  - 011 `ratings-allocation` — ratings, ranking with new-cook exposure (off at launch, A-G5)

## Out of scope (until asked)
Dinner/breakfast, multi-city, cook-side delivery, in-app chat, dynamic pricing by Dabba, food-safety inspections workflow.
