# Lifecycles (draft state machines)

**Status:** draft · **Updated:** 2026-12-17. These are starting points for design; each is finalised in the spec that builds it. Invalid transitions return **409**.

## Subscription
```mermaid
stateDiagram-v2
  [*] --> trial: trial eligible (INV-11)
  [*] --> pending_payment
  trial --> pending_payment: convert
  trial --> ended: trial over, no payment
  pending_payment --> active: payment captured (wallet credited)
  active --> paused: pause range starts
  paused --> active: pause range ends
  active --> ending: cancel requested / not renewed
  ending --> ended: period over, wallet settled (refund or carry, Q-C3)
  ended --> [*]
```

## Meal order (one member, one day)
```mermaid
stateDiagram-v2
  [*] --> planned: day in subscription, not skipped
  planned --> skipped: skip before cutoff (free)
  planned --> confirmed: cutoff passes (price snapshot INV-7, wallet hold)
  confirmed --> late_skipped: skip after cutoff (policy Q-C2)
  confirmed --> reassigned: cook cancels → backup cook (INV-1, INV-3)
  reassigned --> confirmed
  confirmed --> ready: cook marks ready
  ready --> picked_up: rider scans pickup
  picked_up --> delivered: drop / reception handoff
  confirmed --> failed: no cook could serve (INV-2 incident)
  picked_up --> failed: lost / spoiled
  delivered --> [*]: charge captured (INV-4)
  failed --> [*]: compensation
```

## Cook day
`open` (taking orders up to capacity) → `locked` (cutoff; orders fixed) → `cooking` → `handed_over`; any time before `handed_over` → `cancelled` (triggers reassignment).

## Box custody
`in_stock` → `with_cook` → `with_rider` → `with_customer` → `with_rider` (return) → `in_stock`; any → `lost` (after N days without a return scan, Q-R2).

## Incident
`open` → `attributed` (cook | rider | dabba | customer) → `compensated` → `closed`; `attributed` → `disputed` → `attributed`.

## Payout (weekly)
`draft` (computed from ledger) → `approved` (finance) → `paid` (bank/UPI reference) → `reconciled`; `paid` → `failed` → `draft`.
