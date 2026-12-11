# Integral isotropic peeling and a scale-count parameter — edition 5

**Working paper; written proof, independent review, priority, Lean and PDF pending.** Linked problem: CSP-0019. Byline and paper identifier pending.

This edition is a continuation from exact predecessor commit `fb8c80de29d3a594318519f96ce18241e09043a5`; earlier editions are unchanged. The new integral peeling theorem removes all but one displayed scaled hyperbolic plane even for imprimitive representations and different scales. Combining it with the previously developed finite actual-core and complement algorithms gives fixed-parameter exact Gram decision and construction in the number of distinct positive Smith scales instead of their multiplicity. For long input rings it forms no auxiliary ring or field; short rings use a bounded compatible finite extension. The proof uses existential DVR realization and elementary algebra but no local quadratic classification or integral representation theorem. A second peeling theorem uses finite Smith coordinates and an exact norm correction at precision margin L >= lambda+2a+3e+1. It gives a wholly finite FPT algorithm in the maximum Smith exponent when L >= 3lambda+3e+1. An odd binary ambient falsifies unconditional removal of the final plane.

- [LaTeX source](main.tex)
- [Bibliography](references.bib)
- [Edition metadata](metadata.json)

Unbounded occupied-scale count outside the prior deep sector remains open in this approach. No software test, formal certificate, PDF, independent review, canonical adjudication, or priority verdict is claimed.
