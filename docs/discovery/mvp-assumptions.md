# MVP assumptions

**Status:** assumed by FDE, **not confirmed by the client** · **Updated:** 2026-12-17
Each row answers one question in [open-questions.md](open-questions.md) so the MVP can move ahead. Rules:
- Specs cite the `A-…` ID wherever they rely on an assumption.
- Anything with a **Setting** is a runtime setting (ops console → Settings), not a constant, so a client answer is a config change, not a redeploy.
- When the client confirms or changes an answer: update the row (`✅ confirmed` or the new value, who, date), mark the question in `open-questions.md`, and run `/discovery` to find affected specs.
- **Risk** marks assumptions that are expensive to change later. Confirm them first.

## Scale and timeline
| ID | Q | MVP assumption | Setting | Risk |
|---|---|---|---|---|
| A-S1 | Q-S1 | **50 cooks**, 2,000 subscribers (~40 meals/cook/day). Design for 100 cooks / 5,000 subs | — | |
| A-S2 | Q-S2 | Launch target **2027-04-01** (≈ 14 weeks incl. 2–4 week pilot parallel run) | — | ⚠ |
| A-S3 | Q-S3 | **One city**, serviceable zones defined by pin code (≤ 5 zones at launch) | `zones` | |
| A-S4 | Q-S4 | **Lunch only** | — | |
| A-S5 | Q-S5 | Riders are Dabba contract riders, paid per run (not via ledger payouts in MVP; tracked only). ~1 rider per 40 meals | — | |

## Subscription, cutoff and refunds
| ID | Q | MVP assumption | Setting | Risk |
|---|---|---|---|---|
| A-C1 | Q-C1 | Cutoff **21:00 IST the previous day**, same for all cooks | `cutoff_time` = `21:00` | |
| A-C2 | Q-C2 | **Late skip** allowed until **07:00 IST** on the day. Customer is charged **50 %** of the meal price; it goes **100 % to the cook** (ingredient cost, no commission). Each member gets **2 free late skips per cycle**, where Dabba pays the cook's 50 % instead. After 07:00, no skip: the meal is delivered and charged | `late_skip_until` = `07:00`, `late_skip_fee_pct` = `50`, `free_late_skips_per_cycle` = `2` | ⚠ ledger |
| A-C3 | Q-C3 | Unused wallet balance **carries forward** to the next cycle. On cancellation, it is **refunded to the original payment method** within 7 days | `refund_days` = `7` | ⚠ ledger |
| A-C4 | Q-C4 | A subscription is a **cycle of 20 working days**, prepaid (price × 20 × members). Wallet is charged per meal delivered (ADR 0007). Renewal is a manual payment with reminders (no AutoPay in MVP) | `cycle_meals` = `20` | ⚠ |
| A-C5 | Q-C5 | Working days **Mon–Fri**. Holiday calendar maintained by ops (no lunch, no charge). A cook's own planned day off (≥ 2 days notice) → her subscribers go to a backup cook | `working_days`, `holidays` | |
| A-C6 | Q-C6 | Redirect only to a **saved address** (max 3 per member) inside a serviceable zone | `max_saved_addresses` = `3` | |
| A-C7 | Q-C7 | Switching cook is allowed, effective from the next day after cutoff, if the new cook has capacity | — | |

## Shared subscriptions and diet
| ID | Q | MVP assumption | Setting | Risk |
|---|---|---|---|---|
| A-D1 | Q-D1 | **One payer** per subscription; up to **6 members**; each member can skip on their own and have their own saved address (same zone) | `max_members` = `6` | |
| A-D2 | Q-D2 | Diet profile **per member**. Allergens: peanut, tree nut, dairy, gluten, soy, sesame, egg, mustard. Diets: veg, Jain, eggetarian, non-veg | `allergen_list` | ⚠ safety |
| A-D3 | Q-D3 | **Strict Jain**: no onion, garlic or root vegetables (potato, carrot, beetroot, radish, ginger, …) | — | ⚠ safety |
| A-D4 | Q-D4 | If no cook in the zone can safely serve a member, the **subscription is refused** and the customer joins a waitlist | — | |
| A-D5 | Q-D5 | Cook tags allergens/diet per dish and **attests** on every menu publish. Untagged dish = unsafe. Liability wording in T&C, legal review before launch | — | ⚠ legal |

## Cooks
| ID | Q | MVP assumption | Setting | Risk |
|---|---|---|---|---|
| A-K1 | Q-K1 | Capacity = **total meals per day** (not per dish). Can increase any time; can decrease only before cutoff and never below meals already planned. Locked at cutoff | — | |
| A-K2 | Q-K2 | Cook can cancel a day any time. No money penalty in MVP. Cancellations after cutoff are tracked as a reliability metric and alert ops immediately | — | |
| A-K3 | Q-K3 | **On-demand backup**: cooks declare optional "extra meals I can take" per day. Reassignment uses that spare capacity in the same zone, diet-safe. Target buffer 10 % of zone demand. If the backup cook is pricier, **Dabba pays the difference**; the customer keeps the snapshot price | `backup_buffer_pct` = `10` | |
| A-K4 | Q-K4 | Cook price changes apply to **new subscribers immediately** and to existing ones **from their next cycle**, with ≥ 7 days notice | `price_notice_days` = `7` | |
| A-K5 | Q-K5 | Payouts **every Monday** for meals delivered Mon–Sun of the previous week, by bank/UPI transfer via the gateway's payouts API. Deductions: commission (netted per meal) and fault costs (A-G4) | `payout_weekday` = `MON` | |
| A-K6 | Q-K6 | Onboarding needs **FSSAI basic registration** (number + expiry), PAN + bank/UPI, a kitchen photo, and ops approval. Kitchen visit is manual, outside the system | — | |
| A-K7 | Q-K7 | Commission **15 % of meal price**, same for all cooks. Prices are GST-inclusive. Dabba bears gateway fees. GST treatment to be confirmed with a CA before launch | `commission_pct` = `15` | ⚠ ledger/tax |

## Delivery and boxes
| ID | Q | MVP assumption | Setting | Risk |
|---|---|---|---|---|
| A-R1 | Q-R1 | Delivery window **12:00–13:00 IST**; **late** = delivered after **13:15** | `delivery_window`, `late_grace_min` = `15` | |
| A-R2 | Q-R2 | **Dabba owns the boxes**. No customer deposit in MVP. Box with no return scan for 3 working days → `lost`, valued at ₹250, absorbed by Dabba (custody report shows who held it) | `box_lost_after_days` = `3`, `box_value_paise` = `25000` | |
| A-R3 | Q-R3 | Reception handoff proof = **photo + receptionist name**; the member is notified. No OTP in MVP | — | |
| A-R4 | Q-R4 | Empty box collected at the **next day's drop**; it returns to the cook at the next pickup; **cook washes** | — | |
| A-R5 | Q-R5 | Cook and rider apps: **Android 9+, 2 GB RAM**. No iOS for cook/rider | — | |

## Growth, quality and compensation
| ID | Q | MVP assumption | Setting | Risk |
|---|---|---|---|---|
| A-G1 | Q-G1 | Trial = **3 free working days**, **once per person**, matched on phone number, device ID and normalised delivery address. Dabba pays the cook normally for trial meals | `trial_days` = `3` | |
| A-G2 | Q-G2 | Referral: **₹200 wallet credit to each side** after the referee's 5th delivered paid meal. **Off at launch** | `referral_enabled` = `false` | |
| A-G3 | Q-G3 | Compensation as **wallet credit** (not cash): late 15–45 min → 25 %; late > 45 min or missing → 100 %; wrong but diet-safe → 50 %; diet conflict → 100 % + high-severity incident | `compensation_table` | |
| A-G4 | Q-G4 | System **proposes** fault from timestamps: cook marked ready after the planned pickup time → cook; picked up on time but delivered late → rider; otherwise → Dabba. **Ops confirms.** Disputes within 48 h, via ops. In MVP, cook fault is deducted from the payout; rider fault is recorded only | `dispute_hours` = `48` | |
| A-G5 | Q-G5 | Ratings per meal (1–5, optional). New cooks get preference for 30 days. **Ratings and ranking off at launch** | `ratings_enabled` = `false` | |

## Operations and finance
| ID | Q | MVP assumption | Setting | Risk |
|---|---|---|---|---|
| A-O1 | Q-O1 | Ops alerts (on the ops console + push to ops phones): meal orders unassigned 30 min after cutoff, any cook cancellation, cook not ready by 11:15, pickup not done by 11:45, rider actions unsynced > 30 min, late delivery | `alert_rules` | |
| A-O2 | Q-O2 | Support: in-app "report a problem" + a WhatsApp Business number handled manually by ops | — | |
| A-F1 | Q-F1 | **Razorpay** (UPI, cards, refunds; RazorpayX for payouts). Hosted checkout. No AutoPay in MVP | — | ⚠ vendor |
| A-F2 | Q-F2 | Monthly **Tally-compatible CSV** export. Reports: wallet liability roll-forward, cook payable, commission revenue, gateway settlement reconciliation, refunds | — | |
| A-F3 | Q-F3 | Ops can issue credits up to **₹500 per incident**; above that, and all cash refunds, need finance | `ops_credit_limit_paise` = `50000` | |
| A-F4 | Q-F4 | Synthetic data until anonymised pilot data arrives | — | |

## Platform (spec 001, approved 2026-12-17)
| ID | Q | MVP assumption | Setting | Risk |
|---|---|---|---|---|
| A-P1 | Q-P1 | AWS, Mumbai region (`ap-south-1`): managed containers, managed PostgreSQL, managed secrets. Account owned by the client's legal entity, FDE has admin access. Final choice recorded as an ADR in the design. | — | ⚠ vendor |
| A-P2 | Q-P2 | a client-owned domain with subdomains `app.` (customer), `ops.` (console), `api.`; staging on `staging-*` subdomains. Until it is bought, staging uses the provider's default hostnames. | — |  |
| A-P3 | Q-P3 | one provider offering both WhatsApp Business API and DLT SMS (shortlist per ADR 0008, picked in design on price, template approval time and delivery reports). A dedicated sender number, separate from the manual support number (A-O2). **OTP by SMS** (DLT OTP template), with "send on WhatsApp instead" offered. Critical WhatsApp→SMS fallback after `notification_fallback_sec` = `120`. | `notification_fallback_sec` = `120` | ⚠ vendor |
| A-P4 | Q-P4 | an organisation Play Console account under the client's legal entity (personal accounts face extra closed-testing requirements before production). Until it exists, the partner app is distributed to internal testers via EAS internal distribution. | — |  |
| A-P5 | Q-P5 | phone OTP for all staff, with shorter staff sessions (A-P14). No SSO in MVP; revisit after launch. | — |  |
| A-P6 | Q-P6 | English only at launch for all apps, with every string in a translation catalogue (AC-12.5, AC-13.4) so adding Hindi or a regional language is a content change. Hindi for the partner app is the first candidate if confirmed. | — |  |
| A-P7 | Q-P7 | riders' own Android phones meeting A-R5; app installed from the internal/closed testing link; no device management. | — |  |
| A-P8 | Q-P8 | admins = Aniruddha + FDE; ops = Rahul + 2 team members + Mitul; finance = Shatakshi. Only admin creates staff and rider accounts in 001. | — |  |
| A-P9 | Q-P9 | all personal data stored and processed in India. Third-party tools outside India receive no personal data (enforced by AC-18.4). | — |  |
| A-P10 | Q-P10 | FDE writes placeholder text, versioned in the system; legal review before launch (together with A-D5's legal review); grievance contact = a named client person, to be supplied. | — |  |
| A-P11 | Q-P11 | request recorded and acknowledged at once; handled manually by admin within `deletion_response_days` = `30` until the anonymisation flow ships; ledger and audit entries kept (privacy rule). | `deletion_response_days` = `30` |  |
| A-P12 | Q-P12 | audit records kept for the life of the system in MVP; notification records 180 days; application logs 30 days; error events 90 days; sync-check actions 30 days. | — |  |
| A-P13 | Q-P13 | one account per phone number. Roles are a set: `subscriber` may be combined with anything. At most one of `cook` / `rider`. Staff roles (`ops`, `finance`, `admin`) may be combined with each other. | — |  |
| A-P14 | Q-P14 | `+91` mobile numbers only. 6-digit OTP valid 5 min, at most 5 verify attempts. At most 3 sends per number per 15 min and 10 per day, plus per-device/network limits. Sessions: subscriber and partner 30 days sliding; staff 12 h. All are settings. | `otp_*`, `session_*` (see SPEC.md) |  |
| A-P15 | Q-P15 | no production deploys on weekdays 10:00–14:00 IST except hotfixes with recorded approval (AC-2.7). | — |  |
| A-P16 | Q-P16 | FDE only, by email and phone push from the monitoring tool. Ops alerts (A-O1) are spec 009. | — |  |
| A-P17 | Q-P17 | yes, store both in 001. `zones` starts empty until ops defines the city's pin codes (A-S3); `alert_rules` default = the A-O1 list. They are not used until 003/009. | `zones`, `alert_rules` |  |

## Confirm these first (expensive if wrong)
A-C2, A-C3, A-C4, A-K7 (money/ledger shape) · A-D2, A-D3, A-D5 (safety/legal) · A-F1, A-P1, A-P3 (vendor/accounts) · A-S2 (date).
