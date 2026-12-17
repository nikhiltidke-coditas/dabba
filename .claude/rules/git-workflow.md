# Git workflow rules (GitHub Flow — ADR 0002, CONTRIBUTING.md)

- **Never commit or push to `main`.** Branch first: `spec/NNN-title` for spec work, else `fix/…`, `docs/…`, `chore/…`. Branch from an up-to-date `main`.
- **Commits:** Conventional Commits, `type(scope): summary` (types and scopes in CONTRIBUTING.md). One logical change per commit. End each message with the session's attribution trailer.
- **Never commit** `.env` files, keys, payment gateway secrets, real customer/cook data, database dumps, or Terraform state.
- **Pull requests:** `gh pr create --base main` with `.github/pull_request_template.md` filled in honestly (unchecked if not verified).
- Rebase on `origin/main`; force-push only your own branch with `--force-with-lease`.
- **Merging:** squash, by a human, after checks and review. Don't merge your own PR unless the user asks.
- **Tags/releases:** only after explicit user confirmation.
- **Parallel agents:** for large specs, one worktree per agent (`git worktree add ../dabba-<module> -b spec/NNN-title-<module>`), merged into the spec branch before the PR.
