# 001 — Foundation: Requirements

**Status:** approved · **Spec:** 001 · **Updated:** 2026-12-17
**Author:** architect (via `/spec`) · **Approver:** user (lead) · **Client sign-off:** needed only for the new questions in §9.2 that name a client contact (accounts, vendors, legal text); the rest is not needed

## 1. Context
Dabba has no application code yet (Phase 0). Every Phase 1 spec (002–006) needs the same base: a workspace that builds and tests itself, environments to deploy to, sign-in for seven kinds of people, runtime settings that hold the MVP assumptions, an audit trail, a way to reach customers on WhatsApp/SMS, and three app shells. Spec 001 is the **walking skeleton**. It proves the whole path end to end (phone → app → API → database → audit → notification → dashboard) with as little business behaviour as possible, so later specs only add domain modules.

- Roadmap: [PLAN.md](../../PLAN.md) Phase 1, spec 001 `foundation`.
- Decisions this spec builds on: [ADR 0003](../../docs/adr/0003-monorepo-three-apps-one-api.md) (three apps, one API, one shared package, accepted), [ADR 0004](../../docs/adr/0004-tech-stack.md) (stack, accepted; hosting, migration tool, job queue and API framework are settled in this spec's design), [ADR 0008](../../docs/adr/0008-whatsapp-sms-for-critical-customer-messages.md) (channel policy, proposed; provider picked here), [ADR 0006](../../docs/adr/0006-offline-first-rider-app.md) (offline outbox, proposed; skeleton proven here).
- Discovery: [call #1](../../docs/discovery/2026-12-17-discovery-call.md). Relevant raw requirements: **S2** (apps for customer, cook, rider, ops; finance inside ops), **D4** (no network in basements; the rider can't tell whether an action was recorded), **O1** (ops replaces WhatsApp groups), **F1/F2** (every change traceable for month-end), **R5** (diet vocabulary), **S1/S3** (scale and deadline).
- Contract: [docs/SPEC.md](../../docs/SPEC.md) already lists the roles and the business settings table. This spec makes them real. Architecture traceability: [docs/SDD.md](../../docs/SDD.md).

**Why now:** the launch target is 2027-04-01 (**A-S2 ⚠ Risk**), about 14 weeks away. WhatsApp template approval, SMS DLT registration and the Play Store developer account all take days to weeks, so they have to start in this spec.

## 2. Goals and non-goals
**Goals**
1. One workspace (pnpm + Turborepo per ADR 0004) for `services/api`, `packages/shared`, `apps/customer`, `apps/partner`, `apps/ops` and `tests/`. Quality gates run on every PR, only affected modules rebuild, and `main` is protected.
2. Three environments: local (one command), staging and production in an India region. Delivery is automatic to staging and approved to production, with rollback and a tested database restore.
3. Phone-OTP sign-in for every role, with sessions, rate limits, account states, and role- and ownership-based access as a platform capability.
4. The business settings from `docs/SPEC.md` live in the database with their `A-…` defaults. Admin edits them in the ops console. Every change is versioned and audited.
5. An append-only audit trail for every state change (INV-14), and an admin viewer with filters.
6. A notifications module with the ADR 0008 channel policy, a provider adapter, delivery records and opt-in. Only OTP and an admin test message are sent in this spec.
7. App shells:
   - **Customer:** web link/PWA, sign-up and consent.
   - **Partner:** Android, role-based home, offline outbox with visible sync state, proven by one idempotent "sync check" action (INV-8).
   - **Ops console:** role-based navigation, settings, audit log, users.
8. `packages/shared` provides contract types, the paise money type and formatter, and the Asia/Kolkata working-day calendar. Diet rules are fail-closed stubs.
9. Observability: health/version, error tracking, structured logs with no personal data, a dashboard with the first business metric (unsynced partner actions), and alerts to the FDE.
10. A privacy baseline: consent at sign-up, no personal data in logs, data kept in India, and account-deletion requests recorded.
11. A scheduled-job capability (Asia/Kolkata wall-clock schedules, run once per occurrence, re-runnable), proven by a heartbeat job. Spec 004's cutoff job depends on it. **This was added by the architect beyond the requested scope.** Keep it or drop it at approval (see §9.4).

**Non-goals** (each is owned by the spec named)
- Cook onboarding details (FSSAI, PAN, bank/UPI, kitchen photo), **cook approval**, menus, dishes, capacity, prices: **002**. Spec 001 only creates the `pending_approval` cook account state.
- Subscriptions, members and diet profiles, wallet, Razorpay, trials: **003**. Member sign-in and how members relate to a subscriber are also 003.
- Working-day schedule screens, ops editing of the holiday calendar (A-C5 says ops maintains it; in 001 the `holidays` setting is edited by admin like every other setting), cutoff calculation and job, meal orders: **004**.
- Runs, real rider and cook field actions, box custody, photo upload: **005**. Spec 001 has only the outbox skeleton and the sync-check action.
- Ledger, commission, payouts, reconciliation: **006** (and 003). See §7.
- Reassignment, incidents, ops live board and ops alert rules (A-O1): **007–009**. Spec 001 alerts only the FDE about platform health.
- Push notification delivery and non-critical message types: the channel is defined in the policy, but the first spec that sends a non-critical message builds push.
- **Account anonymisation** after a deletion request. Spec 001 records the request only; the anonymisation flow is a later spec (proposed: alongside 003, when subscriber data first exists). Until then requests are handled manually (assumption A-P11).
- Native iOS/Android store builds of the customer app; iOS partner app (A-R5).
- Translations beyond English (see Q-P6). Spec 001 only makes every string translatable.

## 3. Actors
| Actor | In this spec |
|---|---|
| **Subscriber** | Self-registers in the customer app (phone OTP), gives consent, can request account deletion |
| **Member** | Not in this spec (003) |
| **Cook** | Self-registers in the partner app; account is `pending_approval` until spec 002's approval flow |
| **Rider** | Account created by admin; signs in to the partner app; uses the sync-check action |
| **Ops** | Signs in to the ops console; read-only settings; placeholder home |
| **Finance** | Signs in to the ops console; read-only settings; placeholder home |
| **Admin** | Manages staff/rider accounts, edits settings, views the audit log and deletion requests, sends a test message |
| **Scheduler** | Runs scheduled jobs (heartbeat in this spec) |
| **Messaging provider** | WhatsApp Business API + SMS (DLT) behind an adapter; sends OTP and test messages, reports delivery status |
| **FDE (on-call)** | Receives platform alerts; approves production deploys and restore drills |
| Payment gateway | Not in this spec (003) |

## 4. User stories and acceptance criteria

### FR-1 — Monorepo and quality gates
**Story:** As the FDE (lead), I want one workspace whose every PR is linted, type-checked and tested automatically, rebuilding only what changed, so that agents can work in parallel without breaking `main`.

| ID | Acceptance criterion |
|---|---|
| AC-1.1 | THE SYSTEM SHALL install and build every module (`services/api`, `packages/shared`, `apps/customer`, `apps/partner`, `apps/ops`, `tests/`) from the repository root with one documented install command and one documented build command. |
| AC-1.2 | WHEN a pull request into `main` is opened or updated, THE SYSTEM SHALL run lint, type-check, unit tests, the API e2e smoke suite against a freshly migrated database, the contract check (the API's published contract against `docs/SPEC.md`), the docs check (`scripts/check-docs.sh`) and a dependency/secret scan. Each SHALL report as a separate required status. |
| AC-1.3 | WHEN a pull request changes only some modules, THE SYSTEM SHALL build and test only the changed modules and every module that depends on them. A change to `packages/shared` SHALL run every dependent module. |
| AC-1.4 | IF any required status fails, THEN THE SYSTEM SHALL block the merge. |
| AC-1.5 | THE SYSTEM SHALL protect `main`. No direct or force pushes. A merge needs a pull request with at least one code-owner approval, passing required statuses and an up-to-date branch, and is squash-only (ADR 0002). |
| AC-1.6 | IF a pull request introduces a dependency with a known critical or high vulnerability, or a committed secret, THEN THE SYSTEM SHALL fail the scan status. |
| AC-1.7 | THE API e2e smoke suite SHALL cover at least: health and version, OTP sign-in for each role, a request refused for the wrong role, a settings read and change, an audit record written for that change, and a sync-check action replayed with one effect. |

### FR-2 — Environments and delivery
**Story:** As the FDE, I want local, staging and production environments with automatic, approvable and reversible delivery, so that a change reaches users safely and quickly and a bad release can be undone.

| ID | Acceptance criterion |
|---|---|
| AC-2.1 | WHEN a developer runs one documented command on a clean checkout, THE SYSTEM SHALL start the API, a local PostgreSQL with all migrations applied and synthetic seed data (at least one account per role), and the three apps pointed at that API. |
| AC-2.2 | THE SYSTEM SHALL provide a staging and a production environment. Production SHALL store and process data only in an India cloud region (A-P1, A-P9). Staging SHALL hold synthetic data only (A-F4). |
| AC-2.3 | WHEN a pull request is merged to `main`, THE SYSTEM SHALL automatically apply migrations and deploy the API, customer web app and ops console to staging, and publish a staging partner Android build to internal testers. |
| AC-2.4 | WHEN a release tag is created on `main` AND a named approver approves the production deployment, THE SYSTEM SHALL deploy to production the same artifacts that passed on staging, and publish a production partner Android build to the internal testing track (A-P4). |
| AC-2.5 | THE SYSTEM SHALL apply database migrations forward-only, before the new version receives traffic. IF a migration fails, THEN THE SYSTEM SHALL stop the deployment and the previous version SHALL keep serving. |
| AC-2.6 | WHEN an approver triggers a rollback, THE SYSTEM SHALL restore the previous API, customer web and ops web release within the NFR-9 target, without a down-migration. Every migration SHALL stay compatible with the previous release. |
| AC-2.7 | WHERE a production deployment is requested inside the deploy-freeze window (A-P15), THE SYSTEM SHALL require an explicit hotfix override and record who approved it and why. |

### FR-3 — Database durability and secrets
**Story:** As the FDE, I want backups I have actually restored and secrets that never leak, so that an incident never costs customer money records or credentials.

| ID | Acceptance criterion |
|---|---|
| AC-3.1 | THE SYSTEM SHALL run production on managed PostgreSQL in the India region, encrypted at rest, with point-in-time recovery covering at least the NFR-10 retention. |
| AC-3.2 | WHEN a restore drill is run, THE SYSTEM SHALL restore production to a chosen point in time into an isolated environment and pass the smoke checks. The drill SHALL run before launch and then quarterly, and the result (date, point restored, duration, pass/fail) SHALL be recorded. |
| AC-3.3 | IF a scheduled backup fails or point-in-time recovery is disabled, THEN THE SYSTEM SHALL alert the FDE. |
| AC-3.4 | THE SYSTEM SHALL keep secrets (database credentials, provider keys, signing keys) in a managed secret store per environment and inject them at runtime. Secrets SHALL never be in the repository, build artifacts, client app bundles, logs or error events. |
| AC-3.5 | THE SYSTEM SHALL prevent staging from reading production secrets or production data. |

### FR-4 — Phone OTP sign-in and sessions
**Story:** As any user (subscriber, cook, rider, ops, finance, admin), I want to sign in with my phone number and a one-time code, so that I never need a password and only I can use my account.

| ID | Acceptance criterion |
|---|---|
| AC-4.1 | WHEN a user submits a phone number in the accepted format (A-P14) in any app, THE SYSTEM SHALL send a one-time code through the OTP channel (FR-11, A-P3) and record the send without the code. |
| AC-4.2 | WHEN the user submits the correct, unexpired, unused code, THE SYSTEM SHALL start a session limited to the roles that app serves (customer: subscriber; partner: cook, rider; ops console: ops, finance, admin). |
| AC-4.3 | IF the submitted code is wrong, expired or already used, THEN THE SYSTEM SHALL refuse it with one generic message, count the attempt, and invalidate the code once the attempt limit (A-P14) is reached. |
| AC-4.4 | IF OTP requests for one phone number, or from one device or network, exceed the rate limits (A-P14), THEN THE SYSTEM SHALL respond `429` with a retry-after time, send no code, and log a security event that does not contain the phone number. |
| AC-4.5 | THE SYSTEM SHALL store codes only in hashed form and never return or log them. WHERE the environment is local or staging, a fixed test code SHALL work only for seeded test numbers. In production no fixed code SHALL work. |
| AC-4.6 | IF a phone number without a staff role requests a code in the ops console, THEN THE SYSTEM SHALL respond exactly as it does for a staff number and SHALL send nothing, so staff numbers cannot be enumerated. |
| AC-4.7 | WHILE a session is valid, THE SYSTEM SHALL accept the user's requests. Session lifetime is per role (A-P14). WHEN the user signs out, THE SYSTEM SHALL revoke the session on the server. |
| AC-4.8 | WHEN an admin deactivates an account or changes its roles, THE SYSTEM SHALL stop the account's existing sessions using removed access within 1 minute. |
| AC-4.9 | WHILE the partner app is offline, THE SYSTEM SHALL NOT sign the user out or discard queued actions because a session expired. WHEN the app reconnects with an expired session, it SHALL ask the same user to verify again, then resume syncing. |
| AC-4.10 | WHEN a sign-in succeeds, fails or is locked out, THE SYSTEM SHALL write an audit record (FR-9) that identifies the account by ID only. |

### FR-5 — Self-registration and account states
**Story:** As a subscriber or a cook, I want to create my own account from my phone, so that I can start without calling Dabba. As ops, I want new cooks to wait for approval, so that only vetted kitchens cook.

| ID | Acceptance criterion |
|---|---|
| AC-5.1 | WHEN a phone number with no account verifies an OTP in the customer app, THE SYSTEM SHALL ask for a name, show the privacy notice and terms, capture consent (FR-19), and create an `active` account with the `subscriber` role. |
| AC-5.2 | WHEN a phone number with no account verifies an OTP in the partner app and the person chooses "I am a cook", THE SYSTEM SHALL capture name and consent and create an account with the `cook` role in state `pending_approval`. The app SHALL show an "under review" home and no cook actions. Approval is spec 002. |
| AC-5.3 | IF a phone number with no account verifies an OTP in the partner app and the person chooses "I am a rider", THEN THE SYSTEM SHALL NOT create an account and SHALL tell them to ask Dabba ops to add them. |
| AC-5.4 | THE SYSTEM SHALL support the account states `active`, `pending_approval` and `deactivated`. IF a `deactivated` account tries to sign in, THEN THE SYSTEM SHALL refuse with a "contact Dabba" message. |
| AC-5.5 | THE SYSTEM SHALL normalise phone numbers (E.164) and allow at most one account per normalised number. IF a number that already has an account signs up in another app, THEN THE SYSTEM SHALL add the requested role to the existing account where A-P13 allows it, and SHALL refuse it otherwise. |

### FR-6 — Account management by admin
**Story:** As an admin, I want to create and manage ops, finance, rider and admin accounts, so that the right people get the right access and leavers lose it at once.

| ID | Acceptance criterion |
|---|---|
| AC-6.1 | WHEN an admin creates an account with a name, phone number and one or more of `ops`, `finance`, `rider`, `admin`, THE SYSTEM SHALL create an `active` account that signs in by OTP (no password). |
| AC-6.2 | WHEN an admin searches accounts, THE SYSTEM SHALL filter by role, state, name and the last 4 digits of the phone number. |
| AC-6.3 | WHEN an admin changes an account's roles, deactivates it or reactivates it, THE SYSTEM SHALL require a reason and write an audit record (FR-9). |
| AC-6.4 | IF a change would leave no `active` admin, THEN THE SYSTEM SHALL refuse it with `409`. |
| AC-6.5 | IF a non-admin attempts any account-management action, THEN THE SYSTEM SHALL refuse it with `403`. |
| AC-6.6 | WHEN an environment is first created, THE SYSTEM SHALL create the first admin through a controlled bootstrap step that is not reachable through the public API. The step SHALL be audited. |

### FR-7 — Role-based access and ownership checks
**Story:** As the FDE, I want every API operation to declare who may call it and to check ownership on the server, so that later specs get correct access control by default (INV-13 relies on it).

| ID | Acceptance criterion |
|---|---|
| AC-7.1 | THE SYSTEM SHALL require every API operation to declare its allowed roles, and SHALL deny by default. CI SHALL fail if an operation has no declaration. |
| AC-7.2 | IF a request has no valid session, THEN THE SYSTEM SHALL respond `401`. IF the caller's roles are not allowed, THEN THE SYSTEM SHALL respond `403`. |
| AC-7.3 | WHERE an operation acts on a resource owned by an account (in 001: own profile, own consents, own deletion request, own sync actions), THE SYSTEM SHALL check ownership on the server. IF the caller is neither the owner nor holds a role granted access, THEN THE SYSTEM SHALL refuse without revealing whether the resource exists. |
| AC-7.4 | THE SYSTEM SHALL enforce roles and ownership on the server whatever app sent the request. Hiding navigation in apps is a usability aid only. |
| AC-7.5 | WHILE an account is `pending_approval`, THE SYSTEM SHALL allow only operations explicitly marked as open to pending accounts (in 001: own profile, consents, sign-out, deletion request, sync check). |
| AC-7.6 | WHEN access is refused, THE SYSTEM SHALL log a security event containing account ID, operation and reason, and no personal data. |

### FR-8 — Business settings
**Story:** As an admin, I want the MVP assumptions stored as settings I can change in the ops console, so that a client answer is a settings change, not a redeploy.

| ID | Acceptance criterion |
|---|---|
| AC-8.1 | THE SYSTEM SHALL store every business setting in the `docs/SPEC.md` settings table (plus `zones` and `alert_rules` if Q-P17 agrees) in the database. Each setting SHALL record its default (the `A-…` value), type, unit, allowed range and source assumption ID. |
| AC-8.2 | THE SYSTEM SHALL serve setting values to API modules through one settings service. No business value SHALL be hardcoded. |
| AC-8.3 | WHEN a staff user opens Settings in the ops console, THE SYSTEM SHALL show each setting with its current value, default, unit, source `A-…` ID, and who last changed it and when. Admin can edit; ops and finance can only view. |
| AC-8.4 | WHEN an admin saves a change with a reason, THE SYSTEM SHALL validate it, store the new value with an effective-from time, keep every earlier value, and write an audit record with before and after (FR-9). |
| AC-8.5 | IF a submitted value has the wrong type, is out of range, is a money value that is not an integer in paise, or is a malformed time, date or list, THEN THE SYSTEM SHALL respond `422` with per-field errors and change nothing. |
| AC-8.6 | IF two admins edit the same setting at once, THEN THE SYSTEM SHALL refuse the stale save with `409` and show the current value. |
| AC-8.7 | IF a non-admin tries to change a setting, THEN THE SYSTEM SHALL refuse with `403`. |
| AC-8.8 | THE SYSTEM SHALL answer "what was setting X at time T" from the stored history, so that jobs and re-runs use the value in effect at the time. |
| AC-8.9 | WHEN a setting changes, THE SYSTEM SHALL use the new value in every running API instance within 60 seconds, without a redeploy. |

### FR-9 — Audit trail
**Story:** As finance and ops, I want every state change recorded with who, when and before/after, so that any number or decision can be explained later (INV-14, F1).

| ID | Acceptance criterion |
|---|---|
| AC-9.1 | WHEN any state change is made by any module, THE SYSTEM SHALL write an audit record with: actor (account ID and role, or the system job name), UTC time, action, entity type and ID, before and after values, request correlation ID, and source app. In 001 this covers account creation and role/state changes, sign-in events, settings changes, consent changes, deletion requests, messaging opt-outs and sync-check actions. |
| AC-9.2 | THE SYSTEM SHALL write the audit record in the same database transaction as the change. IF the audit write fails, THEN THE SYSTEM SHALL roll back the change. |
| AC-9.3 | THE SYSTEM SHALL keep audit records append-only. No API operation or role (admin included) SHALL update or delete them, and the database SHALL refuse such changes. |
| AC-9.4 | THE SYSTEM SHALL never write secrets (OTP codes, tokens, keys) to audit records, and SHALL mask phone numbers to their last 4 digits. |
| AC-9.5 | THE SYSTEM SHALL offer audit recording as a platform capability that later modules call. An automated test SHALL assert that every state-changing operation in this spec writes an audit record. |

### FR-10 — Audit log viewer
**Story:** As an admin, I want to search the audit log, so that I can answer "who changed this, and when?" in seconds.

| ID | Acceptance criterion |
|---|---|
| AC-10.1 | WHEN an admin opens the audit log in the ops console, THE SYSTEM SHALL list records newest first, paginated, with times shown in `Asia/Kolkata`. |
| AC-10.2 | WHEN an admin applies filters, THE SYSTEM SHALL filter by actor, entity type, entity ID, action and date range (in IST), in any combination, within the NFR-16 target. |
| AC-10.3 | WHEN an admin opens a record, THE SYSTEM SHALL show its before and after values side by side. |
| AC-10.4 | IF a non-admin requests the audit log, THEN THE SYSTEM SHALL refuse with `403`, and the ops console SHALL not show the navigation item. |

### FR-11 — Notifications module
**Story:** As Dabba, I want every customer message sent through one module with a channel policy and a delivery record, so that critical messages arrive (WhatsApp, then SMS) and the provider can be swapped (ADR 0008).

| ID | Acceptance criterion |
|---|---|
| AC-11.1 | THE SYSTEM SHALL register every message type with a criticality (`critical` or `non_critical`) and a template per channel. Critical messages SHALL go via WhatsApp with SMS fallback. Non-critical messages SHALL go via push/in-app (push delivery is built by the first spec that needs it). |
| AC-11.2 | IF a critical WhatsApp send fails, is rejected, gets no delivery report within the fallback timeout (A-P3), or the recipient has not opted in or has opted out of WhatsApp, THEN THE SYSTEM SHALL send the message by SMS and link the two attempts. |
| AC-11.3 | WHEN an OTP is requested, THE SYSTEM SHALL send it on the OTP channel set by A-P3 (default SMS on a DLT OTP template). Once the code has expired, THE SYSTEM SHALL NOT retry sending it. |
| AC-11.4 | THE SYSTEM SHALL keep the messaging provider behind an adapter, so that no calling module talks to a provider directly. WHERE the environment is local, CI or e2e, a fake adapter SHALL be used and no real message SHALL be sent. In staging, real sends SHALL go only to an allowlist of test numbers. |
| AC-11.5 | WHEN a message is sent, THE SYSTEM SHALL record the message type, channel, recipient account ID, provider message ID, status changes with times (`queued`, `sent`, `delivered`, `failed`) and failure reason. It SHALL never store an OTP code or any address or diet data in the record. |
| AC-11.6 | WHEN a provider delivery-status callback arrives, THE SYSTEM SHALL verify its authenticity and update the status idempotently. IF it cannot be verified, THEN THE SYSTEM SHALL reject it and log a security event. |
| AC-11.7 | WHEN a recipient opts out of WhatsApp (by replying with the provider's opt-out keyword, or in the app), THE SYSTEM SHALL record the opt-out with an audit record and send that person's critical messages by SMS from then on. |
| AC-11.8 | WHEN an admin sends the `test` message to an account and channel from the ops console, THE SYSTEM SHALL send it under the channel policy and show its delivery status as it changes. |
| AC-11.9 | IF the provider is unavailable, THEN THE SYSTEM SHALL queue the message and retry with backoff, and alert the FDE when the failure rate crosses the threshold (§9.3). |

### FR-12 — Customer app shell
**Story:** As a subscriber, I want to open Dabba from a link on my phone without installing anything, and install it to my home screen if I like, so that joining is as easy as opening a WhatsApp link.

| ID | Acceptance criterion |
|---|---|
| AC-12.1 | WHEN a person opens a customer app link (root or a deep path) in a mobile browser, THE SYSTEM SHALL load the app without installation and return them to that path after sign-in. |
| AC-12.2 | THE SYSTEM SHALL make the customer app installable as a PWA (name, icon, standalone display) from Android Chrome and from iOS Safari's "Add to Home Screen". |
| AC-12.3 | THE customer app SHALL provide sign-in, sign-up with consent (FR-5, FR-19), a placeholder home showing the account name, sign-out, and a profile page where the user can view and withdraw optional consents and request account deletion. |
| AC-12.4 | IF the network is unavailable or a request fails, THEN THE customer app SHALL show an offline or error state, never a blank screen. Every screen SHALL handle loading, error and empty states and disable buttons while busy. |
| AC-12.5 | THE customer app SHALL take every user-visible string from a translation catalogue (A-P6). |

### FR-13 — Partner app shell (cooks and riders)
**Story:** As a cook or rider on a low-end Android phone, I want one app that opens on my own home screen after sign-in, so that I only see what my job needs.

| ID | Acceptance criterion |
|---|---|
| AC-13.1 | THE partner app SHALL install and run on Android 9+ with 2 GB RAM (A-R5, NFR-6), distributed to internal testers (A-P4, A-P7). |
| AC-13.2 | WHEN a user signs in, THE partner app SHALL route a `cook` to the cook home (or the "under review" home if `pending_approval`) and a `rider` to the rider home. An account with neither role SHALL see the registration choice (FR-5). |
| AC-13.3 | THE partner app SHALL keep cook and rider screens apart. A cook SHALL NOT reach rider screens or a rider cook screens, and the server SHALL refuse the other role's operations (FR-7). |
| AC-13.4 | THE partner app SHALL take every user-visible string from a translation catalogue (A-P6), use large text and touch targets (NFR-15), and handle loading, error, empty and offline states on every screen. |
| AC-13.5 | WHEN the user tries to sign out with unsynced actions, THE partner app SHALL warn them and show the count before allowing it. |
| AC-13.6 | IF the installed version is below the minimum supported version published by the API, THEN THE partner app SHALL ask the user to update and block new actions, but SHALL keep syncing already-queued actions. |

### FR-14 — Offline outbox skeleton (sync check)
**Story:** As a rider in a basement with no network, I want every action saved on my phone at once and sent when I'm back online, exactly once, with a visible status, so that I always know whether it was recorded (D4, INV-8).

| ID | Acceptance criterion |
|---|---|
| AC-14.1 | WHEN a cook or rider performs the "sync check" action, THE partner app SHALL first write it to the local outbox with a client-generated action ID (UUID), action type, payload, device time and account ID, and SHALL show "saved on phone" immediately whatever the network state. |
| AC-14.2 | WHILE the device is online, THE partner app SHALL send queued actions in device-time order with `Idempotency-Key` set to the client action ID. It SHALL retry with backoff and never block the UI on the network. |
| AC-14.3 | THE partner app SHALL show each action's state (`saved on phone`, `sending`, `synced`, `failed – needs attention`) and, on the home screen, the number of unsynced actions and the age of the oldest. |
| AC-14.4 | THE partner app SHALL keep queued actions through airplane mode on/off, app kill, force-stop and device reboot. No action SHALL be lost. |
| AC-14.5 | WHEN the API receives an action whose idempotency key it has already processed with the same payload, THE SYSTEM SHALL return the original result and create no second effect (INV-8). |
| AC-14.6 | IF the API receives a known idempotency key with a different payload, THEN THE SYSTEM SHALL respond `409` `IDEMPOTENCY_KEY_REUSED` and create no effect. IF a field-app mutation has no `Idempotency-Key`, THEN THE SYSTEM SHALL respond `400`. |
| AC-14.7 | THE SYSTEM SHALL store both the device time and the server receive time of every field action. IF the device time is ahead of server time by more than the skew threshold (§9.3), THEN THE SYSTEM SHALL accept the action and flag it as clock-skewed. |
| AC-14.8 | THE partner app SHALL send a queued action only under the account that created it. IF another account signs in on a device holding unsynced actions, THEN those actions SHALL be kept, not sent under the new account, and sent when their owner signs in again. |
| AC-14.9 | WHEN the partner app is online, THE partner app SHALL report its outbox depth and the age of its oldest pending action to the API at least every 5 minutes (for FR-18). |

### FR-15 — Ops console shell
**Story:** As ops, finance or admin, I want one web console that shows me only my tools, so that the team stops running the day on WhatsApp groups (O1).

| ID | Acceptance criterion |
|---|---|
| AC-15.1 | THE ops console SHALL let only accounts with `ops`, `finance` or `admin` sign in (FR-4). |
| AC-15.2 | WHEN a staff user signs in, THE ops console SHALL show only the navigation allowed for their roles. In 001: admin gets Users, Settings (edit), Audit log, Deletion requests, Test message; ops and finance get Settings (view) and a placeholder home. |
| AC-15.3 | THE ops console SHALL show times in `Asia/Kolkata` and money through the shared formatter (FR-16), and handle loading, error and empty states on every screen. |
| AC-15.4 | WHEN a staff session expires (A-P14), THE ops console SHALL return to sign-in without losing the page the user was on. |

### FR-16 — Shared package
**Story:** As every module owner, I want contract types, money, calendar and diet vocabulary written once, so that the apps and the API can never disagree (ADR 0003).

| ID | Acceptance criterion |
|---|---|
| AC-16.1 | THE shared package SHALL expose types for the `docs/SPEC.md` shapes, roles and error codes, plus an API client. The API, all three apps and `tests/` SHALL use them. |
| AC-16.2 | THE shared package SHALL represent money as integer paise. IF a non-integer or unsafe integer amount is given, THEN it SHALL throw. The formatter SHALL render Indian grouping with `₹` and two decimals (`123450` → `₹1,234.50`; `12345650` → `₹1,23,456.50`; negatives with a leading minus). |
| AC-16.3 | THE shared calendar SHALL, from the `working_days` and `holidays` settings (A-C5), say whether a `service_date` is a working day, give the next and previous working day, list working days in a range, and give the `service_date` in `Asia/Kolkata` for a UTC instant. It SHALL take an injected clock and give the same answer whatever the device or server time zone. |
| AC-16.4 | THE shared package SHALL expose the diet vocabulary (allergens per A-D2, diets per A-D2/A-D3) and a compatibility function stub that **fails closed**: until specs 002/003 implement it, it SHALL return "not compatible" for every input (INV-3). |
| AC-16.5 | THE shared package SHALL expose the account states and allowed transitions (FR-5) as shared enums. |
| AC-16.6 | THE shared package SHALL contain only pure functions with no I/O, and SHALL have 100 % line and branch unit-test coverage. |

### FR-17 — Scheduled jobs
**Story:** As the FDE, I want jobs that run at a wall-clock time in India, exactly once per occurrence, and can be safely re-run, so that the cutoff (004) and payout (006) jobs are built on a tested base.

| ID | Acceptance criterion |
|---|---|
| AC-17.1 | THE SYSTEM SHALL schedule jobs by wall-clock time in `Asia/Kolkata` (e.g. daily at 21:00 IST), independent of the server time zone. |
| AC-17.2 | WHILE more than one API or worker instance is running, THE SYSTEM SHALL execute each scheduled occurrence effectively once. Re-running an occurrence SHALL create no duplicate effect. |
| AC-17.3 | THE SYSTEM SHALL give every job an injected clock, so tests set the time rather than wait. |
| AC-17.4 | IF a job fails or misses its scheduled occurrence, THEN THE SYSTEM SHALL retry it under its policy, record the run (status, duration, attempt) and alert the FDE once retries are exhausted. |
| AC-17.5 | THE SYSTEM SHALL run a heartbeat job that records one run per occurrence, as proof of AC-17.1 to AC-17.4. |

### FR-18 — Observability
**Story:** As the FDE, I want health checks, error tracking, clean logs, a dashboard and alerts, so that I find problems before ops or customers do.

| ID | Acceptance criterion |
|---|---|
| AC-18.1 | THE API SHALL expose an unauthenticated liveness check and a readiness check (database reachable, migrations current). Neither SHALL reveal internal details. |
| AC-18.2 | THE API SHALL expose a version endpoint returning the release version, commit, latest migration and environment. Each app SHALL show its release version on its profile or about screen. |
| AC-18.3 | WHEN an unhandled error occurs in the API, customer app, partner app or ops console, THE SYSTEM SHALL report it to error tracking, tagged with release and environment, with personal data removed. |
| AC-18.4 | THE SYSTEM SHALL write structured logs (time, level, module, correlation ID, account ID). Logs SHALL never contain phone numbers, names, addresses, diet data, bank details, OTP codes or tokens. An automated test SHALL send known synthetic personal data through the API and assert it appears in no log line and no error event. |
| AC-18.5 | THE SYSTEM SHALL provide a dashboard with: request rate, error rate and p95 latency; database CPU, storage and connections; job runs; notification sends by channel and status; and **unsynced partner actions** (devices with pending actions, total pending, age of oldest pending as reported per AC-14.9, and sync lag = receive time − device time). |
| AC-18.6 | WHEN an alert threshold (§9.3) is crossed, THE SYSTEM SHALL notify the FDE's on-call channel. Alerts cover at least: API not ready, 5xx error rate, database storage, backup failure, job failure, OTP send failure rate, and oldest unsynced partner action older than 30 minutes (threshold from A-O1). |

### FR-19 — Privacy baseline
**Story:** As a person using Dabba, I want to know what data is collected and why, choose optional uses, and ask for my account to be deleted, so that my data is handled as the DPDP Act requires.

| ID | Acceptance criterion |
|---|---|
| AC-19.1 | WHEN a person signs up (customer app) or first signs in (partner app, including admin-created riders), THE SYSTEM SHALL show the privacy notice (purposes, data collected, grievance contact per A-P10). It SHALL record consent per purpose with notice version, time and app. The required service purpose must be accepted to continue. WhatsApp messaging opt-in SHALL be a separate choice that is not pre-selected. |
| AC-19.2 | WHEN the privacy notice version changes, THE SYSTEM SHALL ask each user to accept the new version at their next sign-in. |
| AC-19.3 | WHEN a user withdraws an optional consent in their profile, THE SYSTEM SHALL apply it immediately and write an audit record. |
| AC-19.4 | WHEN a user requests account deletion (customer or partner app), THE SYSTEM SHALL record the request with time and state `requested`, confirm receipt to the user, and list it for admins in the ops console. Anonymisation is out of scope for 001; requests are handled per A-P11. |
| AC-19.5 | THE SYSTEM SHALL store personal data (database, backups, file storage) only in the India region. Third-party tools outside India SHALL receive no personal data (A-P9). |

## 5. Non-functional requirements
NFR-1, NFR-3, NFR-6 and NFR-7 are reused from [docs/SDD.md](../../docs/SDD.md) §3.2. NFR-8 to NFR-18 are new. Their targets are **architect proposals for approval with this spec**, not client statements.

| ID | Requirement | Target |
|---|---|---|
| NFR-1 | Launch scale (reused) | Infra, database and rate limits sized for 2,000 subscribers / 50 cooks, designed for 5,000 / 100 (A-S1); ~2,200 accounts at launch |
| NFR-3 | Field actions work with no network (reused; skeleton in 001) | 100 % of sync-check actions recordable offline; 0 lost and 0 duplicated after replay (AC-14.4, AC-14.5) |
| NFR-6 | Low-end Android (reused) | Partner app runs on Android 9+, 2 GB RAM (A-R5) |
| NFR-7 | Personal data per DPDP Act (reused) | §8; AC-18.4 and AC-19.x pass |
| NFR-8 | PR feedback time | Required CI statuses finish in ≤ 10 min median, ≤ 20 min p95 |
| NFR-9 | Delivery speed and rollback | Merge to staging live ≤ 20 min; production rollback to the previous release ≤ 15 min |
| NFR-10 | Recovery | RPO ≤ 5 min (point-in-time recovery, ≥ 7 days retention); RTO ≤ 4 h; restore drill passed before launch and quarterly |
| NFR-11 | API availability | ≥ 99.5 % monthly; ≥ 99.9 % during the weekday lunch operating window 09:00–14:00 IST |
| NFR-12 | API latency at NFR-1 load | p95 ≤ 300 ms for reads, ≤ 500 ms for writes (excluding third-party calls) |
| NFR-13 | OTP delivery | ≥ 95 % of OTPs delivered within 30 s (from provider delivery reports) |
| NFR-14 | Customer web performance | Largest Contentful Paint ≤ 3 s on a mid-range Android over simulated slow 4G; initial JS ≤ 300 KB gzipped |
| NFR-15 | Partner app on low-end devices | Cold start ≤ 5 s and install size ≤ 40 MB on an Android 9 / 2 GB device; touch targets ≥ 48 dp; body text ≥ 16 sp |
| NFR-16 | Audit log query | Filtered audit query returns the first page in ≤ 2 s with 1 million audit records |
| NFR-17 | Security baseline | TLS 1.2+ everywhere; no critical/high known vulnerabilities in deployed dependencies; OTP brute force bounded by AC-4.3/4.4 |
| NFR-18 | Settings propagation | A settings change is in effect in every API instance within 60 s (AC-8.9) |

## 6. Invariants touched
| INV | How this feature could break it / what foundation provides |
|---|---|
| [INV-8](../../docs/domain/invariants.md) Idempotent field actions | **Touched directly.** The outbox and the server's idempotency handling are built here, for real, for the sync-check action. A replay that creates a second record, an outbox that loses an action on reboot, or a key reused with a different payload being accepted would break it. Proven by AC-14.4–14.6 and an offline replay test (queue offline, replay twice, one effect). |
| [INV-14](../../docs/domain/invariants.md) Audit | **Touched directly.** The audit capability is built here. An audit record that can be edited or deleted, a state change that commits without its audit record, or a module that forgets to call it would break it. AC-9.2, AC-9.3, AC-9.5. |
| [INV-13](../../docs/domain/invariants.md) Cook owns price and menu | **Prepared.** INV-13's "role guard + audit" is FR-7 + FR-9. A role check that only the app enforces, or a missing ownership check, would let later specs break it. AC-7.1, AC-7.3, AC-7.4. |
| [INV-1](../../docs/domain/invariants.md) Capacity | **Prepared, not enforced.** Foundation's migration tooling and database must support constraints, row locks and transactions inside one migration-managed schema, so spec 002/007 can enforce capacity in the same transaction as the write. Nothing assigns meals in 001. |
| [INV-3](../../docs/domain/invariants.md) Diet safety | **Prepared.** The shared diet vocabulary and a compatibility stub that **fails closed** (AC-16.4). A stub that returned "compatible" would make every later caller unsafe by default. |
| [INV-5](../../docs/domain/invariants.md) Books balance | **Prepared.** The shared money type is integer paise only (AC-16.2), and paise-valued settings are validated as integers (AC-8.5). The migration tool must support append-only tables (as used for audit, AC-9.3), which the ledger reuses in 003/006. No ledger in 001 (§7). |
| [INV-6](../../docs/domain/invariants.md) Changes before cutoff | **Prepared.** The shared Asia/Kolkata calendar (AC-16.3), the clock-injected scheduler (FR-17) and settings history (AC-8.8) are what spec 004's cutoff relies on. |
| [INV-10](../../docs/domain/invariants.md) Fault-based cost | **Prepared.** Every field action stores device time and receive time and flags clock skew (AC-14.7). Attribution in 008 depends on these timestamps. |
| [INV-11](../../docs/domain/invariants.md) One trial per person | **Prepared.** One account per normalised phone number (AC-5.5) is one of INV-11's match keys. |

Not touched: INV-2, INV-4, INV-7, INV-9, INV-12. Settings that later specs use to enforce INV-4/6/7 are stored here. Changing them is audited, but no rule reads them yet.

## 7. Money
**None.** Spec 001 moves no money: no payment, delivery charge, refund, compensation or payout. Razorpay (A-F1) arrives in 003.

**Ledger module skeleton: not in scope.** Reasons:
1. No posting rule exists until spec 003, and ADR 0005 is still `proposed`.
2. The chart of accounts is finalised with finance in 003/006 (A-C2, A-C3, A-C4, A-K7 are all ⚠ ledger-shape risks still unconfirmed).
3. A ledger with no postings would be untested speculative code, and the `ledger-change` checklist could not be applied to it.

What foundation does provide for money:
- the integer-paise money type and formatter (AC-16.2);
- integer validation of `*_paise` settings (AC-8.5);
- audited changes to money-shaping settings such as `commission_pct` and `ops_credit_limit_paise` (AC-8.4);
- append-only table support (AC-9.3).

The rounding rule in `packages/shared/money` is defined in 003 with the first per-meal posting, not here.

## 8. Privacy and data
Per [.claude/rules/privacy.md](../../.claude/rules/privacy.md) and SDD §5.5 classes.

| Data | Class | Purpose | Retention (assumption, Q-P12) | Who sees it |
|---|---|---|---|---|
| Phone number (normalised) | Personal | Sign-in, OTP, critical messages | Life of account; anonymised on deletion (later spec) | The account holder; admin (user management). Masked to last 4 in audit, logs never |
| Name | Personal | Greeting, support, later delivery | Life of account | The account holder; admin |
| OTP code | Secret | Sign-in | Hashed; expires per A-P14; purged within 24 h | Nobody (never displayed, logged or audited) |
| Session / device records (app, platform, app version, random app-install ID) | Personal (pseudonymous) | Sessions, revocation, outbox ownership | Session lifetime + 30 days | Account holder (own devices); admin |
| Consent records (purpose, notice version, time, app) | Personal | DPDP proof of consent | Life of account + legal retention (Q-P12) | Admin |
| Messaging opt-in/opt-out | Personal | Channel policy (ADR 0008) | Life of account | Admin |
| Notification records (type, channel, account ID, status, provider ID) | Personal (no content) | Delivery proof, fallback, cost | 180 days | Admin |
| Deletion requests | Personal | DPDP right to erasure | Kept as proof after processing | Admin |
| Audit records (before/after) | Personal (masked phone) | INV-14 | Retained (Q-P12); never edited | Admin |
| Sync-check actions (account ID, device time, receive time) | Personal (pseudonymous) | Prove outbox (INV-8) | 30 days | Account holder; admin |
| Outbox depth reports | Operational | Dashboard (FR-18) | 30 days | FDE dashboard (IDs only) |

- **Not collected in 001:** addresses, diet/allergy data, bank/UPI, FSSAI/PAN, photos, location, date of birth, gender.
- **Logs and error tracking:** no personal data (AC-18.4). Third-party tools outside India get none (AC-19.5, A-P9).
- **Messaging provider** is a data processor. It receives the phone number and the template variables (OTP code, test text). The processor agreement and data location are checked when the provider is chosen in design (A-P3).
- **Deletion:** recorded in 001 (AC-19.4). Anonymisation (keeping ledger entries for legal retention) is a later spec. Until then requests are processed manually within the A-P11 period.
- `privacy-check` skill applies to the design.

## 9. Open questions and assumptions

### 9.1 Existing assumptions this spec relies on
From [mvp-assumptions.md](../../docs/discovery/mvp-assumptions.md); questions in [open-questions.md](../../docs/discovery/open-questions.md).

| Q | What 001 uses it for | **Assumption** (configurable default) |
|---|---|---|
| Q-S1 | Sizing infra, rate limits, NFR-1 | **A-S1**: 50 cooks / 2,000 subscribers; design for 100 / 5,000 |
| Q-S2 | Timeline; why WhatsApp/DLT/Play setup starts now | **A-S2** ⚠ Risk: launch 2027-04-01 |
| Q-S3 | One production region, one city; `zones` setting (see Q-P17) | **A-S3**: one city, ≤ 5 pin-code zones, setting `zones` |
| Q-R5 | Partner app device target (AC-13.1, NFR-6, NFR-15) | **A-R5**: Android 9+, 2 GB RAM; no iOS |
| Q-C5 | Shared calendar (AC-16.3); settings `working_days`, `holidays` | **A-C5**: Mon–Fri; ops-maintained holiday list (admin edits in 001) |
| Q-D2, Q-D3 | Diet vocabulary in the shared stub (AC-16.4); setting `allergen_list` | **A-D2** ⚠ / **A-D3** ⚠: 8 allergens; veg, Jain (strict), eggetarian, non-veg |
| Q-O1 | Alert threshold for unsynced partner actions (AC-18.6); `alert_rules` setting (see Q-P17) | **A-O1**: unsynced > 30 min |
| Q-O2 | The WhatsApp Business number already used manually for support must not be the API sender (see Q-P3) | **A-O2** |
| Q-F1 | Not used in 001; hosting must not preclude Razorpay in 003 | **A-F1** ⚠ |
| Q-F4 | Staging and tests use synthetic data only (AC-2.2) | **A-F4** |
| Q-C1, Q-C2, Q-C3, Q-C4, Q-C6, Q-D1, Q-K3, Q-K4, Q-K5, Q-K7, Q-R1, Q-R2, Q-G1, Q-G2, Q-G3, Q-G4, Q-G5, Q-F3 | **Stored only** as setting defaults (AC-8.1); no rule reads them in 001 | **A-C1, A-C2 ⚠, A-C3 ⚠, A-C4 ⚠, A-C6, A-D1, A-K3, A-K4, A-K5, A-K7 ⚠, A-R1, A-R2, A-G1, A-G2, A-G3, A-G4, A-G5, A-F3**: values as in `docs/SPEC.md` "Business settings" |

⚠ Risk flags relevant here: **A-S2** (date) directly affects 001's schedule. The ledger/safety ⚠ rows are only stored as editable defaults in 001, so a client change is a settings edit, not rework.

### 9.2 New open questions for foundation (proposed)
Approved 2026-12-17 and added to `open-questions.md` / `mvp-assumptions.md` (`Q-P…` / `A-P…`, "P" for platform). Each proposed default is an **assumption** and is configurable where marked.

| Q | P | Question | Ask | **Proposed assumption** (default) |
|---|---|---|---|---|
| Q-P1 | P0 | Cloud provider preference? Does the client have an existing cloud account, credits or billing entity? | Aniruddha | **A-P1:** AWS, Mumbai region (`ap-south-1`): managed containers, managed PostgreSQL, managed secrets. Account owned by the client's legal entity, FDE has admin access. Final choice recorded as an ADR in the design. |
| Q-P2 | P0 | Domain name(s) for the customer app, ops console and API? Who owns the domain? | Aniruddha | **A-P2:** a client-owned domain with subdomains `app.` (customer), `ops.` (console), `api.`; staging on `staging-*` subdomains. Until it is bought, staging uses the provider's default hostnames. |
| Q-P3 | P0 | WhatsApp/SMS provider? Is there a DLT entity/sender ID and a Meta Business account? Should OTP go by SMS or WhatsApp? | Aniruddha, Rahul | **A-P3:** one provider offering both WhatsApp Business API and DLT SMS (shortlist per ADR 0008, picked in design on price, template approval time and delivery reports). A dedicated sender number, separate from the manual support number (A-O2). **OTP by SMS** (DLT OTP template), with "send on WhatsApp instead" offered. Critical WhatsApp→SMS fallback after `notification_fallback_sec` = `120`. |
| Q-P4 | P1 | Who owns the Google Play developer account (and later Apple)? | Aniruddha | **A-P4:** an organisation Play Console account under the client's legal entity (personal accounts face extra closed-testing requirements before production). Until it exists, the partner app is distributed to internal testers via EAS internal distribution. |
| Q-P5 | P2 | Is phone OTP enough for ops/finance/admin, or do they want Google Workspace SSO or a second factor? | Aniruddha | **A-P5:** phone OTP for all staff, with shorter staff sessions (A-P14). No SSO in MVP; revisit after launch. |
| Q-P6 | P1 | Which languages: Hindi, Marathi (depends on the city, A-S3), others? For which apps? | Rahul (cooks), Mitul (riders), Aniruddha | **A-P6:** English only at launch for all apps, with every string in a translation catalogue (AC-12.5, AC-13.4) so adding Hindi or a regional language is a content change. Hindi for the partner app is the first candidate if confirmed. |
| Q-P7 | P1 | Do riders use their own phones or Dabba-provided devices? | Mitul | **A-P7:** riders' own Android phones meeting A-R5; app installed from the internal/closed testing link; no device management. |
| Q-P8 | P1 | Who are the launch staff accounts and who is admin? Can ops (e.g. Mitul) create rider accounts? | Aniruddha, Rahul | **A-P8:** admins = Aniruddha + FDE; ops = Rahul + 2 team members + Mitul; finance = Shatakshi. Only admin creates staff and rider accounts in 001. |
| Q-P9 | P1 | Must all data stay in India, or may non-personal telemetry (error tracking, CI logs) use tools hosted elsewhere? | Aniruddha (legal) | **A-P9:** all personal data stored and processed in India. Third-party tools outside India receive no personal data (enforced by AC-18.4). |
| Q-P10 | P1 | Who drafts and approves the privacy notice, terms and consent text? Who is the grievance contact? | Aniruddha (legal) | **A-P10:** FDE writes placeholder text, versioned in the system; legal review before launch (together with A-D5's legal review); grievance contact = a named client person, to be supplied. |
| Q-P11 | P1 | Account deletion: how fast, and what must be kept? | Aniruddha (legal), Shatakshi | **A-P11:** request recorded and acknowledged at once; handled manually by admin within `deletion_response_days` = `30` until the anonymisation flow ships; ledger and audit entries kept (privacy rule). |
| Q-P12 | P2 | Retention periods for audit records, notification records and logs? | Shatakshi (with CA), Aniruddha | **A-P12:** audit records kept for the life of the system in MVP; notification records 180 days; application logs 30 days; error events 90 days; sync-check actions 30 days. |
| Q-P13 | P1 | Can one person hold several roles on one phone number (e.g. a cook who also subscribes, or a staff member who rides)? | Aniruddha, Rahul | **A-P13:** one account per phone number. Roles are a set: `subscriber` may be combined with anything. At most one of `cook` / `rider`. Staff roles (`ops`, `finance`, `admin`) may be combined with each other. |
| Q-P14 | P2 | Sign-in policy: Indian numbers only? Session length? | Aniruddha | **A-P14:** `+91` mobile numbers only. 6-digit OTP valid 5 min, at most 5 verify attempts. At most 3 sends per number per 15 min and 10 per day, plus per-device/network limits. Sessions: subscriber and partner 30 days sliding; staff 12 h. All are settings. |
| Q-P15 | P2 | May we deploy to production during lunch operations? | Rahul | **A-P15:** no production deploys on weekdays 10:00–14:00 IST except hotfixes with recorded approval (AC-2.7). |
| Q-P16 | P2 | Who gets platform alerts besides the FDE, and through which channel? | Aniruddha | **A-P16:** FDE only, by email and phone push from the monitoring tool. Ops alerts (A-O1) are spec 009. |
| Q-P17 | P1 | `zones` (A-S3) and `alert_rules` (A-O1) are settings in `mvp-assumptions.md` but missing from the `docs/SPEC.md` settings table. Add them in 001? | user (lead) | **A-P17:** yes, store both in 001. `zones` starts empty until ops defines the city's pin codes (A-S3); `alert_rules` default = the A-O1 list. They are not used until 003/009. |

### 9.3 Engineering defaults (architect proposals, not client questions)
Configurable. Approve or change these with this spec.

| Default | Value |
|---|---|
| Clock-skew flag threshold for field actions (AC-14.7) | device time > 5 min ahead of server |
| Outbox depth report interval (AC-14.9) | every 5 min while online |
| FDE alert thresholds (AC-18.6) | API not ready > 2 min; 5xx > 2 % over 5 min; DB storage > 80 %; any backup failure; job retries exhausted; OTP send failure > 10 % over 10 min; oldest unsynced partner action > 30 min (A-O1) |
| Settings propagation (AC-8.9) | ≤ 60 s |
| Point-in-time-recovery retention (AC-3.1) | ≥ 7 days |
| Restore drill (AC-3.2) | before launch, then quarterly |

### 9.4 Scope decisions (approved 2026-12-17: all four as written, FR-17 kept)
1. **FR-17 Scheduled jobs** is an addition to the requested scope. It belongs here because the job-queue choice is reserved for spec 001 (ADR 0004, `docs/adr/README.md`), and the first real job (cutoff, 004) is invariant-critical (INV-6). Drop it and the choice moves to 004.
2. **Ledger skeleton** is excluded (§7).
3. **Holiday editing by ops** (A-C5) is deferred to 004. In 001 the `holidays` setting is admin-only, like every setting in `docs/SPEC.md`.
4. **Diet vocabulary vs `allergen_list` setting.** The shared code has a fixed vocabulary while the setting is editable. How a newly added allergen reaches the shared rules is a design question for 002/003, not 001.

## 10. Approval
- [x] Requirements approved by the user (2026-12-17, nikhiltidke-coditas), including NFR-8…NFR-18 targets and §9.3 engineering defaults
- [x] New questions Q-P1 … Q-P17 and assumptions A-P1 … A-P17 approved and added to `open-questions.md` / `mvp-assumptions.md` (2026-12-17)
