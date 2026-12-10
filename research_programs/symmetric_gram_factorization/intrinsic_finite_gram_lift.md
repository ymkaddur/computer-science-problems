# Intrinsic congruence stability and Gram lifting over finite chain rings

10 December 2026. **WORKING_PROOF.** Written argument; independent review and formalization pending.

## 1. Statement

Let R be a finite commutative chain ring with uniformizer pi, nilpotence length L, and 2 = unit times pi^e with 1 <= e < L. Write J^k = pi^k R, with J^k = 0 for k >= L. All valuations below mean ideal membership in this finite ring. Let A be a symmetric r-by-r matrix, r>0, with Smith decomposition

\[
A=U\operatorname{diag}(\pi^{a_1},\ldots,\pi^{a_r})V,
\qquad 0\le a_i<L,
\qquad \lambda=\max_i a_i,
\]

where U,V are invertible. No nonsingularity over a field is assumed. The ring need not be provided as a quotient of a DVR.

**Theorem 1 (finite congruence stability).** Put c=2e+lambda and k_0=min(L,c+1). If B is symmetric and B=A modulo J^{k_0}, there is an explicitly constructible invertible Y over R such that

\[
Y B Y^{\mathsf T}=A .
\]

When k_0<L, Y is the identity modulo J^{e+1}. In particular, for every width m, A has a Gram factor with m columns over R if and only if its reduction modulo J^{k_0} does. From any factor over that quotient one can construct a factor over R of exactly the same width, preserving its entries modulo J^{e+1} but not necessarily modulo J^{k_0}.

The threshold agrees with the valuation threshold used for stability of integral dyadic lattices in earlier work. The contribution here is a proof and correction algorithm within R, with no division in its fraction field, no integral-lift classification, and no reconstruction beyond the precision of R.

## 2. Scaled inverse and exact one-step correction

Suppose B=A modulo J^k where k>lambda. Each entry of U^{-1}(B-A)V^{-1} is in J^k. For each row i choose its entrywise quotients by pi^{a_i} in J^{k-a_i}. This forms a matrix M in J M_r(R) satisfying

\[
B=U\operatorname{diag}(\pi^{a_i})(I+M)V.
\]

I+M is invertible by the finite geometric series (or ordinary elimination over the local ring). Define

\[
D=V^{-1}(I+M)^{-1}
   \operatorname{diag}(\pi^{\lambda-a_i})U^{-1}.
\]

Then D B = pi^lambda I exactly. Symmetry gives B D^T = pi^lambda I. The construction avoids cancellation of powers of pi, which would be invalid in R.

Suppose further k>c. The symmetric error E=A-B is in J^k. Choose a symmetric Q in J^{k-e-lambda} entrywise with

\[
2\pi^\lambda Q=E .
\]

Such a choice exists because 2 has valuation e and k>e+lambda. In the upper triangle choose any allowed preimage; copy it to the lower triangle. Nonuniqueness of the division is harmless. Set Y_k=I+QD. This is invertible since Q is zero modulo J. Its Gram congruence is

\[
\begin{aligned}
Y_k B Y_k^{\mathsf T}
 &= B+QDB+BD^{\mathsf T}Q^{\mathsf T}
      +QDBD^{\mathsf T}Q^{\mathsf T}\\
 &= A+\pi^\lambda QD^{\mathsf T}Q^{\mathsf T}.
\end{aligned}
\]

The final term lies in J^{2k-2e-lambda}. Thus the new error precision is at least

\[
k'=\min(L,2k-c).
\]

This is an exact algebraic estimate in R, including the case k'=L when the error is zero. It improves on an estimate based solely on the size of Q: one factor of pi^lambda is recovered from the identity DB=pi^lambda I.

Recompute M,D from the new B, retaining the original A,U,V and lambda. Each step doubles the excess k-c until it reaches L-c, preserves symmetry, and supplies an invertible congruence. If L<=c+1 then the hypothesis already gives A=B. Otherwise at most ceil(log_2(L-c)) correction rounds are needed starting at k=c+1. The product of the Y_k is the claimed Y. Each Y_k is the identity modulo J^{e+1}. All operations and quotients take place in the original ring.

For a factor X_0 modulo J^{k_0}, choose any entrywise lift X and apply the theorem to B=XX^T. The factor YX satisfies the exact Gram equation and reduces to the same X_0 only modulo the correction precision J^{e+1} in general; preservation modulo J^{k_0} is neither necessary nor claimed. The forward implication is reduction.

A general symmetric matrix can first be reduced by a congruence to a Smith-supported symmetric block direct sum a zero block. To see the reduction, choose the least valuation a<L of any remaining entry. If a diagonal entry has valuation a, take it as a unary pivot. Otherwise take a minimum-valuation off-diagonal entry and its two indices as a binary pivot: dividing the block by pi^a yields a matrix invertible modulo J (zero diagonal and nonzero off-diagonal in the residue field). In either case write the pivot block as pi^a times an invertible matrix. Every cross entry is divisible by pi^a; choose exact quotients, multiply by the inverse of the normalized pivot and use the resulting triangular congruence to clear the cross block. Recurse on the residual symmetric block until it is zero or empty. The supported block has only nonzero Smith factors. Projection to it and appending zero rows preserve the minimum width in both directions. The theorem applies to that block; applying the scaled inverse construction directly to a block with zero Smith factors would be invalid.

## 3. Sharpness in the worst case

Take R=Z/(2^{lambda+3}), lambda=2a even, and A=[5*2^lambda]. Here e=1 and k_0=lambda+3=L. The reduction of A modulo 2^{lambda+2} equals [2^lambda] and has a width-one factor [2^a].

But no width-one factor exists over R. If x^2=5*2^{2a} modulo 2^{2a+3}, its valuation forces x=2^a u with u odd, and then u^2=5 modulo 8, impossible since the square of every odd integer is 1 modulo 8. The two-column factor [2^a,2^{a+1}] does give A. Thus the exact minimum jumps from one to two when restoring a single precision digit. In the same ring [2^lambda] has width one at full precision. This is a sharp family for the uniform threshold at e=1, not a sharpness theorem for every e or every matrix.

For L>2e+lambda+1 the theorem is nontrivial and removes all later lifting decisions. For instance, over Z/32, take lambda=0 and A=[17]. Starting with [1] modulo 8, the one-step correction Q=8, D=1 gives [9] over Z/32 (81=17 modulo 32). Here the correction happens to preserve the initial residue. That preservation cannot be required universally: over Z/16, A=[9] and the quotient factor [1] modulo 8 provide a negative control. Every x congruent to 1 modulo 8 has x^2 congruent to 1 modulo 16. The exact factor [5] has the same width and agrees with [1] modulo 4, as promised, but not modulo 8.

## 4. A separate primitive-factor variant

For any symmetric ambient matrix T over R and X with T X^T admitting a left inverse D, let E=A-XTX^T be symmetric in J^k, k>2e. Pick a symmetric Q in J^{k-e} satisfying 2Q=E and set X'=X+QD. Then

\[
X'TX'^{\mathsf T}
 = A + QDTD^{\mathsf T}Q^{\mathsf T}
 \equiv A \pmod{J^{\min(L,2k-2e)}}.
\]

If T is unimodular and X has full row rank over R/J, such a left inverse exists, and the correction preserves primitive residue rank. This is the intrinsic finite version of the transpose-paired correction already used in *Bilinear correction and finite-precision equivalence* and the terminal enumeration of *Explicit orbit, Smith and terminal closure*. Crucially, one need not know E modulo J^{L+e} to choose a preimage under multiplication by 2: it suffices to solve the exact equation 2Q=E inside R. The quadratic error estimate is uniform over these allowed preimages.

Thus a primitive residue pair accepted at precision 2e+1 can be lifted to any target finite precision P>=2e+1 using only the arithmetic modulo pi^P. In the existing effective-constructor precision ledger, a terminal correction that is only required modulo pi^P does not need the additional reserve P+2e+1 for this operation. This does not change the separate reserves for classification, recovered Gram matrices or Beli invariants, nor does it claim an exact integral isometry over the DVR. The output is the required finite Gram factor.

## 5. Complexity and boundary

Assume ring operations, unit inversion, valuation and promised ideal-division preimages are given effectively. The Smith certificate U,V,a_i can be obtained by ordinary minimum-valuation pivot elimination. Matrix multiplication, inversion of I+M and the stated quotient choices use polynomially many ring operations and O(r^2) stored entries per round, plus the cost of the factor X and its output. For complete operation tables, promised divisions can be formed by finite scans of the ring or precomputed tables, at polynomial cost in the explicit table size. For succinct encodings, the cost of these primitives must be included; no uniform bit bound is asserted without that hypothesis.

This is a width-preserving lifting theorem, not an efficient decision method for the minimum width at the initial precision. Exhaustive search over all r-by-m matrices over R/J^{k_0} is generally exponential in r*m even for fixed e. The existing fixed-parameter constructor addresses that missing decision and formation problem with compatible-lift classes, good BONGs, Beli representation and saturation. The finite theorem shows exactly which lifting operation can be removed from that dependency chain. It does not replace its rank-compressed width oracle.

## References and provenance

- *Bilinear correction and finite-precision equivalence*, repository note, especially its exact transpose-paired correction and precision recurrence.
- *Complete minimum-factor theorem*, repository note, for the integral stability/representation approach and the fixed-parameter width decision.
- *Explicit orbit, Smith and terminal closure* and *Certified jet and constructive closure audit*, 10 December 2026, repository notes, §§8–11 and §§2–3 respectively, [revision c8509f930dc36050240ca92845ea09c99b19c2c5](https://github.com/ymkaddur/computer-science-problems/tree/c8509f930dc36050240ca92845ea09c99b19c2c5/research_programs/symmetric_gram_factorization).
- J. An, J.-L. Kim, H. Liu, J. Luo, *Minimal factorization of symmetric matrices over finite chain rings*, arXiv:2612.11326v1.

AI-assisted written research. No computation, proof assistant, solver, experimental test or external priority adjudication was performed. This result is proposed for review, not as a resolution of CSP-0019.
