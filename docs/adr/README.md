# Architecture Decision Records

Short records of decisions that are not obvious from the code. Use the `write-adr` skill; copy `template.md`.

| # | Decision | Status |
|---|---|---|
| [0001](0001-spec-driven-development.md) | Spec-driven development with Claude Code | accepted |
| [0002](0002-github-flow-branching.md) | GitHub Flow with protected `main` | accepted |
| [0003](0003-monorepo-three-apps-one-api.md) | Monorepo: three app codebases (customer web-first, partner for cooks + riders, ops), one API, one shared package | accepted |
| [0004](0004-tech-stack.md) | Tech stack (TypeScript, Expo, React, Node, PostgreSQL, Razorpay) | accepted |
| [0005](0005-double-entry-ledger-in-paise.md) | Double-entry ledger in integer paise | proposed |
| [0006](0006-offline-first-rider-app.md) | Offline-first rider app with an idempotent action outbox | proposed |
| [0007](0007-meal-order-is-the-billing-unit.md) | The meal order is the unit of billing, allocation and delivery | proposed |
| [0008](0008-whatsapp-sms-for-critical-customer-messages.md) | WhatsApp with SMS fallback for critical customer messages | proposed |

Pending decisions (no ADR yet): hosting/cloud and environments, migration tool, job queue, WhatsApp/SMS provider, maps/geocoding for "nearby" and rider runs — all in spec 001 except maps (spec 003/005).
