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

The subsequent independent review of B's exact G4 stationary candidates found the absolute-value/irreducibility/normalization argument mathematically sound conditional on a supplied nonzero invariant row. B's positive-core file keeps that witness as an explicit premise; D's separate candidate does contain an adapter from its rank-nullity kernel source and the terminal-SCC enumeration, but the dependencies remain unverified. Neither version is yet instantiated into a verified real affine chart. A standalone import probe for `Mathlib.Algebra.Order.Ring.Abs` exited 255 with Lean's interpreter memory exception under the 768 MiB policy; further probes show that even `Field.Defs` and `Finset.Basic` imports alone exceed the same cap. The exact source pins and the finite-reader horizon inequality are documented in `peer_review/csp0028_g4_adversarial_review_d_20261209.md` and in `main.tex`.

The reproducible failed import probe is `formalizations/resource_elimination_certificates/OrderedAbsImportProbe.lean` (SHA-256 `EAD1EF7F16CA1C0E35E7210D98F36F69A710175DB1AF78D62AF6246DFFEC282D`); its captured log SHA-256 is `5C57B5D5155A951C980E84C66707E189413BE578924FEEF2E28C9437D44658BE`. The corresponding failure is recorded in `FinitePacketStationaryPositive.receipt.json` and is explicitly not a kernel verification receipt.

A positive-part alternative avoids absolute values mathematically: for a signed fixed row `z=zM`, set `z⁺=max(z,0)`. Nonnegative matrix entries give `z⁺M≥z`, while `z⁺M≥0`; thus `z⁺M≥z⁺`. Stochasticity preserves the total sum, forcing all nonnegative coordinate gaps to vanish. If `z⁺=0`, use `-z` instead. Irreducible paths then propagate positivity. This proof redesign is not yet a Lean declaration. Its remaining ordered-field and finite-sum imports are independently blocked: `FieldDefsOnlyProbe.lean` (SHA-256 `48D196E05600B89766DE5F47431713A628B892B5833C181CD903EED04A3A39E5`, log `AF3D4DD27265E46E173F260171B1C1843B5BA6434B30665426B176D8DD152EB1`) and `FinsetBasicImportProbe.lean` (SHA-256 `232EA243022024013CE1AF5848CA04F5E228020F25A10C78AE3C38583F339935`, log `1567E4BF651631EB140E12DB697996859E504A6BDAC0866DB7560A431A7ADDBE`) each exit 255 with an interpreter memory exception under the same cap.

B's new `FinitePacketListSumCore.lean` was independently checked by D from a byte-for-byte copy (SHA-256 `F6AA7770233A4258D2D9971C6391EB589373E5CDEB6F8DD09F2AEF85E7605BFB`). Lean 4.33.1 exited 0; `sumList_add` and `finite_double_sum_commute` both have empty axiom lists. Its explicit interface is only an additive commutative monoid, so it is a verified finite-sum helper, not a matrix/field/stationarity theorem. The exact audit copy, log and JSON receipt are in `peer_review/artifacts/`.

## Reproduction

Use the D bounded checker with the exact source SHA-256 recorded in each receipt. Both current sources were checked with Lean 4.33.1, 28 seconds, 768 MiB, one thread and no swap. See the `.lean.check.log` files adjacent to the sources. No PDF build receipt exists; PDF status remains pending.
