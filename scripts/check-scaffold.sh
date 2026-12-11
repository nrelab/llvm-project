#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

command -v git >/dev/null
command -v cmake >/dev/null

test -f nre/manifest/toolchain.toml
test -f nre/manifest/integrations.toml
test -f docs/UPSTREAM.md
test -f AGENTS.md

python3 - <<'PY'
import pathlib, re, tomllib
root = pathlib.Path(".")
manifest = tomllib.loads((root / "nre/manifest/toolchain.toml").read_text())
assert manifest["schema_version"] == 1
commit = manifest["upstream"]["commit"]
if commit != "UNPINNED":
    assert re.fullmatch(r"[0-9a-fA-F]{40}", commit), "upstream.commit must be a 40-char SHA"
for path in [root / "nre/manifest/integrations.toml", root / "patches/series.toml"]:
    tomllib.loads(path.read_text())
print("Scaffold metadata: OK")
if commit == "UNPINNED":
    print("NOTE: upstream commit is intentionally unpinned; release is blocked.")
PY

echo "Scaffold checks passed."
