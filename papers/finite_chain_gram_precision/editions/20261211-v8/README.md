# Even saturation with constant additive hyperbolic width — edition 8

**Working paper; written proof, independent review, formal verification, priority and PDF pending.** Linked problem: CSP-0019. Byline and paper identifier pending.

Continues [edition 7](../20261211-v7/) at immutable commit `bc947b9f884b94d142fb901479b268d07e8e91d3`. Replaces the scale-dependent wide constructor by a finite saturation of even forms. With at least four positive Smith dimensions, a two-digit half-norm criterion finds a primitive direction that can be divided preserving evenness. Each step decreases the Smith-exponent sum exactly by two and retains a finite pullback. Terminal positive dimension is at most three; together with the even unimodular core, at most five residual rows require a direct hyperbolic construction. The new additive overhead is at most five in a hyperbolic ambient and eleven in any unimodular symmetric ambient when the norm classes are admissible, independently of ramification.

The wide branch of the preceding general weighted Gram decision proof now has constant overhead. In the other branches its bounded-size gap solver requires only O((e+1)(delta+1)) precision, giving q^{O((e+1)^3(delta+1)^3)} charged arithmetic overhead. Minimum identity width follows with q^{O((e+1)^3)} overhead even without the known sharp four-width theorem. These are theoretical bounds, not runtime measurements or independent certification. The general proof still relies on the existential DVR realization and elementary rational algebra; the new even wide constructor is entirely finite. The manuscript includes a sharp local obstruction in positive dimension three, an exact positive four-dimensional regression, and a counterexample to treating arbitrary even saturation as minimum-preserving.

- [LaTeX source](main.tex)
- [Bibliography](references.bib)
- [Maturity metadata](metadata.json)
