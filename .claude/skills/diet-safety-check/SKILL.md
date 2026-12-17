---
name: diet-safety-check
description: Verifies Dabba diet and allergen safety (INV-3) for any change that tags dishes, edits member diet profiles, or assigns meals/cooks to members — allocation, reassignment after a cook cancels, redirects, ops overrides, menu edits after confirmation. Reports PASS/FAIL per item with file:line. Use when a change touches menus, dish tags, member profiles, allocation or reassignment.
---

# Diet safety check (INV-3)

Read-only review unless asked to fix. Read `docs/domain/invariants.md`, `.claude/rules/domain.md`, `packages/shared/CLAUDE.md`.

## Model (draft — finalised in specs 002/003)
- **Dish tags** (set by the cook, per dish): allergens present (`peanut`, `tree_nut`, `dairy`, `gluten`, `soy`, `sesame`, `egg`, `shellfish`, … ⚠ Q-D2) and diet flags (`contains_onion`, `contains_garlic`, `contains_root_veg` ⚠ Q-D3, `non_veg`, `egg`).
- **Member profile:** allergens to avoid (hard), diets (`jain`, `veg`, `eggetarian`, …) mapped to forbidden flags.
- **Compatible** = no allergen overlap AND no forbidden flag. One function in `packages/shared/diet`, used by API (authoritative) and apps (preview).
- **Unknown = unsafe:** an untagged dish is incompatible with any member who has an allergen or diet set.

## Checklist — PASS / FAIL / N/A with file:line
1. Every assignment path (allocation, reassignment, redirect, ops override, manual add) calls the shared check server-side, inside the assignment transaction.
2. Allergen conflicts cannot be overridden by any role. Diet conflicts, if overridable at all, need member consent recorded.
3. Menu edit after meal orders are confirmed re-checks affected members and raises an incident instead of silently changing the dish.
4. Reassignment picks only backup cooks whose dish for that day is compatible with **every** member of the group subscription it serves (or splits the group per member).
5. Untagged dishes are treated as unsafe.
6. Cook app shows each meal's member constraints on the day's prep list; rider/ops labels show "Jain"/"Allergy: peanut" on the box label.
7. Tests: at least one breaking attempt per assignment path (peanut dish → peanut-allergic member must be refused with `DIET_CONFLICT`).
8. Diet data handling meets `.claude/rules/privacy.md` (sensitive).

Output a table `| # | Item | Result | Evidence | Fix |` and a verdict **PASS** or **FAIL**.
