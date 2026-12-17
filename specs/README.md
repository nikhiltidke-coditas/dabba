# Specs — spec-driven development

Every change bigger than a bug fix starts as a spec folder. Three documents, written in order and approved one at a time:

```
specs/NNN-kebab-title/
  requirements.md   1. WHAT and WHY: user stories + EARS criteria, invariants, open questions
  design.md         2. HOW: SPEC.md diff, data, money postings, invariant enforcement, UI per app, security/privacy, ADRs
  tasks.md          3. WHO: numbered tasks per owner agent, with files and verification
```

## How it relates to other documents
| Document | Role | Changes when |
|---|---|---|
| `docs/discovery/` | What the client said; open questions | `/discovery` after each client conversation |
| `docs/domain/invariants.md` | Rules the business cannot break (`INV-n`) | Client agrees a new rule |
| `docs/SPEC.md` | The **current** API and data contract | A design is approved (`/plan`) |
| `specs/NNN-*/` | Change proposals | `/spec`, `/plan`, `/implement` |
| `docs/SDD.md` | Whole-system design + FR/NFR traceability | A spec adds requirements or changes architecture |
| `docs/adr/` | Individual decisions | A design makes a non-obvious choice |
| `PLAN.md` / `TASKS.md` | Roadmap (reserved spec numbers) / roll-up board | Spec created / tasks done |

## Workflow
```mermaid
flowchart LR
  X["/discovery transcript"] --> Q["notes + open questions"]
  Q --> A["/spec feature"]
  A --> R["requirements.md (draft)"]
  R --> G1{"Gate 1: user approves"}
  G1 -->|approved| P["/plan specs/NNN-…"]
  P --> D["design.md + tasks.md"]
  D --> AU["domain-auditor"]
  AU --> G2{"Gate 2: user approves"}
  G2 -->|approved| S["SPEC.md / ADRs / SDD updated (approved)"]
  S --> I["/implement (in-progress)"]
  I --> T["/test + /review"]
  T -->|failures| I
  T -->|pass| Done["done"]
```

EARS forms: `WHEN <trigger> THE SYSTEM SHALL …` · `WHILE <state> …` · `IF <unwanted> THEN THE SYSTEM SHALL …` · `WHERE <option> …` · `THE SYSTEM SHALL …`.

Requirement IDs `FR-n` are global and continue from `docs/SDD.md` §3.1; criteria are `AC-n.m`. Never reuse an ID or a spec number.

**Open questions:** a spec may proceed on an unanswered question only with a labelled **assumption** that becomes a configurable default, and a link to the `Q-…` ID.

## Status lifecycle
Header line in each file: `**Status:** draft · **Spec:** NNN · **Updated:** YYYY-MM-DD`.

| Status | Meaning |
|---|---|
| `draft` | Being written |
| `approved` | Accepted; SPEC.md and ADRs updated; tasks ready |
| `in-progress` | `/implement` running |
| `done` | All tasks ticked and verified |
| `superseded` | Replaced by a later spec |

## Index
Reserved numbers and titles are in `PLAN.md`. Add a row here when `/spec` creates the folder.

| Spec | Title | Status | FRs |
|---|---|---|---|
| [001](001-foundation/requirements.md) | Foundation: monorepo, environments, identity, settings, audit, notifications, app shells | approved (requirements) | FR-1 … FR-19 |

`/status` and `scripts/check-docs.sh` read this table.
