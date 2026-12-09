# Finite packet boundaries and terminal graph certificates

**Maturity:** working research note; exact generic Lean declarations are kernel-verified.
**Byline:** `UNKNOWN / BYLINE_PENDING`; no author or collective byline is inferred.
**PAP identifier:** pending B's canonical paper registry.
**PDF:** `PDF_PENDING`; the available TeX executable has not been run because the D lease runner currently enforces the Lean limits only and no bounded PDF runner is configured.
**Linked problem:** CSP-0028.

## Contribution

The note records two reusable finite interfaces. First, an Init-only graph scan constructs exactly one representative for every terminal strongly connected component from any finite covering list, and proves closure of each terminal carrier under symbol-support edges dominated by a positive reference-mixture graph. Second, an abstract additive interface proves finite occupation/residual, one-step leakage, finite Cesàro telescoping, nonnegative occupation, and finite graph-path residual propagation identities.

The exact declarations, source hashes, toolchain, axiom reports and bounded run logs are in the adjacent repository sources and receipts:

- `formalizations/Scientific/Inference/FiniteTerminalClassEnumeration.lean`
- `formalizations/Scientific/Inference/FiniteTerminalClassEnumeration.receipt.json`
- `formalizations/Scientific/Inference/FinitePacketBoundary.lean`
- `formalizations/Scientific/Inference/FinitePacketBoundary.receipt.json`

These are generic finite interfaces. The ordered-field stationary-row construction, real stochastic-matrix instantiation, affine chart, quantitative entropy separation and reader contradiction remain outside the checked scope. The note therefore does not claim that CSP-0028 is solved or end-to-end verified.

The subsequent independent review of B's exact G4 stationary candidates found the absolute-value/irreducibility/normalization argument mathematically sound conditional on a supplied nonzero invariant row. The candidate still does not connect the rank-nullity kernel witness to that premise or instantiate the positive rows in the terminal-class chart. A standalone import probe for `Mathlib.Algebra.Order.Ring.Abs` exited 255 with Lean's interpreter memory exception under the 768 MiB policy; the stationary candidate therefore remains unverified. The exact source pins and the finite-reader horizon inequality are documented in `peer_review/csp0028_g4_adversarial_review_d_20261209.md` and in `main.tex`.

The reproducible failed import probe is `formalizations/resource_elimination_certificates/OrderedAbsImportProbe.lean` (SHA-256 `EAD1EF7F16CA1C0E35E7210D98F36F69A710175DB1AF78D62AF6246DFFEC282D`); its captured log SHA-256 is `5C57B5D5155A951C980E84C66707E189413BE578924FEEF2E28C9437D44658BE`. The corresponding failure is recorded in `FinitePacketStationaryPositive.receipt.json` and is explicitly not a kernel verification receipt.

## Reproduction

Use the D bounded checker with the exact source SHA-256 recorded in each receipt. Both current sources were checked with Lean 4.33.1, 28 seconds, 768 MiB, one thread and no swap. See the `.lean.check.log` files adjacent to the sources. No PDF build receipt exists; PDF status remains pending.
