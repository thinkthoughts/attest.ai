# RLT-ATTEST-002

Independent historical decision verification

## Source identity

Upstream: https://github.com/vibhavjoshi123/attest.ai

Commit:
4a48dbb49ab49b74868b95731b09af66b425b09e

Predecessor contribution:
https://github.com/vibhavjoshi123/attest.ai/pull/4

Lean: 4.35.0
Lean commit: eb6cafb7290e8bd5f2937522d8d804f58f02bafc
TypeDB server: 3.13.6
TypeDB Python driver: 3.13.6

## Assessment results

### 002A - Baseline and live integration

PASS

- Eight offline verification stages passed.
- Core regression: 105/105.
- Genuine Lean fixtures: 93/93.
- Real Lean acceptor: 9/9.
- Mutation tests: 44/44.
- Four live example stages passed.

### 002B - Independent certificate assessment

PASS WITH DOCUMENTED LIMITATION

- Stored artifact integrity: 3/3.
- Independent stored proof replay: 4/4.
- Declaration-specific correspondence: 4/4.
- Timestamp regression: 8/8.
- Recorded timestamp normalization: 13/13.
- Historical fact membership: 4/4.
- Historical snapshot hash correspondence: 4/4.
- Kernel snapshot equality: 4/4.
- Axiom-free snapshot equality: 4/4.
- Coverage correspondence: 4/4.
- Reliance correspondence: 4/4.
- Selected decision attribute correspondence: 4/4.
- Negation snapshot coverage: 2/2.
- Same-workspace replay output identity: PASS.

All four original verdict proofs depend on propext.
All four independent snapshot equality proofs are
axiom-free.

Complete original certificate hash correspondence
was not established.

### 002C - Historical consistency

PASS

- Independent temporal boundary oracle: 9/9.
- Live TypeDB temporal correspondence: 9/9.
- Complete standing-set correspondence: 9/9.
- Fact membership comparisons: 72/72.
- Historical snapshot recheck: 4/4.
- Regenerated case source identity: 4/4.
- Kernel version correspondence: 4/4.
- Historical kernel acceptance: 4/4.
- Historical verdict correspondence: 4/4.

Historical decisions remained verifiable after
ownership retraction and listing addition.

### 002D - Evidence publication

- Preliminary evidence integrity: 57/57.
- Fresh-workspace library build: PASS.
- Archived verdict proofs: 4/4.
- Archived axiom-free equalities: 4/4.

The archived mathematical evidence was reproduced
without invoking Attest or connecting to TypeDB.

## Candidate upstream improvements

### F01 - Complete certificate retention

Certificate.as_dict() hashes execution metadata
that record() does not explicitly persist.

Preserving the canonical certificate body would
enable direct verification of its complete hash.

This is an evidence-retention limitation, not a
demonstrated mathematical verification failure.

### F02 - Historical relationship verification

The independently assessed coverage and reliance
relationships correspond to the four historical
decision fixtures.

Consider extending historical recheck to validate
these persisted relationships explicitly.

No incorrect relationship was observed.

## Limitations

- Assessment is restricted to the pinned revision
  and selected example fixtures.
- Complete original certificate identity remains
  unverified.
- Reliance expectations are fixture-specific.
- Fresh-workspace reproduction used the same VPS
  and installed Lean toolchain.
- The original offline regression results were
  observed in terminal output; their complete log
  was not retained in the preliminary archive.
- Not all original audit commands were preserved
  as standalone executable scripts.
- Initial independent timestamp normalization
  attempts failed and were corrected.
- Initial independent Lean source generation
  contained an indentation error and was corrected.
- These audit implementation errors were not
  attributed to upstream Attest.
- Mathematical verification does not establish
  the physical truth of externally supplied facts
  or the appropriateness of the encoded policy.

## Attribution

Attest implementation and original examples:
upstream Attest contributors.

Independent assessment:
Dan Hawkley / Reading Level Test (RLT).

AI-assisted research and audit implementation.
Acceptance is based on recorded execution,
source correspondence, cryptographic identity
checks and Lean kernel verification, rather than
AI-generated assertions.

https://rlt-fro.now/
