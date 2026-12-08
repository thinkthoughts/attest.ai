#!/usr/bin/env python3
"""Execute pinned kernel.py unchanged, replacing only its subprocess runner."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import types
from unittest.mock import patch

PIN = "4a20a72d028111b7a2a51a26c24f22b6d76a6901"
DIGEST = "f1454204e471b5d82c29692768d84785ac7299a0aef4db5cf9739efe4020ae6f"
ROOT = Path(__file__).resolve().parents[2]
source = subprocess.check_output(["git", "show", PIN + ":attest/kernel.py"], cwd=ROOT)
if hashlib.sha256(source).hexdigest() != DIGEST:
    raise SystemExit("Source digest mismatch")
mod = types.ModuleType("attest_pinned_kernel")
sys.modules[mod.__name__] = mod
exec(compile(source, "attest/kernel.py", "exec"), mod.__dict__)
target = "Cases.holds"
good = "'Cases.holds' depends on axioms: [propext, Classical.choice, Quot.sound]"
none = "'Cases.holds' does not depend on any axioms"
bad = "'Cases.holds' depends on axioms: [Unauthorized.test]"
cases = [
    ("standard", good, True, 0),
    ("axiom-free", none, True, 0),
    ("subset", "'Cases.holds' depends on axioms: [propext]", True, 0),
    ("multiline", good.replace(", ", ",\n "), True, 0),
    ("warning", "case.lean:1:1: warning: unused variable\n"+good, True, 0),
    ("missing", "", False, 0),
    ("wrong-target", good.replace(target, "Other.holds"), False, 0),
    ("unauthorized", bad, False, 0),
    ("duplicate-identical", good+"\n"+good, False, 0),
    ("duplicate-conflicting", good+"\n"+bad, False, 0),
    ("empty-entry", good.replace("propext,", "propext,,"), False, 0),
    ("duplicate-axiom", good.replace("propext,", "propext, propext,"), False, 0),
    ("empty-brackets", "'Cases.holds' depends on axioms: []", False, 0),
    ("unanchored", "prefix "+good, False, 0),
    ("trailing-text", good+" trailing text", False, 0),
    ("nonzero-exit", good, False, 1),
    ("error-diagnostic", "case.lean:1:1: error: invalid proof\n"+good, False, 0),
    ("sorry-diagnostic", "case.lean:1:1: warning: declaration uses 'sorry'\n"+good, False, 0),
]
rows = []
with tempfile.TemporaryDirectory() as tmp:
    for path in ("check", "check_source"):
        for i, (label, log, expected, code) in enumerate(cases):
            pkg = Path(tmp) / path / str(i)
            pkg.mkdir(parents=True)
            (pkg / "lean-toolchain").write_text("leanprover/lean4:v4.35.0\n")
            (pkg / "Dom.lean").write_text("def one : Nat := 1\n")
            calls = []
            def run(argv, **kwargs):
                calls.append(argv[:3])
                if argv == ["lake", "build"]:
                    return subprocess.CompletedProcess(argv, 0, "", "")
                if argv[:3] == ["lake", "env", "lean"]:
                    return subprocess.CompletedProcess(argv, code, log+"\n", "")
                raise RuntimeError("Unexpected subprocess command")
            k = mod.Kernel(pkg)
            stored = mod.case_source("Cases", ["Dom"], [], "", "holds", "True", "trivial")
            with patch.object(mod.subprocess, "run", side_effect=run):
                if path == "check":
                    result = k.check("Cases", ["Dom"], [], "", "holds", "True", "trivial")
                else:
                    result = k.check_source(stored, pkg/"stored.lean", "holds", qualified=target)
            wanted_calls = [["lake", "build"], ["lake", "env", "lean"]] if path == "check" else [["lake", "env", "lean"]]
            if calls != wanted_calls or result.source != stored:
                raise SystemExit("Unexpected execution path")
            rows.append({"path":path,"case":label,"expected":expected,
                         "observed":result.accepted,"outcome":result.outcome,
                         "axioms":list(result.axioms),"reason":result.reason,
                         "match":result.accepted == expected})
matches = sum(row["match"] for row in rows)
print(json.dumps({"pin":PIN,"source_sha256":DIGEST,
                  "scope":"unmodified Kernel.check and check_source; scripted subprocess only",
                  "cases":rows,"matches":matches,"total":len(rows),
                  "policy_mismatches":len(rows)-matches,"acceptance":"PENDING"},indent=2))
raise SystemExit(0 if matches == len(rows) else 1)
