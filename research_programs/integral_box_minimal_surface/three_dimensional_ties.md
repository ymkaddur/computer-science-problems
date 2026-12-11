# Ties among integral boxes of minimal surface in dimension three

**Status.** WORKING_PROOF: an elementary written proof, unreviewed. This is a partial result on a question left open in the source below. It does not settle that question, and no priority is claimed.

## Source question

J. Rotgé and G. Tenenbaum, *On integral boxes of minimal surface*, [arXiv:2602.02349v1](https://arxiv.org/abs/2602.02349v1), §1.

For k ≥ 2 the source defines problem (P_{n,k}):
- minimize Σ_h 1/d_h over factorizations n = d_1⋯d_k into positive integers;
- list the minimizer in increasing order.

The authors note that uniqueness of the solution is not guaranteed in general ("We leave this question open for the time being"). They report numerical uniqueness for k ∈ {3, 4, 5} and n ≤ 10^8.

For k = 3 we have Σ 1/d_h = e_2/n, where e_2 = ab + bc + ca. So (P_{n,3}) minimizes e_2 over factorizations n = abc, and its solution is unique iff exactly one multiset {a, b, c} attains the minimum.

## Lemma T (structure of a tie)

Let T = {a, b, c} and T' = {a', b', c'} be distinct multisets of positive integers with abc = a'b'c' and e_2(T) = e_2(T'). Then:
- Δ := e_1(T) − e_1(T') is a nonzero integer;
- T and T' have no common element;
- for every t ∈ T, Π_{t'∈T'} (t − t') = Δ t², and in particular Π_{t'∈T'} |t − t'| ≥ t².

*Proof.*
1. Put p_T(x) = (x − a)(x − b)(x − c) = x³ − e_1x² + e_2x − e_3. Then p_{T'}(x) − p_T(x) = Δx².
2. If Δ = 0, the two polynomials coincide, and so T = T'. Hence Δ ≠ 0.
3. For t ∈ T we have p_T(t) = 0, so p_{T'}(t) = Δt² ≠ 0. ∎

So in a tie, every edge of one box is far from every edge of the other, in the multiplicative sense of Lemma T. Lemma T uses k = 3 essentially: for k ≥ 4, p_{T'} − p_T has several monomials.

## Theorem U (near-cubic uniqueness)

Let N = n^{1/3}. If some factorization n = abc has

  ab + bc + ca < 3N² + N^{4/3}/100,

then (P_{n,3}) has a unique solution.

Equivalently, if (P_{n,3}) has two solutions, the minimal surface 2e_2 exceeds the cube bound 6n^{2/3} by at least n^{4/9}/50.

*Proof.*

1. **Both minimizers are nearly cubic.** Let T ≠ T' be two solutions. Both have e_2 < 3N² + N^{4/3}/100. Put θ := e_2/N² − 3; then θ < N^{−2/3}/100 ≤ 1/100.
2. **A one-variable bound.** Fix an element t of T ∪ T', and put w = t/N and u = √w. The other two normalized edges x, y satisfy xy = 1/w. By AM–GM,

     e_2/N² = 1/x + 1/y + 1/w ≥ 2√w + 1/w.

   Hence θ ≥ φ(u) := (u − 1)²(2u + 1)/u².
3. **Locating u.** φ'(u) = 2(u − 1)(u² + u + 1)/u³, so φ decreases on (0, 1) and increases on (1, ∞). Since φ(0.94) > 0.0117 and φ(1.061) > 0.0103, both exceeding 1/100, we get u ∈ (0.94, 1.061).
4. **Bounding |t − N|.** On that interval,

     (w − 1)² = (u − 1)²(u + 1)² ≤ θ · u²(u + 1)²/(2u + 1) ≤ θ · (1.061² · 2.061²)/2.88 < 1.661 θ.

   So |t − N| < 1.289 √θ · N < 0.129 N^{2/3}.
5. **Contradiction with Lemma T.** For t ∈ T and t' ∈ T', |t − t'| < 0.258 N^{2/3}, so Π_{t'} |t − t'| < 0.0172 N². But t > N − 0.129N^{2/3} ≥ 0.871N, so t² > 0.758N². This contradicts Lemma T. ∎

## Corollary V (a divisor criterion, and families)

If n = abc with |a − N|, |b − N|, |c − N| all at most N^{2/3}/14, then (P_{n,3}) has a unique solution.

*Proof.*
1. With x_i = a_i/N we have Σ ln x_i = 0, so

     e_2/N² − 3 = Σ_i (1/x_i − 1 + ln x_i).

2. The function (1/x − 1 + ln x)/(x − 1)² is decreasing on [13/14, 15/14]. At x = 13/14 its value is below 0.552.
3. Hence θ ≤ 0.552 · 3 · (N^{−1/3}/14)² < N^{−2/3}/100, and Theorem U applies. ∎

**Families.**
- **Perfect cubes.** Uniqueness is trivial: AM–GM equality.
- **n = m²(m + 1) with m ≥ 14.**
  - By the alternating binomial series, (1 + x)^{2/3} ≥ 1 + 2x/3 − x²/9 for 0 ≤ x ≤ 1.
  - So the factorization (m, m, m + 1) has e_2 − 3N² ≤ 1/3.
  - Theorem U applies once n^{4/9} > 100/3, i.e. n ≥ 2 670.
- **n = m(m + 1)(m + 2) with m ≥ 53.**
  - Write M = m + 1. Then e_2 = 3M² − 1 and N³ = M³ − M.
  - From (1 − x)^{2/3} ≥ 1 − x, the excess is at most 2.
  - Theorem U applies once n^{4/9} > 200, i.e. n > 150 600.

The smaller members of these two families lie inside the range n ≤ 10^8 of the source's numerical check. That check was not re-run here.

## Scope

- The criterion covers a set of n of density zero: those n with an almost-cubic factorization at scale n^{2/9}. Uniqueness for general n with k = 3 remains open.
- Nothing is claimed for k ≥ 4.
- A natural next step is to show that a tie forces both minimizers to have e_2 − 3N² ≫ N^{4/3}, and to compare this with the typical size of the minimal excess. The excess is governed by the distribution of divisors in short multiplicative windows, and the source estimates its mean values.
