# RLT-ATTEST-001C — Declaration-specific report verification

## Specification

Reject malformed or ambiguous axiom reports before accepting a verification
record. Preserve explicit axiom-free reports, multiline reports, existing
declaration identity checks and the existing axiom allowlist.

## Source identity

- Upstream: vibhavjoshi123/attest.ai
- Baseline: `4a20a72d028111b7a2a51a26c24f22b6d76a6901`
- Baseline kernel.py SHA-256: `f1454204e471b5d82c29692768d84785ac7299a0aef4db5cf9739efe4020ae6f`
- Candidate implementation: `91e16660e141f39ab5b8a325c3ed5002aaf82e84`
- Candidate regression tests: `80753bc0298d02386dcca3a583718ab2c2feefe7`
- Final candidate: `5f1d68f8ba8cd4a591feb922a984a45017d42272`
- Baseline comparative probe: `d6a159b543504851f5c42586de542f8af64729ed`
- Candidate comparative probe: `f29f0db9dde24e1fbfca7a1cc57bc6739731e809`

## Observed VPS results

Python 3.11.18; typedb-driver 3.13.6; Lean 4.35.0,
commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc, x86_64 Linux.

| Gate | Observed |
| --- | --- |
| Extracted baseline parser | 9/14, exit 1 |
| Original decision and stored-proof paths | 26/36, exit 1 |
| Candidate decision and stored-proof paths | 36/36, exit 0 |
| Candidate kernel-decision regression | 105/105 |
| Core | 105/105 |
| Type bridge | 23/23 |
| Acceptor arithmetic | 31/31 |
| Golden pins and search suites | PASS |
| Lean fixture checks | 93/93 |
| Live Lean acceptor | 9/9 |
| Mutation coverage | 44/44 killed |
| Final offline pipeline | 8/8, exit 0 |

The comparative probes use scripted subprocess responses and actual Python
verification methods. Five malformed report categories per path accounted
for the ten baseline policy mismatches: empty entries, repeated axioms,
empty brackets, unanchored reports, and trailing text. Candidate regression
checks additionally exercise mixed and incomplete reports.

The initial complete offline run failed because the existing axiom-free
report mutation's source anchor no longer applied. The final candidate
updates that anchor without changing the intended mutation or reducing
the mutation inventory. All eight stages then passed.

## Reproduction

From the research checkout, run probe_verdicts.py and
probe_candidate_verdicts.py with Python 3 in isolated mode
(`-I -S -B -O`). Their pinned Git objects must be present.
Expected exits are 1 and 0 respectively.

From the final candidate checkout, with Python 3.11+, typedb-driver 3.13.6
and Lean 4.35.0 available:

```sh
ELAN_TOOLCHAIN=leanprover/lean4:v4.35.0 bash scripts/check.sh
```

## Limits

This is an evidence-validation improvement under a stricter report policy,
not a demonstration of Lean kernel unsoundness, a general log-authenticity
guarantee, or verification of an RL reward environment. Genuine Lean
compatibility is scoped to the executed offline suites. Live TypeDB
integration, external review and acceptance are not established.
The comparative candidate uses the same kernel.py blob as the final
candidate; the final change concerns the mutation test only.
VPS outcomes are reported from the operator's execution transcript.
Raw evidence sealing and publication remain pending.

Status: SUPPORTED_EXECUTION_MATCH (scoped).
External acceptance: PENDING.
