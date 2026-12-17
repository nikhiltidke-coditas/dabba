---
description: Start a spec — write specs/NNN-…/requirements.md (user stories + EARS criteria, invariants, open questions) with the architect, and wait for approval
argument-hint: <feature description, or a reserved title from PLAN.md, e.g. "foundation">
---
Feature request: $ARGUMENTS

1. Read `specs/README.md` and its Index, and `PLAN.md` (numbers are reserved there). Use the reserved number if the feature is in PLAN.md, otherwise the next free `NNN`.
2. Check `docs/discovery/open-questions.md` for questions this spec depends on. For unanswered ones, use the matching `A-…` row in `docs/discovery/mvp-assumptions.md` and list them for the user, flagging any marked ⚠ Risk.
3. Use the `architect` agent to write `specs/NNN-title/requirements.md` from `specs/_template/requirements.md` (stage 1 in its definition), with `**Status:** draft`.
4. Add the spec to the Index in `specs/README.md` with status `draft`.
5. Show the user the requirements, the touched invariants, the assumptions and the open questions. **Stop and wait.** Do not write design, tasks, SPEC.md or code.
6. When the user answers, update `requirements.md` (and `open-questions.md`). When approved, set status `approved`, tick its Approval box, and suggest `/plan specs/NNN-title`.
