# Mykhaylo Tyomkyn — Linear matroid products

- Primary: https://arxiv.org/abs/2609.16747v2; https://arxiv.org/html/2609.16747v2.
- Version: v2, September 2026; arXiv preprint. No journal publication or formal kernel artifact is cited in the source.
- Theorem 1.2: every linearly representable abstract `(a,b)`-birigidity matroid is representable by a standard birigidity matrix. The proof normalizes a star basis and uses fundamental circuits of complete `(a+1)×(b+1)` rectangles to force the left/right product factorization.
- Corollary 1.4: if the BCDZ potential matroid is linearly representable for all relevant parameters, then for each fixed `a,b≥2` the corresponding independence problem is deterministic polynomial time.
- Exact CSP-0003 consequence: rank-two matrix completion is the fixed `(a,b)=(2,2)` case. The BCDZ potential matroid `P_{2,2}(m,n)` is known to be a matroid and an abstract birigidity matroid, but linear representability is not proved. Establishing it uniformly would make BCDZ's existing deterministic polynomial-time algorithm unconditional for CSP-0003.
- AI-use disclosure: the author states that ChatGPT 5.6 assisted with parts of the proof of Theorem 1.7 and with checking/simplifying the argument. This note treats the paper as a preprint and does not claim independent formal verification.
