# Domain rules

Source of truth: `docs/domain/invariants.md`. These are the ones code most often breaks.

- **Capacity (INV-1).** Any code that assigns a meal order to a cook (allocation, reassignment, ops override, redirect) checks capacity in the same DB transaction as the write, with a lock or constraint. "Check then write" in two steps is a bug.
- **Diet (INV-3).** Any code that assigns a dish or cook to a member calls the shared diet check, server-side. Allergen conflict is never overridable, including by ops. Use the `diet-safety-check` skill.
- **Guarantee (INV-2).** A meal order that cannot be served is never silently dropped: it becomes an incident and ops is alerted.
- **Cutoff (INV-6).** Customer changes compare the request's server receive time with the cutoff for that `service_date` in `Asia/Kolkata`. After cutoff → late-change policy, never a silent ignore.
- **Price snapshot (INV-7).** Read the price from the meal order, never from the cook's current menu, for anything after confirmation.
- **Idempotency (INV-8).** Field actions carry a client ID; handlers are safe to replay.
- **Box custody (INV-9).** Every handoff is a custody event; no box without a holder.
- **Fault attribution (INV-10).** Decided from recorded event timestamps (`ready_at`, `picked_up_at`, `delivered_at`) and the policy, not from free text.
- **Unknowns.** If a rule depends on an open question, use its MVP assumption from `docs/discovery/mvp-assumptions.md` (cite the `A-…` ID in the spec and in a code comment) and read it from settings, never a constant. Never invent a value that isn't in that file.
