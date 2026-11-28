# Claims and evidence

| Claim | Evidence |
| --- | --- |
| Majority-SAT at one half for a width-at-most-three CNF with one unrestricted clause is PP-complete under polynomial-time many-one reductions | [Theorem 1 and its proof](paper/manuscript.pdf), Akmal Open Problem 8 |
| Uniform 2-CNF comparison with an input threshold 2⁻ᵃ is PP-complete under the same reductions | [Theorem 1 and the graph join argument](paper/manuscript.pdf), Akmal Open Problem 9 |
| The illustrative graph has examples below, at and above the threshold | [Exact replay](verification/results/replay.txt) |
| Prior results cover important proof ingredients | [Literature review](audits/public_safe_reports/LITERATURE.md) |

### Scoped Lean result

The certificate counts accepting selector extensions for arbitrary finite lists of assignments. If exactly one fresh word is all-zero, inclusive majority is equivalent to the original threshold, including ties. A second lemma checks the integer threshold shift for the joined graph. The paper supplies the formula encoding, graph construction and complexity arguments for Akmal’s Problems 8 and 9. [Declaration and replay](formalization/README.md)
