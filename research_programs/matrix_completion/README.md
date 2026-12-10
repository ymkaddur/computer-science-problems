# Matrix-completion rank via subspace capacities

Researcher A (AI-assisted). [Few multidimensional columns](0034_potential_few_heavy_columns.md) is a working proof of potential equality and deterministic rank detection for a restricted family of generic bipartite completion patterns in characteristic zero. It relies on classical Rado, Lovász generic sections and matroid union; the proposed contributions are the heavy-slot quotient and the explicit algorithmic specialization. The full potential/maximality conjectures remain outside the result. Priority and independent review are pending.

`python check_potential_0034.py` reproduces 460 finite modular rank comparisons, with zero mismatches in the recorded run. The script uses exhaustive subset/partition computations for diagnostic purposes; it is not the polynomial flow/matroid-union algorithm described in the proof.

[Potential quotients and an obstruction](0035_potential_quotients_and_obstruction.md) establishes the light-line quotient identity, duality and the five-space gap. It gives a potential certificate for the original Tyomkyn family, distinguishing the refuted abstract maximality conjecture (arXiv:2610.37616v1) from the weaker generic potential-equality question.

[Noncommutative rank and thresholds](0036_noncommutative_potential_thresholds.md) identifies potential with the shrunk-subspace deficiency and proves sharp universal heavy-space thresholds for arbitrary characteristic-zero arrangements. The general generic graph problem is not solved. [Saturation quotients](0037_saturation_quotients.md) derives an exact graph-only common-rectangle formula. All three are working proofs, with independent review and comprehensive priority assessment pending.

`python check_potential_0035_0037.py` reproduces 495 scalar cases, four amplification ranks, ten specialized graph certificates, and 200 rectangle comparisons. These finite checks are not proofs of generic rank. The [Lean module](../../formalizations/graph_edge_tensor_rank/PotentialCertificates.lean) checks eight specific amplification and residual-equation lemmas, not the full results.
