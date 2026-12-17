---
name: offline-action
description: Adds a field action that must work without network in the Dabba partner app (rider actions and cook day actions) — pickup scan, drop, reception handoff with photo, box return, mark ready, cancel day — via a local outbox with client IDs, device timestamps, idempotent server handling, conflict rules and visible sync state. Use when adding or changing any rider/cook action, or when "no network", "basement", "sync" or "app hangs" comes up.
---

# Offline-first field action (ADR 0006, INV-8)

Context: riders work in IT-park basements with no network (discovery D4). The rider must always see whether an action is **saved on phone**, **sending** or **synced**.

## Client (`apps/partner`: outbox in `src/shell/`, actions in `src/rider/` and `src/cook/`)
1. The action is written to the local outbox first: `{client_action_id (UUID), type, payload, device_time, run_id, attempt}`. The UI updates immediately from local state.
2. A sync worker sends queued actions in order when online, with `Idempotency-Key: <client_action_id>`, retrying with backoff. Never block the UI on the network.
3. Show sync state per action and a count of unsynced actions on the run screen. Warn before logout with unsynced actions.
4. The day's run (pickups, drops, addresses, box IDs, diet labels) is downloaded before the rider leaves the first kitchen, so every screen works offline.
5. Photos (reception handoff proof) are compressed and queued separately; the action syncs without waiting for the photo.

## Server (services/api)
1. Store `client_action_id` with a `UNIQUE` constraint; a replay returns the original result (200, same body).
2. Record both `device_time` (when it happened; used for fault attribution INV-10) and `received_at`. Reject device times far in the future; flag large clock skew.
3. **Conflict rules** (write them in the spec): e.g. a `delivered` arriving after ops marked the meal `failed` → keep `delivered`, close the incident, reverse compensation via the ledger.
4. Actions out of order (drop before pickup synced) are accepted if the lifecycle allows it after replaying the queue in `device_time` order.

## Tests
Queue offline → sync → replay the same batch → exactly one effect. Out-of-order batch. Conflict with an ops action. Clock skew flag.

## Checklist
- [ ] Outbox write first; sync state visible
- [ ] Idempotency key unique server-side; replay returns same result
- [ ] device_time + received_at stored
- [ ] Conflict rules in spec and tested
- [ ] Run data cached for offline
