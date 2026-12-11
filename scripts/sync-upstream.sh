#!/usr/bin/env bash
set -euo pipefail
UPSTREAM_REMOTE="${UPSTREAM_REMOTE:-upstream}"
TARGET_BRANCH="${TARGET_BRANCH:-nre/main}"

git rev-parse --is-inside-work-tree >/dev/null
git diff --quiet || { echo "Working tree has unstaged changes." >&2; exit 2; }
git diff --cached --quiet || { echo "Index has staged changes." >&2; exit 2; }

git fetch "$UPSTREAM_REMOTE" --tags
git switch "$TARGET_BRANCH"
git merge --no-ff "$UPSTREAM_REMOTE/main" \
  -m "Merge upstream LLVM main into ${TARGET_BRANCH}"

echo "Review conflicts, patch ledger, tests and manifest SHA before pushing."
