#!/usr/bin/env bash
set -e
set -o pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"

cd "$ROOT"

sha256sum -c SHA256SUMS.preliminary

WORK="$(mktemp -d)"

trap 'rm -rf -- "$WORK"' EXIT

cp -a "$ROOT/002d/independent-lean/." "$WORK/"

cd "$WORK"

test ! -e .lake

lean --version

lake build

sha256sum -c \
  "$ROOT/002b/snapshot-lean-sources-v2.sha256"

for f in SnapshotAuditV2/*.lean; do
  echo "=== $f ==="
  lake env lean "$f"
done 2>&1 | tee "$WORK/replay.log"

python3 - "$WORK/replay.log" <<'PY'
import re
import sys
from pathlib import Path

log = Path(sys.argv[1]).read_text()

assert "sorryAx" not in log
assert "error:" not in log

proofs = re.findall(
    r"'Case_[0-9a-f]{12}\.(?:holds|fails)'"
    r" depends on axioms: \[propext\]",
    log
)

equalities = re.findall(
    r"'RLTIndependent\.snapshot_correspondence_[0-9a-f]{12}'"
    r" does not depend on any axioms",
    log
)

assert len(proofs) == len(set(proofs)) == 4
assert len(equalities) == len(set(equalities)) == 4

print("VERDICT PROOFS: 4/4 PASS")
print("AXIOM-FREE EQUALITIES: 4/4 PASS")
print("RLT-ATTEST-002 MATHEMATICAL REPLAY: PASS")
PY
