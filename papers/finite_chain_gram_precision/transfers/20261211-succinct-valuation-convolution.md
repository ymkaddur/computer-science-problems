# Succinct tensor-power restriction costs: extracting the exponential scalar

11 December 2026 — A7 written proof candidate; independent review and priority audit pending. Continuation of [valuation convolution](20261211-valuation-convolution.md), pinned at commit a741b8f539cb493478b6bd0f6aacb876fde83e9f. No model or computation executed. No solution to a registered open problem is asserted.

## Contract

Let R be a finite commutative chain ring of length L with uniformizer pi, and let A,B be matrices whose active Smith exponent lists are explicitly given, or diagonal tensors of any order at least two with those lists. The exponent n>=1 of the tensor power is encoded in binary. The target is the least positive number k of direct-sum copies of B^(tensor n) from which A^(tensor n) can be obtained by arbitrary independent linear leg maps. Return infeasible when no finite k exists. The cost of obtaining Smith data from explicit matrices, including finite-ring arithmetic and label encoding, is additional to the bounds for the integer profile problem below. The full witness maps can have exponential output size; the following theorem concerns exact copy cost or a threshold decision, not fully materialized maps.

The preceding exact restriction theorem says that the necessary and sufficient inequalities are

    C_A(n,j) <= k C_B(n,j),  0<=j<L,
    C_A(n,j) = sum_{u<=j} [z^u] P_A(z)^n,
    P_A(z) = sum_i z^{a_i},

and similarly for B. It follows by inner-rank monotonicity in every shorter quotient and by sorting active Smith slots, matching, and scaling just one leg by the nonnegative difference of matched exponents. The sufficiency for tensors is restricted to weighted diagonal tensors. No full tensor rank test follows.

The direct convolution calculation in the preceding note used O(L^2 log(n+1)) integer operations, but the coefficients could have O(n log(r+1)) bits for rank r. Here we remove the dependence on n in unary, except where forced by the bit length of the requested answer.

## Theorem 1 — polynomial bit decision in the binary power

Assume the two exponent lists are explicit, with total size r_A+r_B, and L is charged numerically as in the earlier note. Given a positive threshold K in binary, deciding k<=K, including the case of infeasibility for every K, takes deterministic bit time polynomial in

    L, r_A+r_B, log(n+1), log(K+1),

and the explicit valuation-input size. Computing the exact least positive k when feasible takes polynomial time in L, r_A+r_B, log(n+1), and the bit length of k itself. If the two lowest-exponent multiplicities coincide, the output has polynomial bit length in these input quantities without an output-size qualification. The proof uses only integer arithmetic and truncated polynomial multiplication, with no factorization of integers or linear forms in logarithms.

Proof.

1. Empty lists and zero tensor powers. For a nonempty profile write P(z)=z^mu(c+Q(z)), where mu is its smallest exponent, c>=1 its multiplicity, and Q has nonnegative integer coefficients and zero constant term. If the list is empty or n mu>=L, its power is zero over R. If A's power is zero, return k=1; if B's power is zero while A's is not, return infeasible. If n mu_A < n mu_B and both powers are nonzero, the inequality fails at j=n mu_A for every k. Otherwise each positive A count has a positive B count. All these tests use binary comparisons/products.

2. Small n. Put d=L-1. If n<=d, use the direct truncated convolution. Its bit sizes O(n log(r+1)) are at most O(L log(r+1)), so this case is already polynomial. This includes n=1 and leaves L=1 to the formula below when n>=1>d=0.

3. Normalize the leading coefficient. Work separately for each profile and form the truncated integer polynomial

    V(z) = (c+Q(cz))/c = 1 + sum_{u=1}^d c^(u-1) [z^u]Q(z) z^u.

Use repeated squaring modulo z^L to obtain f_u=[z^u]V(z)^n, 0<=u<=d. Every intermediate power has exponent h<=n if the unused last squaring is omitted. By the binomial theorem and Q(0)=0,

    [z^u]V(z)^h =
        sum_{0<=t<=min(h,u)} binom(h,t) c^(u-t) [z^u] Q(z)^t.

Since c<=r, Q(1)<=r, and all coefficients are nonnegative, the coefficient is at most (u+1)(n+1)^u max(1,r)^u. Thus no computed integer coefficient needs more than O(L(log(n+1)+log(r+1))+log(L+1)) bits. The same polynomial bound holds for transient nonnegative convolution sums and products (even their crude product bit bound is twice the coefficient bound). Formation costs O(L^2 log(n+1)) schoolbook integer operations and O(L) additional powers of c.

4. Recover all cumulative counts up to a common scalar. Define

    H(n,j) = 0                                  if j<n mu,
    H(n,j) = sum_{u=0}^{j-n mu} c^(d-u) f_u     otherwise.

Then all H are explicitly formed nonnegative integers of at most
O(L(log(n+1)+log(r+1))+log(L+1)) bits, by the preceding estimate and a sum of at most L terms. The exact identity is

    C(n,j) = c^(n-d) H(n,j).

It follows by substituting z/c in V and multiplying by c^n and z^(n mu). The exponent n-d is positive in this branch, and the large scalar is never formed at this step. Compute the maximum H_A(n,j)/H_B(n,j) over positive A counts by cross multiplication; retain an actual numerator a and denominator b of the maximizing pair, both positive integers. Let B_0=max(bitlength(a),bitlength(b),1). The copy cost is exactly

    k = max(1, ceil((a/b)(c_A/c_B)^(n-d))).

5. Exact comparison without large integers unless affordable. Write t=n-d. If c_A=c_B, use integer comparison/division directly. If c_A<c_B, then

    (c_B/c_A)^c_B >= (1+1/c_B)^c_B >= 2

by Bernoulli's inequality. When floor(t/c_B)>=B_0, the positive ratio (a/b)(c_A/c_B)^t is strictly below one, so return k=1. Otherwise t<c_B B_0. Because c_B<=r_B, the two full integer powers now have polynomial bit size in the stated input, and exact comparison and integer division suffice.

If c_A>c_B, use (c_A/c_B)^c_B>=2. For the threshold test, if floor(t/c_B)>=B_0+bitlength(K), the ratio is strictly greater than K (use a>=1, b<2^B_0, K<2^bitlength(K)), so reject. Otherwise t<c_B(B_0+bitlength(K)) and form the powers with polynomial bit size. The threshold result is just a c_A^t <= K b c_B^t.

For exact output in the last case, the answer itself has bit length at least floor(t/c_B)-B_0 when this quantity is positive, since k>=the positive ratio. In fact floor(t/c_B)<B_0+bitlength(k). Hence directly forming powers has bit size polynomial in the input and the actual output bit length, without needing that bit length in advance. All integer operations can be performed by elementary polynomial-bit arithmetic. This proves both bounds. The equal-multiplicity case is explicitly bounded by a and b. QED.

The bound does not count construction of full Smith bases for tensor powers. The earlier rank/unrank witness construction has cost polynomial in n, L and the explicit base size per active slot, not necessarily polynomial in log n; an explicit word of n symbols already costs Omega(n) bits in general. The present theorem does not claim that cost has vanished.

## Example and failure of a naive bound

For P_A=1+z, P_B=1+z^2, take n encoded in binary and L=3. The exact cumulative comparison gives k=n+1: at j=1, counts are n+1 and 1; at j=2 the ratio (1+n+binom(n,2))/(1+n) is no larger than n+1. The equality of leading multiplicities means the answer uses O(log n) bits; there is no need to form integers of bit length Theta(n). If P_A=2, P_B=1 (both have only unit slots), k=2^n, which needs n+1 output bits. A universal input-only poly(log n) *explicit output* theorem is therefore false. The threshold comparison still takes polynomial bit time in log n and log K.

## Theorem 2 — mixed powers and the remaining exponential-product comparison

For mixed products of explicitly described valuation profiles P_i(z) raised to independently binary-encoded powers n_i, and likewise Q_j(z) raised to m_j, perform the same shift and normalization separately, and multiply the normalized series modulo z^L. For each factor use the common denominator c_i^d (even when n_i<d), with coefficients c_i^(d-u)[z^u]V_i(z)^n_i. The product of these integer polynomials modulo z^L and its cumulative sums have bit size polynomial in L and the total binary input to the factors: each factor coefficient has the bound in Theorem 1, and multiplying k degree-<L polynomials adds at most (k-1)log_2 L bits to the sum of their individual coefficient bit bounds. The total minimum valuation shift is sum_i n_i mu_i, calculated in binary before any polynomial work.

The actual counts then have a common scalar product_i c_i^(n_i-d); move negative exponents to the denominator. The restriction criterion and maximum over cumulative-count ratios consequently reduce the threshold decision for mixed products to comparison of two products of binary-encoded positive integers raised to binary-encoded nonnegative powers (incorporating the retained numerator, denominator and K as bases of exponent one). The zero-power cases and unsupported positive counts are handled exactly as in Theorem 1. This reduction is polynomial in the binary input and numerical L; scalar comparison is the only remaining operation for which this argument does not supply a general polynomial-bit algorithm.

Conversely, for *binary multiplicity profiles*, the general product-of-exponentials inequality reduces to such a mixed-product threshold test: use only exponent-zero slots, with multiplicities equal to the bases, take the indicated powers, and ask K=1 in any fixed finite chain ring (even Z/4). The copy criterion reduces to the numerical inequality of the two products. This is a polynomial reduction for compressed profiles, not for explicit dense matrices with arbitrary binary-encoded multiplicities, which would have to be expanded first.

The source of the scalar comparison boundary is Etessami, Stewart and Yannakakis, *A note on the complexity of comparing succinctly represented integers, with an application to maximum probability parsing*, ACM TOCT 6(2), 2014, DOI 10.1145/2601327, arXiv:1304.5429v3, Problem 2 and Proposition 3.7. Its distinction between equality and inequality is the antecedent. Their fixed-number-of-bases polynomial-time comparison via quantitative linear forms in logarithms implies a separate polynomial-bit threshold test for a bounded number of mixed factors with binary multiplicities, and output-sensitive computation of k by doubling/binary search. In particular it applies to a single pair of powered profiles even if their multiplicities are binary-encoded. We do not use that external theorem in Theorem 1, do not assert a proof of the general scalar-comparison problem, and do not infer impossibility from it. The reduction also identifies why naively cancelling just the largest leading base in a mixed product is not a sound general algorithm.

## Boundaries and verification state

- The proof is exact for matrix restriction and weighted diagonal tensor restriction only. A single cut profile, or all cut profiles, is not a complete invariant for general tensors (the W-tensor counterexample in the preceding note).
- Symmetric Gram factorization has the additional constraint on the two leg maps. No equivalence to minimum symmetric Gram width is asserted.
- Theorem 1 charges the explicit list lengths; its elementary unequal-base bound uses c_B<=r_B. It does not silently treat an arbitrary binary multiplicity as unary input. The mixed-profile reduction makes the compressed-input boundary explicit.
- All proofs here are author-side written derivations. No executed math check or benchmark, independent peer-review verdict, priority adjudication or kernel certification. The earlier convolution theorem and the known succinct-integer comparison problem are credited as antecedents.
