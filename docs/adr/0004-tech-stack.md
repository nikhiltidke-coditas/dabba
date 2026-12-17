# 0004 — Tech stack
**Status:** accepted · **Date:** 2026-12-17 (choices marked *spec 001* are settled in that spec's design)
**Context:** Three app codebases (ADR 0003): a customer app shipped as web first, a partner Android app that must work offline in basements (D4) on low-end phones (A-R5), and an ops web console. An API with scheduled jobs (cutoff, reassignment, payouts) and strict money and consistency rules (INV-1, INV-5). One FDE with strong cloud/CI skills, building with Claude agents.
**Decision:**
- **Language:** TypeScript everywhere, so `packages/shared` (diet, money, calendar, contract types) is shared for real.
- **Customer app:** Expo (React Native) with Expo Router; exported to the web as a PWA at launch; native store builds later from the same code.
- **Partner app (cooks + riders):** Expo, Android only; local SQLite outbox for offline actions (ADR 0006); builds through EAS.
- **Ops console:** React + Vite web app.
- **API:** Node.js LTS, a modular HTTP framework (NestJS or Fastify, *spec 001*), validation at the edge, OpenAPI generated and checked against `docs/SPEC.md`.
- **Database:** PostgreSQL (transactions, row locks for capacity, constraints for invariants); migrations are forward-only SQL (*tool: spec 001*).
- **Jobs:** a Postgres-backed job queue (e.g. pg-boss or graphile-worker, *spec 001*), so no extra infrastructure.
- **Workspace:** pnpm workspaces + Turborepo.
- **Payments:** Razorpay (A-F1) — hosted checkout, refunds, RazorpayX payouts. Confirm with the client.
- **Messaging:** WhatsApp Business API with SMS fallback for critical customer messages; push for apps (ADR 0008).
- **Hosting:** decided in spec 001 (managed containers + managed PostgreSQL in an India region; no Kubernetes at this scale).
**Alternatives considered:** Flutter for mobile (strong on low-end devices, but no shared TypeScript with the API and the web console); native Kotlin rider app (best offline control, a fourth codebase); Python/Django API (good admin, but rules split across languages); MongoDB (weaker multi-row transactions for ledger and capacity).
**Consequences:** One language for every module and agent. Expo web export, the offline outbox and background sync on low-end Android need a spike in spec 001. Razorpay and the WhatsApp provider stay swappable behind adapter interfaces in the API.
