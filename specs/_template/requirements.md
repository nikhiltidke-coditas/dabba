# NNN — <Feature title>: Requirements

**Status:** draft · **Spec:** NNN · **Updated:** YYYY-MM-DD
**Author:** architect (via `/spec`) · **Approver:** <user> · **Client sign-off:** <name, date or "not needed">

## 1. Context
Problem, for whom, why now. Link the PLAN.md phase and the discovery notes (`docs/discovery/…`, requirement IDs like R2, C3, D4).

## 2. Goals and non-goals
- **Goals:** …
- **Non-goals:** …

## 3. Actors
Which of subscriber, member, cook, rider, ops, finance, admin, payment gateway, scheduler.

## 4. User stories and acceptance criteria

### FR-n — <short name>
**Story:** As a <actor>, I want <capability>, so that <benefit>.

| ID | Acceptance criterion |
|---|---|
| AC-n.1 | WHEN … THE SYSTEM SHALL … |
| AC-n.2 | IF … THEN THE SYSTEM SHALL … |

## 5. Non-functional requirements
| ID | Requirement | Target |
|---|---|---|
| NFR-n | … | … |

## 6. Invariants touched
| INV | How this feature could break it |
|---|---|
| INV-n | … |

## 7. Money
Does this move money? Which events (payment, delivery, refund, compensation, payout)? "None" is valid. Detailed postings go in design.

## 8. Privacy and data
New personal data (phone, address, diet/allergy, bank), class, purpose, retention, who sees it. "None" is valid.

## 9. Open questions and assumptions
| Q | Question | Answer / **Assumption** (configurable default) |
|---|---|---|
| Q-… | … | **Assumption A-…** (`docs/discovery/mvp-assumptions.md`), setting `…` |

## 10. Approval
- [ ] Requirements approved by the user (date, name)
