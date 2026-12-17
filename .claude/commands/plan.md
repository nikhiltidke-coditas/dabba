---
description: Design an approved spec — design.md (contract diff, data, money postings, invariant enforcement, UI per app, security/privacy, ADRs) and tasks.md per owner agent; domain-auditor checks the design; wait for approval, then apply SPEC/ADR changes
argument-hint: <spec folder, e.g. specs/003-subscriptions-wallet>
---
Spec: $ARGUMENTS

1. Read `$ARGUMENTS/requirements.md`. If missing or not `approved`, stop and suggest `/spec`. For a one-file fix with no contract change, say a spec isn't needed.
2. Use the `architect` agent (stage 2) to write `$ARGUMENTS/design.md` and `$ARGUMENTS/tasks.md` from `specs/_template/`, both `**Status:** draft`.
3. Run the `domain-auditor` agent on `design.md`. Send any BLOCK rows back to the architect until it passes.
4. Show the user: the SPEC.md diff; data/migration; money postings; invariant enforcement table; shared changes the lead makes first; tasks per owner with files and ACs; security/privacy notes; ADR drafts; the auditor verdict.
5. **Stop and wait for approval.** No code, SPEC.md or ADR writes yet.
6. After approval: apply the diff to `docs/SPEC.md`; write ADRs (`write-adr` skill); add FR rows to `docs/SDD.md` §3; set the three files and the Index to `approved`; add the spec heading to `TASKS.md`; suggest `/implement $ARGUMENTS`.
