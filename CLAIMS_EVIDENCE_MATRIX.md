# Claims and evidence

| Claim | Evidence |
|---|---|
| The question concerns generic global identification at the remaining real equality pairs | [Literature audit](audits/public_safe_reports/LITERATURE_AUDIT.md) |
| Two distinct admissible branches persist on an open set for all m ≥ 4 | Paper §§2–3 and [proof outline](proof/PROBLEM_AND_PROOF.md) |
| A nonempty open region has a unique admissible variance diagonal | Paper §4 and the kernel-projector norm estimate |
| Both statements hold in the triangular model up to signs | Paper §5 |
| The first two equality pairs have exact rational two-completion examples | [Replay](verification/src/replay.py) and [expected output](verification/logs/replay.txt) |

**Partial formalization.** In every finite size, two real symmetric matrices agreeing as quadratic forms on each coordinate vector and on each distinct pair sum coincide. These are exactly the good-frame probes used in the regularity argument. The good-plane density and the constructions of open sets of uniqueness and ambiguity, including the triangular-loading conclusion, are in the manuscript. [Lean source](formal/closing/Certificate.lean)
