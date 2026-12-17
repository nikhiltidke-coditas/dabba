---
description: Execute an approved spec's tasks.md with module agents in parallel on a spec branch, tick tasks, then test, review and open a PR
argument-hint: [spec folder — defaults to the first approved or in-progress spec]
---
Target: $ARGUMENTS

1. Resolve the spec (`$ARGUMENTS`, or the first `approved`/`in-progress` row in `specs/README.md`). Read its three files. If `draft`, stop and suggest `/plan`.
2. Branch (`.claude/rules/git-workflow.md`): `git fetch && git switch -c spec/NNN-title origin/main`, or switch to it. Never work on `main`. Set the three files and the Index row to `in-progress`.
3. Do the open `lead` tasks first (`packages/shared/`, SPEC-driven types, app shells/routes), so feature agents never touch shared files. Tick each once it builds.
4. Launch the owning agents **in parallel in one message**: `backend-developer`; `app-developer` once per app module named in `tasks.md`; others as listed. Give each only its open task IDs and text, file list, ACs (EARS text), touched `INV-n`, and the relevant design and SPEC sections. Ask for a per-task report with verification output.
5. Tick `[x]` only tasks whose verification passed; update the Progress table. Send failures back with evidence.
6. Run `/test`, then `/review`. Route failures and blocking findings to the owner; repeat until clean.
7. Close out: confirm SPEC.md, SDD §3 and ADRs match what was built; roll up into `TASKS.md`; when every task is ticked set status `done`.
8. Commit by concern (Conventional Commits), push the branch, `gh pr create --base main` with the template filled in. Don't merge.
9. Summarise per owner, verification PASS/FAIL with evidence, PR URL, open items.
