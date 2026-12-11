# Finite scaled alignment and a field-free completeness proof for minimum Gram width — edition 9

**Working paper; author-side written proof candidate, independent review, formal verification, priority and PDF pending.** Linked problem: CSP-0019. Byline and paper identifier pending.

Continues [edition 8](../20261211-v8/) at immutable commit `3f23b7d4aade15780d59f958a2ae6a357e7a311a`. The new completeness proof no longer uses a complete DVR realization or fraction-field algebra. A standard finite coefficient-ring/Eisenstein construction is proved directly to obtain a finite thickening of sufficient length; it is a proof device, never constructed by the decision algorithm. Greedy determinant signs, exact scaled alignment, finite graph saturation and simultaneous hyperbolic bases replace the rational alignment, cancellation and denominator steps. An explicit length bound suffices for all of the proof operations, polynomial in the actual dimensions and precision. The short-quotient branch uses finite-margin peeling in this bounded thickening.

The unrestricted exact weighted decision candidate still has charged arithmetic overhead q^{O((e+1)^3(delta+1)^3)} times an absolute polynomial in the actual matrix dimensions and ring length; the minimum identity-width bound is q^{O((e+1)^3)} without requiring the external sharp four-width theorem. The new sufficient deep cut at excess <=3 is 282+187e, larger than the prior rational bound 102+97e; eliminating the proof dependency is not a reduction of that numerical constant.

An independent structural consequence replaces enumeration of diagonal norm classes by two linear congruences per form. More generally, over a characteristic-p finite chain ring, each diagonal pure Frobenius-power equation (one exponent within each equation) is equivalent to at most the ring length many linear congruences. These joint solution fibers are affine submodules. This does not solve general bilinear Gram constraints or mixed-monomial polynomial systems.

All proof calculations are written, not executed. No measured speedup, priority adjudication, independent reviewer verdict or kernel certification is asserted. The algorithm works in the input ring and its quotients; complete removal of the finite proof thickening and the bounded residual search remain further objectives.

- [LaTeX source](main.tex)
- [Bibliography](references.bib)
- [Maturity metadata](metadata.json)
