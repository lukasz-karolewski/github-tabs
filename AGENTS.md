# GitHub Tabs

## Trust and verification

Work autonomously in this checkout. Read and edit project files, install project dependencies, run local servers, format your changes and run tests. Preserve unrelated edits.

Commit and push only when requested. Get explicit approval before destructive operations, force pushes, production or credential changes, publishing releases or sharing private data externally.

Use `bin/hooks/setup-worktree.sh` for a fresh worktree. Run relevant tests and use `bin/hooks/check.sh --changed` for quick feedback. Git checks staged files at commit and runs `--fast` on push. Fix failures without bypassing checks. For sensitive changes, request [independent review](bin/hooks/README.md) with `bin/hooks/review.sh BASE`.
