# Open questions for the client

**Updated:** 2026-12-17 · Source: [discovery call #1](2026-12-17-discovery-call.md)
Answer these in the follow-up call. Each answer goes into the relevant spec's `requirements.md`; this file keeps the record. Mark answered ones `✅ <answer> (who, date)`.

> **MVP status (2026-12-17):** every question below has a working assumption in [mvp-assumptions.md](mvp-assumptions.md) (`A-…`, same suffix as the question). Questions stay **open** until the client confirms; specs build on the assumptions.

Priority: **P0** blocks the first spec · **P1** blocks a later spec · **P2** can default and revisit.

## Scale and timeline
| ID | P | Question | Ask |
|---|---|---|---|
| Q-S1 | P0 | Launch with **15 or 50 cooks**? (2,000 subs / 15 cooks ≈ 133 meals/cook/day) | Aniruddha, Rahul |
| Q-S2 | P0 | Target **launch date**? (the call cut off at "can we get it by…") | Aniruddha |
| Q-S3 | P0 | One city? Which areas / pin codes? | Aniruddha, Mitul |
| Q-S4 | P1 | Lunch only, or dinner / breakfast later? | Aniruddha |
| Q-S5 | P1 | Riders: own staff, gig, or a 3PL partner? How many at launch? | Mitul |

## Subscription, cutoff and refunds
| ID | P | Question | Ask |
|---|---|---|---|
| Q-C1 | P0 | What is the **cutoff** for skip / pause / redirect (e.g. 9 pm previous day)? Same for all cooks? | Rahul |
| Q-C2 | P0 | **Late skip** (after cutoff): who pays for the ingredients — customer, cook, or Dabba? Fixed fee or full meal? Any number of free late skips per month (the "fever" case)? | Aniruddha, Rahul, Shatakshi |
| Q-C3 | P0 | Unused prepaid meals at month end: **refund**, **carry forward**, or expire? | Aniruddha, Shatakshi |
| Q-C4 | P0 | Is a subscription a fixed number of meals, or every working day in a calendar month? | Aniruddha |
| Q-C5 | P1 | What is a **working day**? Mon–Fri? Mon–Sat? Who decides public/festival holidays — Dabba or each cook? | Rahul |
| Q-C6 | P1 | **Redirect**: any address, or only pre-saved ones? Within the same rider zone only? | Mitul |
| Q-C7 | P1 | Can a subscriber **switch cooks** mid-month? | Aniruddha |

## Shared subscriptions and diet
| ID | P | Question | Ask |
|---|---|---|---|
| Q-D1 | P0 | Group subscription: **one payer** or split payment? Can each member skip separately? Different addresses? | Aniruddha |
| Q-D2 | P0 | Diet constraints per **member** (not per subscription)? Full allergen list to support (peanut, tree nuts, dairy, gluten, …)? | Aniruddha |
| Q-D3 | P0 | Jain definition: no onion/garlic only, or also no root vegetables? | Aniruddha |
| Q-D4 | P1 | If no cook nearby can meet a member's allergy, do we refuse the subscription? | Aniruddha |
| Q-D5 | P1 | Liability: is an allergen declaration by the cook enough, or do we need cook sign-off per dish? | Aniruddha (legal) |

## Cooks
| ID | P | Question | Ask |
|---|---|---|---|
| Q-K1 | P0 | Capacity: per day, or per day per dish? Can a cook change it after orders are locked? | Rahul |
| Q-K2 | P0 | **Cook can't cook**: how late can a cook cancel? Is there a penalty? | Rahul |
| Q-K3 | P0 | **Backup cooks**: keep reserved spare capacity, or ask nearby cooks on demand? If the backup is pricier, who pays the difference? | Rahul, Shatakshi |
| Q-K4 | P0 | **Price change**: when does it apply to prepaid subscribers — next cycle only, or immediately with notice? | Aniruddha, Shatakshi |
| Q-K5 | P1 | Weekly payout: which day, which cut-off, bank transfer/UPI? Deductions (commission, fault costs, lost boxes)? | Shatakshi |
| Q-K6 | P1 | Onboarding: FSSAI registration, KYC, kitchen visit? | Rahul |
| Q-K7 | P1 | Commission: % or fixed per meal? Same for all cooks? Who bears payment-gateway fees? GST treatment? | Shatakshi |

## Delivery and boxes
| ID | P | Question | Ask |
|---|---|---|---|
| Q-R1 | P0 | Delivery window (e.g. 12:00–13:00)? What counts as **late**? | Mitul |
| Q-R2 | P1 | Boxes: who owns them (Dabba or cook)? Deposit from customer? Who pays for a lost box? | Mitul, Shatakshi |
| Q-R3 | P1 | **Reception drop**: is a photo + receptionist name enough proof of delivery? OTP to customer? | Mitul |
| Q-R4 | P1 | Box return: collected next day at drop? Washed by whom? | Mitul |
| Q-R5 | P1 | Rider phones: Android only? Low-end devices? | Mitul |

## Growth, quality and compensation
| ID | P | Question | Ask |
|---|---|---|---|
| Q-G1 | P1 | Free trial: how many days? **One per what** — phone, payment method, address, device? | Aniruddha, Shatakshi |
| Q-G2 | P2 | Referral reward: credit for referrer, referee, or both? When is it earned (after first paid month)? | Aniruddha |
| Q-G3 | P1 | **Compensation table**: late by X min → ?; wrong meal → ?; missing → ? (credit vs refund) | Aniruddha |
| Q-G4 | P1 | **Fault attribution**: who decides — system rule, ops person, or both? Can a cook/rider dispute? | Rahul |
| Q-G5 | P2 | Ratings: per meal or per week? What share of orders is reserved for new cooks, and for how long? | Aniruddha, Rahul |

## Operations and finance
| ID | P | Question | Ask |
|---|---|---|---|
| Q-O1 | P1 | Which problems must alert ops, and how — app, WhatsApp, SMS, call? | Rahul |
| Q-O2 | P1 | Customer support channel: in-app, WhatsApp, phone? | Rahul |
| Q-F1 | P0 | Payment gateway preference (Razorpay / Cashfree / …)? UPI AutoPay for renewals? | Shatakshi |
| Q-F2 | P1 | Accounting tool for export (Tally, Zoho Books)? Required month-end reports? | Shatakshi |
| Q-F3 | P1 | Who can issue manual refunds / credits, and up to what amount without approval? | Shatakshi, Rahul |
| Q-F4 | P2 | Can we get the pilot data (subscribers, payments, payouts) to test reconciliation? | Shatakshi |
