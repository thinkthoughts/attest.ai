#!/usr/bin/env python3
"""Scoped report-parser replay; no TypeDB, Lean execution or source mutation."""
import ast
import hashlib
import json
from pathlib import Path
import re
import subprocess

PIN = "4a20a72d028111b7a2a51a26c24f22b6d76a6901"
BLOB = "ec5b88c07e21329458af273f2fdad877b5f9d6cd"
root = Path(__file__).resolve().parents[2]
source = subprocess.check_output(["git", "show", PIN + ":attest/kernel.py"], cwd=root)
blob = hashlib.sha1(b"blob " + str(len(source)).encode() + b"\0" + source).hexdigest()
if blob != BLOB:
    raise SystemExit("Source identity mismatch")
tree = ast.parse(source)
nodes = [n for n in tree.body if
         (isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id == "_REPORT" for t in n.targets))
         or (isinstance(n, ast.FunctionDef) and n.name == "axiom_reports")]
if len(nodes) != 2:
    raise SystemExit("Unexpected parser inventory")
env = {"re": re}
exec(compile(ast.Module(body=nodes, type_ignores=[]), "<pinned parser>", "exec"), env)
parse = env["axiom_reports"]
target = "Cases.holds"
std = {"propext", "Classical.choice", "Quot.sound"}
good = "'Cases.holds' depends on axioms: [propext, Classical.choice, Quot.sound]"
none = "'Cases.holds' does not depend on any axioms"
bad = "'Cases.holds' depends on axioms: [Unauthorized.test]"
cases = [
    ("standard", good, True),
    ("axiom-free", none, True),
    ("subset", "'Cases.holds' depends on axioms: [propext]", True),
    ("multiline", good.replace(", ", ",\n "), True),
    ("missing", "", False),
    ("wrong-target", good.replace(target, "Other.holds"), False),
    ("unauthorized", bad, False),
    ("duplicate-identical", good+"\n"+good, False),
    ("duplicate-conflicting", good+"\n"+bad, False),
    ("empty-entry", good.replace("propext,", "propext,,"), False),
    ("duplicate-axiom", good.replace("propext,", "propext, propext,"), False),
    ("empty-brackets", "'Cases.holds' depends on axioms: []", False),
    ("unanchored", "prefix "+good, False),
    ("trailing-text", good+" trailing text", False),
]
rows = []
for label, log, expected in cases:
    reports = parse(log)
    # Reproduce the report-count, identity and allowlist predicates only.
    # This is not a full Kernel.check or recheck execution.
    accepted = len(reports) == 1 and reports[0][0] == target and reports[0][1] <= std
    rows.append({"case":label,"expected":expected,"observed":accepted,
                 "match":accepted==expected,
                 "reports":[[n, sorted(a)] for n,a in reports]})
print(json.dumps({"pin":PIN,"blob":blob,"source_sha256":hashlib.sha256(source).hexdigest(),
                  "scope":"extracted parser and report acceptance predicate",
                  "cases":rows,"matches":sum(r["match"] for r in rows),
                  "policy_mismatches":sum(not r["match"] for r in rows),
                  "acceptance":"PENDING"},indent=2))
raise SystemExit(0 if all(r["match"] for r in rows) else 1)
