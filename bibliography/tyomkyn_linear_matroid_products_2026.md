# Mykhaylo Tyomkyn — Linear matroid products

- Primary: https://arxiv.org/abs/2609.16747v2; https://arxiv.org/html/2609.16747v2.
- Version: v2, 2 October 2026; arXiv preprint. No journal publication or formal kernel artifact is cited in the source.
- Theorem 1.2 hypotheses: `a,b≥2`, `m≥a+1`, `n≥b+1`; over any field F, every linearly representable abstract `(a,b)`-birigidity matroid on `[m]×[n]` has a standard birigidity-matrix representation over that same field. The abstract class is defined by rank `an+bm−ab` and every complete `(a+1)×(b+1)` rectangle being a circuit. The proof normalizes the star basis and uses fundamental circuits to force left/right product factorization.
- Corollary 1.4: if the BCDZ potential matroid associated with the generic `BR_{a,b}(m,n)` is linearly representable for every `a,b≥2`, `m≥a+1`, `n≥b+1`, then for each fixed `a,b≥2` the independence problem is deterministic polynomial time.
- Exact CSP-0003 consequence: rank-two matrix completion is the fixed `(a,b)=(2,2)` case. The BCDZ potential matroid `P_{2,2}(m,n)` is known to be a matroid and an abstract birigidity matroid, but linear representability is not proved. Establishing it uniformly would make BCDZ's existing deterministic polynomial-time algorithm unconditional for CSP-0003.
- AI-use disclosure: the author states that ChatGPT assisted with checking/simplifying the proof of Theorem 1.2 and with parts of Theorems 1.5–1.7; the author takes responsibility for the final paper. F4 has reconstructed the theorem chain but has not formally verified it.
