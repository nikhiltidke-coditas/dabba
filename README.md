# Dabba

Home-cooked lunch, delivered every working day. A marketplace connecting home cooks with office workers and students on monthly prepaid subscriptions.

**Status:** Phase 0, repo setup and discovery. No application code yet. See [PLAN.md](PLAN.md) and [TASKS.md](TASKS.md).

## Apps (planned)
| App | Users | Path |
|---|---|---|
| Customer | Subscribers and their members (mobile web first, store app later) | `apps/customer/` |
| Partner | Home cooks and riders, one Android app with role-based screens (rider side works offline) | `apps/partner/` |
| Ops console | Operations and finance | `apps/ops/` |
| API | All apps | `services/api/` |

## Repo map
```
.claude/         Claude Code agents, commands, rules, skills
apps/            customer, partner (cook + rider), ops (one CLAUDE.md each)
services/api/    backend API and scheduled jobs
packages/shared/ contract types, money, diet rules, calendar
docs/
  discovery/     client call notes, open questions
  domain/        invariants, glossary, lifecycles
  process-glossary.md  FR, NFR, AC, ADR, INV… explained (with DevOps analogies)
  adr/           architecture decision records
  SPEC.md        API + data contract (current)
  SDD.md         system design + requirement traceability
specs/           change proposals: requirements → design → tasks
infra/           deployment (after ADR on hosting)
scripts/         repo tooling
```

## How work happens
Spec-driven, with Claude Code: `/discovery` → `/spec` → `/plan` → `/implement` → `/test` → `/review`. Details in [CLAUDE.md](CLAUDE.md) and [specs/README.md](specs/README.md). Branching and commits: [CONTRIBUTING.md](CONTRIBUTING.md).

## Getting started
Setup commands are added by spec 001 once the stack is decided (ADR 0004). For now:
```bash
bash scripts/check-docs.sh
```
