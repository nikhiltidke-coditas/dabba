# Contributing

We use **GitHub Flow**: `main` is always deployable, work happens on short-lived branches merged by pull request, and releases are tags on `main` ([ADR 0002](docs/adr/0002-github-flow-branching.md)).

## Branches
| Type | Name | From → into |
|---|---|---|
| Feature (has a spec) | `spec/NNN-short-title` (matches `specs/NNN-…/`) | `main` → `main` |
| Bug fix | `fix/short-title` | `main` → `main` |
| Docs / chore | `docs/short-title`, `chore/short-title` | `main` → `main` |
| Hotfix | `hotfix/vX.Y.Z-short-title` | deployed tag → `main` |

Keep branches short-lived. Rebase on `main`; don't merge `main` into your branch.

## Commits — Conventional Commits
```
<type>(<scope>): <imperative summary, ≤ 72 chars>
```
- **Types:** `feat`, `fix`, `security`, `perf`, `refactor`, `docs`, `test`, `ci`, `build`, `chore`
- **Scopes:** `api`, `shared`, `customer`, `cook`, `rider`, `ops`, `ledger`, `infra`, `ci`, `claude`, `discovery`, `domain`, `sdd`, `spec-NNN`, `deps`

Examples: `feat(rider): queue delivery scans offline`, `fix(ledger): round commission per meal, not per week`, `docs(discovery): answers from call 2`.

## Pull requests
1. Open a PR into `main`; fill in the template (spec link, invariants touched, Definition of done).
2. Required: CI green, one code-owner approval, branch up to date.
3. **Squash merge** with a Conventional Commit title.

## Money, diet and personal data
PRs touching the ledger, diet rules or personal data must complete the matching section of the PR template. These areas have extra reviewers in `.github/CODEOWNERS`.

## With Claude Code
Claude follows the same rules (`.claude/rules/git-workflow.md`): works on `spec/NNN-…`, never pushes to `main`, uses Conventional Commits with a `Co-Authored-By` trailer, and pushes tags only after you confirm.
