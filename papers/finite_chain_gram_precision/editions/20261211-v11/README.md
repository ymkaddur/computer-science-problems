# Flexible isotropic graphs and an intrinsic parameter-polynomial Gram algorithm — edition 11

**Working paper; author-side written proof candidate, independent review, formal verification, priority and PDF pending.** Linked problem: CSP-0019. Byline and paper identifier pending.

Continues [edition 10](../20261211-v10/) at immutable commit 463eb8cd5d6d07910bcba2e2bdf8dbb42a8e0b8c. The unrestricted written arithmetic bound q^O((e+1)^2) times an absolute polynomial in dimensions and length is now proved without a proof-only finite extension or precision-margin restriction:

- Primitive isotropic submodules pull back under arbitrary matrix maps. Two parity cores give rank at least ceil((d-12)/2) in any symmetric form of dimension d. Applying this in the actual perpendicular of a saturated source core removes least-scale planes exactly at every input length, retaining at most eight.
- A finite Gram factor's parity-normalized graph can be saturated by a symmetric correction F supported on compatible digits, satisfying DFD=0 exactly. Weighted Schur elimination preserves the normalized constraints, even at the last scale.
- The direct sum of three primitive isotropic relations replaces shallow alignment. Common parity blocks cancel with a loss of at most 4e+2 digits, independent of dimension; the primitive relation lifts back within the input ring.
- Deep representation is equivalent, at the explicit gap in the manuscript, to a primitive isotropic rank predicate on compatible parity types. Only a twelve-dimensional core needs a rank test, with at most 2^12 q^(36(e+2)) low-precision charts and exact linear high-digit corrections. Bounded signed reconstruction supplies the scaled factor at D=(3n+1)+(4n+1)e+(2n+1)ceil(e/2), n=12+delta.
- A companion-normalization refinement removes off-diagonal and high-digit enumeration in sufficiently deep primitive positive-scale blocks.

The full algorithm uses actual complement DP, one deterministic per-scale source decomposition, and the bounded-state saturation automaton of edition 10. Only the finite predecessor lemmas are retained, not their auxiliary extension arguments. The proof uses no DVR, fraction field, compatible longer finite ring, or local classification. Remaining bounded state/chart enumeration, arithmetic input contracts, independent verification and priority are explicit. No claim of an enumeration-free algorithm, uniform binary-parameter polynomial time, or measured runtime improvement.

- [LaTeX source](main.tex)
- [Bibliography](references.bib)
- [Maturity metadata](metadata.json)
