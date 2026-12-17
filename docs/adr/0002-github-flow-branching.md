# 0002 — GitHub Flow with protected `main`
**Status:** accepted · **Date:** 2026-12-17
**Context:** Small team plus parallel Claude agents; we want `main` always deployable and every change reviewed.
**Decision:** Short-lived branches (`spec/NNN-…`, `fix/…`, `docs/…`, `chore/…`, `hotfix/…`) merged into `main` by squash-merged PRs with required CI and code-owner review. Releases are semver tags on `main`. Details in `CONTRIBUTING.md` and `.claude/rules/git-workflow.md`.
**Alternatives considered:** Git Flow (`develop` + release branches) — too heavy for one deployable product; trunk without PRs — no review gate for money and diet rules.
**Consequences:** Needs branch protection on GitHub (TASKS.md). Hotfixes branch from the deployed tag.
