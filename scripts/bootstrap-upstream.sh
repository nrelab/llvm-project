#!/usr/bin/env bash
set -euo pipefail
DEST="${1:-vendor/llvm-project}"
UPSTREAM="https://github.com/llvm/llvm-project.git"

if [[ -e "$DEST" ]]; then
  echo "Refusing to overwrite existing path: $DEST" >&2
  exit 2
fi

git clone "$UPSTREAM" "$DEST"
git -C "$DEST" remote rename origin upstream
git -C "$DEST" remote add origin https://github.com/nrelab/llvm-project.git
echo "Cloned upstream into $DEST."
echo "For the actual fork workflow, create nrelab/llvm-project on GitHub and push your reviewed NRE branch."
