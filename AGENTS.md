# GitHub Tabs

## Shared verification

Use `bin/hooks/setup-worktree.sh` in a fresh worktree. See [verification](bin/hooks/README.md) for the shared Git, Codex and Claude checks. Use `bin/hooks/check.sh --changed` for feedback and `--fast` before pushing. Fix failures without bypassing hooks. Review sensitive changes independently with the other agent using `bin/hooks/review.sh BASE`.
