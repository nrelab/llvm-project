#!/usr/bin/env bash
set -euo pipefail
SHA="${1:-}"
if [[ ! "$SHA" =~ ^[0-9a-fA-F]{40}$ ]]; then
  echo "Usage: $0 <40-character-upstream-commit-sha>" >&2
  exit 2
fi
python3 - "$SHA" <<'PY'
import pathlib, re, sys
p = pathlib.Path("nre/manifest/toolchain.toml")
s = p.read_text()
s, n = re.subn(r'(?m)^commit = ".*"$', f'commit = "{sys.argv[1].lower()}"', s, count=1)
if n != 1:
    raise SystemExit("Could not locate upstream commit field")
p.write_text(s)
PY
echo "Updated nre/manifest/toolchain.toml; review and commit the change."
