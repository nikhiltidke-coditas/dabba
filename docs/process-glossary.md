# Process glossary

The terms used in this repo's process and design documents, explained for engineers coming from DevOps or infrastructure. Business words (cook, member, meal order, …) are in [domain/glossary.md](domain/glossary.md).

**Rule of thumb:** FR = feature · NFR = SLO · AC = test · ADR = decision log · INV = guardrail policy · SPEC.md = interface contract.

## Requirements and specs
| Term | Meaning | DevOps comparison |
|---|---|---|
| **Spec** | A change proposal folder `specs/NNN-title/` with three files: requirements → design → tasks ([specs/README.md](../specs/README.md)) | An RFC / change request, approved before work starts |
| **FR** (Functional Requirement) | *What* the system does. e.g. FR-4 "users sign in with phone OTP" | A feature |
| **NFR** (Non-Functional Requirement) | *How well* it does it: speed, uptime, security, scale. e.g. "99.9 % available 09:00–14:00 IST" | SLOs, capacity targets, hardening standards |
| **AC** (Acceptance Criterion) | One testable statement proving an FR works. `AC-4.2` = second check of FR-4 | A test assertion or health check: pass/fail, nothing vague |
| **EARS** | Fixed sentence format for ACs: `WHEN <event> THE SYSTEM SHALL <response>`, `IF <bad thing> THEN …`, `WHILE <state> …`, `WHERE <option> …` | Writing alert rules: condition → action |
| **User story** | "As a *cook*, I want *X*, so that *Y*" — who needs it and why | — |
| **Traceability** | Requirement → spec → code → test links, so every FR is provably built and tested ([SDD.md](SDD.md) §3) | Incident → fix commit → postmortem links |
| **Non-goal** | Something deliberately left out of a spec | "Out of scope" in a change request |
| **Spec status** | `draft` → `approved` → `in-progress` → `done` (or `superseded`) | Change request states |

## Design documents
| Term | Meaning | DevOps comparison |
|---|---|---|
| **SPEC.md** | The API and data **contract**: endpoints, fields, error codes, settings ([SPEC.md](SPEC.md)). Apps and API are built against it independently | An OpenAPI file or a Terraform module's variables/outputs: change the interface first, then the implementations |
| **SDD** (Software Design Document) | Whole-system design: architecture, data, security, operations, requirement tables ([SDD.md](SDD.md)) | Architecture wiki + runbook index in one file |
| **ADR** (Architecture Decision Record) | Short record of one decision: context, decision, alternatives, consequences. `proposed` → `accepted` → maybe `superseded` ([adr/](adr/README.md)) | A postmortem written *before* the change |
| **Invariant (`INV-n`)** | A business rule that must **never** break, e.g. INV-1 "a cook never gets more meals than her capacity" ([domain/invariants.md](domain/invariants.md)) | A guardrail policy (OPA / SCP): enforced everywhere, no exceptions |
| **Lifecycle / state machine** | Allowed states of an object and moves between them (`planned → confirmed → delivered`) ([domain/lifecycles.md](domain/lifecycles.md)) | Pipeline stages: no jumping from build to prod |
| **Ubiquitous language** | One agreed word per concept, used in code, UI and conversation | Consistent resource naming and tagging |
| **Domain** | The business area the software models (meals, cooks, wallets) | — |

## Discovery and planning
| Term | Meaning |
|---|---|
| **Discovery** | Learning what the client needs before building: calls, shadowing, notes ([discovery/](discovery/)) |
| **FDE** (Forward Deployed Engineer) | An engineer who sits with the client, learns their problem and builds the solution end to end |
| **ASR** (Automatic Speech Recognition) | The speech-to-text that produced transcript errors ("energies" → allergies) |
| **Q-xx** | An open question for the client, e.g. Q-C2 ([discovery/open-questions.md](discovery/open-questions.md)) |
| **A-xx** | Our assumed answer to the matching question (A-C2), used until the client confirms ([discovery/mvp-assumptions.md](discovery/mvp-assumptions.md)) |
| **P0 / P1 / P2** | Priority: P0 blocks now, P1 blocks a later spec, P2 can wait — like incident severities |
| **MVP** | Minimum Viable Product: the smallest version worth launching |
| **Walking skeleton** | A thin end-to-end system (login → API → DB → deploy) with almost no features, proving the pipeline works. That is spec 001 |
| **Vertical slice** | A feature built through every layer (DB → API → app) at once, instead of layer by layer |
| **Review gate** | A point where the user approves before work continues (after requirements; after design) |

## Reliability numbers
| Term | Meaning |
|---|---|
| **SLO / availability** | Uptime target, e.g. 99.5 % monthly, 99.9 % during lunch hours |
| **p95 latency** | 95 % of requests finish faster than this |
| **RPO** (Recovery Point Objective) | Maximum data loss on restore (e.g. 5 min) |
| **RTO** (Recovery Time Objective) | Maximum time to restore (e.g. 4 h) |
| **PITR** (Point-In-Time Recovery) | Restore the database to any second within the retention window |
| **Deploy freeze** | No production deploys in a window (weekday lunch prep and delivery) |

## Backend and app concepts
| Term | Meaning | DevOps comparison |
|---|---|---|
| **Idempotent / idempotency key** | Doing the same request twice has the effect of doing it once; the app sends a unique ID and the server ignores repeats | `terraform apply` with no changes; an Ansible task safe to re-run |
| **Outbox (offline)** | The partner app saves actions on the phone first and sends them when network returns ([ADR 0006](adr/0006-offline-first-rider-app.md)) | A durable queue with retries, on the phone |
| **Double-entry ledger** | Every money movement is matching debits and credits that sum to zero; records are never edited ([ADR 0005](adr/0005-double-entry-ledger-in-paise.md)) | Append-only, immutable audit logs: add a correcting entry, never rewrite history |
| **Paise** | ₹1 = 100 paise. Money is stored as whole numbers to avoid floating-point errors | — |
| **Migration (forward-only)** | A numbered schema-change file; never edit an old one, add a new one | Immutable infrastructure: roll forward, don't patch |
| **Monorepo** | All apps, API and shared code in one repository ([ADR 0003](adr/0003-monorepo-three-apps-one-api.md)) | One IaC repo with modules |
| **Shared package** | Code used by apps and API (money, diet rules), written once | A shared Terraform module |
| **Role + ownership check** | Role: "are you a cook?" Ownership: "is this *your* menu?" | IAM role + resource-level policy |
| **IDOR** (Insecure Direct Object Reference) | Bug where changing an ID in a URL shows someone else's data | A missing resource condition in an IAM policy |
| **Deny by default** | Every endpoint declares who may call it; undeclared means blocked | Default-deny security groups / SCPs |
| **OTP** | One-time password by SMS/WhatsApp for login | — |
| **PWA** (Progressive Web App) | A website that can be installed to the home screen and behave like an app | — |
| **Expo / EAS** | React Native framework for TypeScript mobile apps / Expo's cloud build and distribution service | EAS ≈ CI/CD for mobile builds |
| **Adapter** | A thin layer hiding a vendor (Razorpay, WhatsApp provider) so it can be swapped | A provider abstraction |

## Security, privacy and compliance
| Term | Meaning |
|---|---|
| **PII** | Personally Identifiable Information (phone, address, allergies) |
| **DPDP Act** | India's Digital Personal Data Protection Act, 2023: consent, minimisation, deletion rights ([.claude/rules/privacy.md](../.claude/rules/privacy.md)) |
| **STRIDE** | Threat checklist: Spoofing, Tampering, Repudiation, Information disclosure, Denial of service, Elevation of privilege |
| **DLT** | India's mandatory registration of business SMS sender IDs and templates; needed before sending OTP SMS |
| **FSSAI** | India's food safety registration, required for cooks (A-K6) |
| **gitleaks** | Secret scanner in CI; here it also flags phone numbers and UPI IDs |

## Workflow
| Term | Meaning |
|---|---|
| **GitHub Flow** | Short-lived branch → PR → squash merge to `main` → tag to release ([CONTRIBUTING.md](../CONTRIBUTING.md)) |
| **Conventional Commits** | Commit format `type(scope): summary`, e.g. `feat(rider): …` |
| **CODEOWNERS** | Who is automatically asked to review changes to which paths |
| **Agent** | A Claude worker with one job and limited files (`.claude/agents/`) |
| **Command** | A slash command that runs a workflow step (`/spec`, `/plan`, …; `.claude/commands/`) |
| **Skill** | A step-by-step recipe Claude follows for a recurring task (`.claude/skills/`) |
| **Rule** | Always-on conventions for Claude and humans (`.claude/rules/`) |
