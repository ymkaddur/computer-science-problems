# CSP-0019 prior-art boundary — 2026-12-09

Status: source-grounded scope memorandum; not an originality or priority certificate.

## 1. Beli: good-BONG existence, formation and representation are prior art

1. Constantin N. Beli, “Representations of integral quadratic forms over dyadic local fields,” *Electronic Research Announcements of the American Mathematical Society* **12** (2006), 100–112, DOI 10.1090/S1079-6762-06-00165-X. The good-BONG/maximal-norm-splitting algorithm is explicitly attributed to §7 of this paper by Beli’s later papers. The 2009/2010 classification paper states that an explicit algorithm for a maximal norm splitting and hence a good BONG is in [B1, §7]; the 2022 representation paper calls it a simple algorithm in [B2, §7]. Consequently neither existence nor qualitative construction of good BONGs is a new CSP-0019 result.

2. Constantin N. Beli, “Representations of quadratic lattices over dyadic local fields,” arXiv:1905.04552v2 (31 May 2022). Theorem 2.1 gives necessary and sufficient conditions for integral representation `N ↪ M` over a general dyadic local field, in good-BONG terms, **assuming the rational quadratic-space representation `F N ↪ F M`**. In Beli's notation, the four conditions compare (i) norm exponents and adjacent exponent sums, (ii) the clipped relative defect `d[a_{1,i}b_{1,i}]` against `A_i`, (iii) a prefix representation when `R_{i+1}>S_{i-1}` and `A_{i-1}+A_i>2e+R_i-S_i`, and (iv) the second exceptional prefix representation under `S_i≥R_{i+2}>S_{i-1}+2e≥R_{i+1}+2e`. The introduction explicitly says the good-BONG algorithm is in [B2, §7], i.e. Beli's 2006 paper. Theorem 2.1 is established prior art and must not be recast as a new criterion. Beli explicitly distinguishes general dyadic fields (finite extensions of Q₂, possibly ramified) from the easier unramified 2-adic case. Primary source: https://arxiv.org/abs/1905.04552, §2, Theorem 2.1.

3. Constantin N. Beli, “A new approach to classification of integral quadratic forms over dyadic local fields,” *Transactions of the American Mathematical Society* **362** (2010), no. 3, 1599–1617, DOI 10.1090/S0002-9947-09-04802-8 (preprint arXiv:0903.3726). Its §2 forms maximal-norm modular components of rank at most two and assembles their BONGs into a good BONG; the paper points to Beli 2006, §7, for an explicit algorithm. Theorem 3.1 states that for equal-rank lattices `L,K` over a dyadic local field with `F L ≅ F K` and chosen good BONGs, `L ≅ K` iff (i) all norm exponents `R_i=S_i`, (ii) all `α_i=β_i`, (iii) the prefix products satisfy the relative-defect inequalities, and (iv) the indicated rational-prefix representations hold whenever `α_{i-1}+α_i>2e`. This is prior art for good-BONG formation and the integral-isometry criterion; its rational-space isometry and good-BONG hypotheses are essential. Primary source: https://arxiv.org/abs/0903.3726, §2 and §3, Theorem 3.1.

## 2. New close prior art: finite-chain-ring minimal Gram factorization

Junmin An, Jon-Lark Kim, Hongwei Liu and Jinquan Luo, “Minimal factorization of symmetric matrices over finite chain rings,” arXiv:2612.11326v1 [cs.IT], submitted 7 December 2026.

This is exceptionally close to the finite-ring branch of CSP-0019 and must be treated as a first-order comparator, not an incidental citation:

- The paper's §2 canonical-form statement (Theorem 2.1) is explicitly attributed to prior references [7,16], not presented as a new result of An–Kim–Liu–Luo. It reduces a symmetric matrix by congruence to `⊕ᵢ πⁱ Sᵢ ⊕ 0` with symmetric unimodular blocks.
- Proposition 4.4 characterizes existence of `A = B Bᵀ` by the condition that every diagonal entry is a square in `R/2R`.
- Lemma 4.3 applies specifically to alternating matrices (symmetric with zero diagonal) over finite chain rings of characteristic two. It gives a congruence reduction to scaled hyperbolic planes `π^{b_j}H` and proves that the number of nonzero Smith invariant factors is even. It is not a general Smith-normal-form theorem for arbitrary symmetric matrices.
- Lemma 4.7 and Theorem 4.8 give the exact minimum-column count in characteristic two from the canonical blocks and the exceptional vector condition `s ∉ π im A`. More explicitly, for nonempty symmetric `A` with square diagonal entries and canonical form `⊕ᵢ πⁱSᵢ`, put `r=Σ n_i`; then `ν(A)=r+δ`, where `δ=1` precisely when `r>0`, all `n_i=0` for `i≥⌈e/2⌉`, and every diagonal entry of every nonempty block `πⁱSᵢ` lies in `(π^{2i+2})`; otherwise `δ=0`. The theorem is for finite chain rings of characteristic two.
- Theorem 4.10 gives `r ≤ ν(A) ≤ r+3` for even characteristic greater than two, under the square-diagonal existence condition and the stated nonempty canonical-block hypotheses. Its proof invokes the existence of a complete DVR lift `D` with quotient `R≅D/(ω^e)` (Lemma 2.4), proves that `D` has characteristic zero, and uses an integral sum-of-squares theorem to compress to at most `r+3` columns. Thus the existence of a characteristic-zero complete-DVR lift and the width-three bound are already prior art; the paper does not give a bit-effective presentation, finite-representative search, Smith/terminal certificate pipeline, or exact minimum for characteristic `2^s>2`.

Accordingly CSP-0019 must not claim as new: finite-chain-ring existence of symmetric Gram factorizations under the diagonal-square condition; the exact characteristic-two minimum-column formula; the alternating-matrix hyperbolic congruence reduction; or the general even-characteristic `r`-to-`r+3` bound. These are stated and proved in the 2026 paper. The exact minimum-column formula for the mixed-characteristic finite chain rings of characteristic `2^s>2` is **not** supplied by Theorem 4.10, which only gives a width-three interval; a genuinely exact decision result there is not subsumed by this paper.

The paper's displayed proofs do not state a bit-complexity theorem, an explicit finite-representative transfer-certificate format, a kernel-checked Lean development, or an end-to-end Smith/terminal algorithm with preservation and complexity receipts. Its use of Lemma 2.4 is existential and not an effective algorithm for recovering or operating on a supplied Eisenstein/unramified presentation. Absence from the paper is not proof of global novelty. These are candidate differentiators only if CSP-0019 actually supplies and verifies them, and a broader literature search still finds no equivalent result.

## 3. What may remain genuinely contributory

The defensible research target is not another existence theorem, a good-BONG criterion, or a claim that finite-chain rings admit characteristic-zero DVR lifts. It is an effective, auditable realization of a **supplied explicit** dyadic DVR quotient presentation and a complete finite algorithm, with:

1. explicit finite representatives and a faithful valuation on the actual supplied ring and fraction field, including the zero/infinity convention and `v(2b)=e+v(b)`;
2. a concrete and verified congruence matrix for norm transfer, including integral inverse, bilinear block identities, donor/recipient invariants, preservation of chosen representatives and all valuation cases;
3. a connected good-BONG constructor whose output is tied to the original finite presentation, with effective Smith witnesses, terminal extraction, reconstruction and a proof that every recursion terminates;
4. a transparent complexity bound charging input-presentation arithmetic, finite-representative enumeration, transfer steps, Smith reduction, terminal extraction and direct verification separately;
5. end-to-end Lean statements linking these data to the actual finite-chain factor constructor and its output, rather than a collection of abstract helper lemmas.

Even these are candidate contributions, not certified novelty. An–Kim–Liu–Luo already give the existence criterion and the `r`-to-`r+3` mixed-characteristic bound; Beli subsumes qualitative good-BONG formation, the representation criterion and the isometry criterion. A paper must state the exact input representation and quotient data that are supplied; it cannot claim arbitrary black-box ring-presentation recovery or the first characteristic-zero DVR lift unless those distinct problems are separately solved.

## 4. Primary references

- Beli (2006), DOI: https://doi.org/10.1090/S1079-6762-06-00165-X ; journal page: https://www.aimsciences.org/article/id/1d1d545e-62cc-49fc-bb2a-4f4702b8634f
- Beli (2010), DOI: https://doi.org/10.1090/S0002-9947-09-04802-8 ; preprint: https://arxiv.org/abs/0903.3726
- Beli (2022), arXiv: https://arxiv.org/abs/1905.04552
- An–Kim–Liu–Luo (2026), arXiv: https://arxiv.org/abs/2612.11326

No priority claim is made in this memorandum.
