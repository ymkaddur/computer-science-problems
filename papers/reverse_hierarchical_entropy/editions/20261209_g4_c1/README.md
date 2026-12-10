# PAP-0030 / CSP-0008 — G4-C1 working edition

Version: `G4-C1` (2026-12-09)

Scope: one complete padded binary tree for Shannon entropy of a single unknown categorical law. Plug-in schedule: state exponent six and expected-time polynomial exponent three. This edition does not claim an upper bound for general signed families of partition pairs, conditional entropy, or mutual information. The earlier signed-family formulation is preserved as an explicitly separate unproved extension. The harmonic-disagreement supplement is preserved separately and is not used in this proof.

## Exact source

- `main.tex` is the frozen G4-C1 source copy of `papers/reverse_hierarchical_entropy/main.tex` at the edition cut. Its SHA-256 and Git blob are in `publication_manifest.json`.
- `publication_manifest.json` records theorem scope, source identity, historical public edition hashes, evidence receipts, and all outstanding formal obligations.
- `validate_tex_static.ps1` produces `tex_static_check.json`, a source-level audit of braces, environment pairing, labels/references, citations/bibliography keys, author-neutrality and identity of the edition copy with the root working TeX. This is **not** a TeX compilation and does not create or certify a PDF.
- `build_g4_c1.sh` is the reproducible build/validation script. It requires `pdflatex`, `pdfinfo`, `pdffonts`, `pdftotext`, `pdftoppm`, `sha256sum`, and Python 3, and writes `build_receipt.json` only after successful checks.
- `build_script_syntax_check.json` records a successful `bash -n` syntax check and the absence of `pdflatex` in WSL; it is not a PDF build receipt.
- `build_blocker.json` records why the build has not been run in the current approved environment.

## Verification status

Status: **PDF pending**. No `main.pdf` or `build_receipt.json` is present in this edition. The historical public `(7,3)` TeX/PDF pair has its own B G4-BUILD-0001 receipt; that receipt does not apply to this G4-C1 source.

The G4 Lean receipts are under `../../verification_receipts/G4_C4/`. They cover only the exact declarations and source hashes recorded there. The augmented whole-trial marked kernel with mass `theta_r(p)`, concrete reachable-state register invariant, full state cardinality, risk/duration composition, BOS minimax bridge, and principal theorem remain open.

The exact augmented-history and risk/duration specification is `../../whole_trial_marked_kernel_spec_G4_C1.md`. `MarkedRestartWordLaw.trace_measure_finite_varying` is a new source candidate for layer-varying Bernoulli parameters; it and its remaining-budget instantiation are not yet kernel-checked. The `FiniteEnumCore` files and the Fintype-free hierarchy state encoding are a working alternative to the timed-out Mathlib Fintype imports; they are not counted as verified until the receipt status says `COMPLETED` and the concrete hierarchy/BOS adapter is also checked.
