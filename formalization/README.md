# Lean certificate

`MajorityThreshold.inclusive_selector` is checked using Lean 4.30.0 and its standard library.

The certificate counts accepting selector extensions for arbitrary finite lists of assignments. If exactly one fresh word is all-zero, inclusive majority is equivalent to the original threshold, including ties. A second lemma checks the integer threshold shift for the joined graph. The paper supplies the formula encoding, graph construction and complexity arguments for Akmal’s Problems 8 and 9.

[Source](Q75Threshold.lean) · [Verification workflow](../.github/workflows/lean.yml)

To replay from the repository root with Lean 4.30.0 installed, run

```sh
lean -DwarningAsError=true formalization/Q75Threshold.lean
```

The source requests an axiom report. The GitHub Actions workflow downloads the pinned compiler, verifies its SHA-256 and checks the source with warnings treated as errors.
