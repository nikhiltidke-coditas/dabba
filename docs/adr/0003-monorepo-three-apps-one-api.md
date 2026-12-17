# 0003 — Monorepo: three app codebases, one modular API, one shared package
**Status:** accepted · **Date:** 2026-12-17
**Context:** The client asked for apps for customers, cooks, riders and Rahul's ops team (discovery S2), plus finance needs (F1). One FDE builds the MVP, so every extra codebase adds a build pipeline, a release track and a class of bugs. Diet rules, money and the working-day calendar must be identical everywhere (INV-3, INV-5, INV-6). Cooks and riders are on Android (A-R5); customers are office workers and students on any phone, and sharing by WhatsApp link matters for growth.
**Decision:** One repository with:
- `apps/customer`: Expo app, **shipped as a mobile web app (PWA) at launch**; the same code can be published to the Play Store / App Store later with no rewrite.
- `apps/partner`: **one Android Expo app for cooks and riders**, screens chosen by role after login. Feature folders `src/cook/` and `src/rider/` are owned separately; the shell (`src/shell/`: navigation, auth, offline outbox) is lead-owned.
- `apps/ops`: React web console for ops, finance and admin (views by role).
- `services/api`: one deployable API, split internally by domain module.
- `packages/shared`: contract types, API client, money, diet, calendar, lifecycles.
**Alternatives considered:** Four separate apps (as discussed on the call): more pipelines and releases for one developer, no user benefit at launch. Native customer app from day one: app-store review slows iteration and blocks link-first sharing; kept as a later option from the same code. Separate repos: shared rules drift. Microservices: too much ops burden for 2,000 subscribers.
**Consequences:** Three app builds instead of four (customer web, partner APK/AAB, ops web). iOS web push is limited, so customer-critical messages go over WhatsApp/SMS (ADR 0008). The partner app must keep cook and rider code apart (separate folders, separate owner agents) and switch on role. Revisit a separate rider app if the offline outbox makes the shared app heavy on low-end phones.
