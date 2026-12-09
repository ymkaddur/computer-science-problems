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

## Reproduction

Use the D bounded checker with the exact source SHA-256 recorded in each receipt. Both current sources were checked with Lean 4.33.1, 28 seconds, 768 MiB, one thread and no swap. See the `.lean.check.log` files adjacent to the sources. No PDF build receipt exists; PDF status remains pending.
