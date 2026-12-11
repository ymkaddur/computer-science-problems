# Constant-dimensional integral cores, sparse hyperbolic coordinates, and linear denominator bounds — edition 7

**Working paper; author-side written proofs, independent review, formalization, priority and PDF pending.** Linked problem: CSP-0019. Byline and paper identifier pending.

This edition strengthens the unrestricted weighted Gram decision candidate in the immutable [edition 6](../20261211-v6/) at revision `8d2e4a5ebf31b9565fc8a38a8c0a85918f410889`, without modifying earlier editions.

- Two-coordinate Frobenius expansion modulo 2 gives a primitive even-norm submodule of codimension at most two and an actual unimodular core of dimension at most six (four when the quotient modulo 2 has length one; two for all-even forms). The proofs are entirely finite.
- Dual Smith-coordinate changes concentrate any s marked rows on at most 2s hyperbolic planes. This eliminates the previous repeated-copy label-multiplicity enumeration and reduces complement-DP candidate rows to at most 28 ring coordinates.
- One simultaneous signed alignment of rational hyperbolic bases proves the denominator exponent bound D(n,b,e)=(3n+4)b+(3n+2)e. It replaces the prior exponential recurrence. The sign averaging is existential, not an enumerated algorithmic step on the original input.
- The resulting explicit arithmetic overhead is q^{O((e+1)^4(delta+1)^4)} times an absolute polynomial in the actual dimensions and length, including formation and reconstruction. The sufficient deep cut at excess at most three is 102+97e; the looser 102+131e cut remains valid. Minimum identity width using the externally proved four-width bound has overhead q^{O((e+1)^4)}. Without that bound the elementary upper width gives q^{O((e+1)^8)}.

[LaTeX source](main.tex) · [Bibliography](references.bib) · [Maturity metadata](metadata.json)

These are theoretical charged arithmetic bounds, not measured performance. Bit cost additionally charges the supplied arithmetic primitives and encoded input. The general completeness proof retains existential DVR realization and elementary field algebra, but forms no auxiliary field or ring and uses no quadratic-form classification. No independent review of the principal theorem or kernel check of this edition has been obtained.
