# Dabba — API and data contract

Single source of truth for apps and API. **Empty until spec 001 is approved.** Change only through `/plan` (lead applies approved diffs). Words follow `docs/domain/glossary.md`.

## Stack
_Set by spec 001 (ADR 0004)._

## Roles
| Role | App | Can |
|---|---|---|
| `subscriber` | customer | manage own subscriptions, members, schedule, wallet |
| `cook` | cook | manage own menu, capacity, prices; see own day's meal orders and constraints |
| `rider` | rider | see and act on own run for today |
| `ops` | ops | run the day: reassign, incidents, cooks, riders, boxes |
| `finance` | ops | ledger, refunds, payouts, reports |
| `admin` | ops | everything, settings, users |

## Conventions
- Money: integer `*_paise`. Time: UTC ISO-8601; `service_date` = `YYYY-MM-DD` in `Asia/Kolkata`.
- Errors: `{ "error": { "code": "…", "message": "…" } }` — 400, 401, 403, 404, 409, 422, 429.
- Field-app mutations: `Idempotency-Key` header.

## Error codes
| Code | Status | Meaning |
|---|---|---|
| `CAPACITY_EXCEEDED` | 409 | Would exceed a cook's declared capacity (INV-1) |
| `DIET_CONFLICT` | 409 | Dish conflicts with a member's allergens/diet (INV-3) |
| `AFTER_CUTOFF` | 409 | Change requested after cutoff; late policy applies (INV-6) |
| `TRIAL_NOT_ELIGIBLE` | 409 | Trial already used (INV-11) |

## Data model
_Added by specs._

## Endpoints
| Method | Path | Roles | Request → Response | Errors |
|---|---|---|---|---|

## Object shapes
_Added by specs._

## Events
_Domain events and push notifications, added by specs._

## Runtime configuration
| Var / setting | Default | Notes |
|---|---|---|
| `TZ_BUSINESS` | `Asia/Kolkata` | Business day and cutoff calculations |

### Business settings (MVP assumptions — `docs/discovery/mvp-assumptions.md`)
Stored in the database, editable by `admin` in the ops console, audited. Code reads them; never hardcode.

| Setting | Default | Assumption |
|---|---|---|
| `cutoff_time` | `21:00` (previous day) | A-C1 |
| `late_skip_until` | `07:00` | A-C2 |
| `late_skip_fee_pct` | `50` | A-C2 |
| `free_late_skips_per_cycle` | `2` | A-C2 |
| `refund_days` | `7` | A-C3 |
| `cycle_meals` | `20` | A-C4 |
| `working_days` | `MON-FRI` | A-C5 |
| `holidays` | ops-maintained list | A-C5 |
| `max_saved_addresses` | `3` | A-C6 |
| `max_members` | `6` | A-D1 |
| `allergen_list` | peanut, tree_nut, dairy, gluten, soy, sesame, egg, mustard | A-D2 |
| `backup_buffer_pct` | `10` | A-K3 |
| `price_notice_days` | `7` | A-K4 |
| `payout_weekday` | `MON` | A-K5 |
| `commission_pct` | `15` | A-K7 |
| `delivery_window` | `12:00-13:00` | A-R1 |
| `late_grace_min` | `15` | A-R1 |
| `box_lost_after_days` | `3` | A-R2 |
| `box_value_paise` | `25000` | A-R2 |
| `trial_days` | `3` | A-G1 |
| `referral_enabled` | `false` | A-G2 |
| `compensation_table` | late 15–45 min 25 %, >45 min/missing 100 %, wrong-safe 50 %, diet conflict 100 % | A-G3 |
| `dispute_hours` | `48` | A-G4 |
| `ratings_enabled` | `false` | A-G5 |
| `ops_credit_limit_paise` | `50000` | A-F3 |
| `zones` | empty (ops defines pin codes) | A-S3, A-P17 |
| `alert_rules` | the A-O1 list | A-O1, A-P17 |
| `notification_fallback_sec` | `120` | A-P3 |
| `deletion_response_days` | `30` | A-P11 |
| `otp_length` | `6` | A-P14 |
| `otp_ttl_sec` | `300` | A-P14 |
| `otp_max_verify_attempts` | `5` | A-P14 |
| `otp_max_sends_15min` | `3` | A-P14 |
| `otp_max_sends_day` | `10` | A-P14 |
| `session_days_subscriber_partner` | `30` (sliding) | A-P14 |
| `session_hours_staff` | `12` | A-P14 |
