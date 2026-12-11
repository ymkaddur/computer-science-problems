# Anchored orthogonal complements and classification-free exact Gram representation — edition 6

**Working paper; author-side written proof candidate, independent review, formalization, priority and PDF pending.** Linked problem: CSP-0019. Byline and paper identifier pending.

This new edition preserves editions 1–5, and continues directly from revision `a34140d9dbd86849125b7626903ebf5a3721c5a1`. Its principal candidate theorem covers arbitrary symmetric unimodular weighted ambients: exact decision and construction in fixed-parameter bit time and space in (q,e,delta), with no dependence on the number or multiplicities of occupied scales in the parameter factor. Minimum identity width follows by a finite constructive upper bound. The proof uses a finite complement cokernel identity, a nonminimal anchored factor, a weighted two-parity solver in the saturated perpendicular, and general hyperbolic peeling. It forms no auxiliary ring or field, including for short input lengths, and uses no integral quadratic representation/classification theorem. The existential structural DVR realization and elementary characteristic-zero field algebra remain mathematical dependencies. The finite-margin sector avoids even the DVR theorem.

The source-defined shortest appended self-orthogonal extension is a consequence by the known reduction to minimum Gram width, not a separately counted resolution. A common-complement principle for several forms and exact counterexamples distinguish simultaneous from separate feasibility. Large constants are theoretical; no measured speedup or implementation performance is asserted.

- [LaTeX source](main.tex)
- [Bibliography](references.bib)
- [Maturity metadata](metadata.json)
- [Unexecuted Lean candidate for the complement-image and coefficient-transport lemmas](supplements/AnchoredComplement.lean)

A predecessor review is not an independent review of this edition. The full unrestricted theorem is submitted as a working mathematical proof for independent critique, not a certified resolution or a priority announcement.
