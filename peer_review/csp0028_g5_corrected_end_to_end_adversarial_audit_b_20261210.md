# Adversarial audit of the corrected CSP-0028 end-to-end theorem

Reviewer/author identity: `QLA_CS_LAB_5_B_20261210`.

Date: 10 December 2026.

Review type: **AUTHOR ADVERSARIAL AUDIT, NOT INDEPENDENT REVIEW**.

## Exact target

Source:

`research_programs/constructive_resource_elimination/csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md`

Commit:

`e5b510b5c81a54a4a7652828d7edc840e6e11c49`

Source SHA-256:

`d19a649f76d643a744fa6ce247a8a052847aa141feb047897e2416c9ceb0fb16`

Git blob:

`73ccffeec8fed738df8ee47a75980062c038e312`

## Disposition

**Favorable as a corrected written theorem under the displayed hypotheses,
subject to independent review and the formal obligations listed below.**

The audit found two defects in the PR #29 source and verified their repair:

1. global Poisson nonuniqueness is the full harmonic space when there are
   several terminal classes, rather than only global constants; and
2. the upper-bound constants displayed in the synthesis came from the older
   20261209 inventory rather than the exact C5 allocation.

Neither defect changes the lower theorem or the fixed-parameter order. The
first required a mathematical correction to the certificate interface; the
second required a provenance correction to the quantitative upper statement.

This document is not independent because the reviewer authored the canonical
synthesis and the harmonic--Poisson component. It cannot close the independent
review gate.

## 1. Quantifiers and BOS semantics

The theorem quantifies over

\[
n\ge2,
\quad 0<\alpha<1,
\quad \varepsilon>0,
\quad 0<\delta<1/2.
\]

The machine data are a finite allocated state carrier, one predetermined
initial state, one row-stochastic symbol-conditioned transition matrix per
input letter, and a binary reader fixed on the states. Fresh private randomness
is represented inside the stochastic rows. The mixed kernel

\[
P(p)=\sum_ap_aK_a
\]

therefore consumes exactly one iid symbol per ordinary update.

The risk assumptions are pointwise limsups followed by a supremum over each
promise class. The proof does not extract a uniform finite cutoff. It first
constructs the two fixed laws and then obtains one cutoff for each law. This is
the correct logical use of the BOS contract.

No stopping-time decoder is substituted for the state at deterministic time.
The upper construction eventually absorbs, but its deterministic-time risk is
proved by the event inclusion `terminal failure or unfinished computation`.

## 2. Reference root and degenerate cases

For \(N=n-1\),

\[
f_N(w)=h_2(w)+w\log_2N
\]

is continuous on \([0,N/(N+1)]\), with endpoint values zero and
\(\log_2(N+1)\). Its derivative is

\[
\log_2\frac{N(1-w)}w>0
\]

in the open interval. Thus the reference root exists uniquely.

For \(n=2\), the claimed right side is \(2^{-\varepsilon/w}<1\), so one state
suffices to discharge the numerical inequality. If
\(\varepsilon>\alpha\log_2n\), the lower promise is empty. If equality holds,
the lower promise is precisely the set of point masses. Since
\(w\log_2N\le\alpha\log_2n\), both branches give a numerical lower bound at
most one. The corrected wording distinguishes these cases exactly.

For fixed \(\alpha\), division of the root equation by \(\log_2n\) shows
\(w_n\to\alpha\), because \(0\le h_2(w_n)\le1\) and
\(\log_2(n-1)/\log_2n\to1\).

## 3. Common graph and reachable restriction

For positive inputs, a mixed transition entry is positive exactly when at
least one corresponding symbol-conditioned entry is positive. There is no
cancellation because all terms are nonnegative. The graph is therefore common
to the entire positive simplex.

The states reachable from the prescribed initial state form a set closed under
every positive symbol edge and hence under every symbol-conditioned row.
Restricting to this set preserves all actual state laws and yields
\(s\le S\).

Terminal communicating classes are closed and internally irreducible. Every
other state reaches a terminal class. The block form permits an empty transient
set, singleton terminal classes, and periodic terminal blocks.

## 4. Directed-tree packet

In each terminal class, the directed tree weights toward a root satisfy the
Markov chain tree identity. Strong connectivity supplies a positive tree to
every root, so normalization gives a strictly positive stationary row. The
empty tree handles a singleton class.

For the transient block, every state reaches a positive leak. After adjoining
the cemetery state, selecting a positive edge that decreases cemetery distance
at every transient vertex produces a positive cemetery-rooted tree. The
principal cofactor is therefore positive, so \(I-Q\) is invertible.

The unique signed occupation solution exists by invertibility. Applying the
positive-leak subinvariance obstruction to its negative part proves
nonnegativity. Applying the same obstruction to the positive and negative
parts of a homogeneous solution proves uniqueness.

Multiplying the occupation equation by the all-ones column proves that the
class masses are nonnegative and sum to one. No infinite limiting law is used
to form the packet.

## 5. Affine packet chart

The transient target features preserve every coordinate of
\(x=\xi_T+xQ(p)\). The first \(c-1\) class-flux features preserve those fluxes;
the last follows from total transient conservation. The nonrepresentative
stationary-coordinate features preserve all but one coordinate of each
\(\sigma_jM_j(p)=\sigma_j\); stochastic row sums recover the omitted
coordinate.

The count

\[
|T|+(c-1)+\sum_j(|C_j|-1)=s-1
\]

is correct in the empty-transient, one-class, and singleton-class cases. At
each positive chart point the support graph is unchanged, so the positive-leak
and irreducibility hypotheses needed to identify the preserved rows remain
valid.

## 6. Actual rank and sparse support

On the fixed-atom slice, subtracting the first atom and dividing by \(w>0\)
produces an ordinary family of tail feature columns. If its affine hull has
dimension \(r\), the uniform barycenter has a representation using at most
\(r+1\) columns. The support-decreasing proof uses a nonzero affine dependence,
normalization to obtain both signs, and the first coefficient that reaches
zero. Old zero coordinates remain zero.

Therefore

\[
m\le r+1\le s\le S.
\]

No assumption that the displayed \(s-1\) rows are independent is introduced.

## 7. Real entropy gap

The fixed-atom entropy identity is exact:

\[
H(1-w,w\rho)=h_2(w)+wH(\rho).
\]

Introducing the mixture selector gives

\[
H(\rho_\lambda)
\le h_2(\lambda)+(1-\lambda)H(\rho_*)+
\lambda\log_2N.
\]

This is the correct direction because forgetting the selector cannot increase
information. The convention \(0\log0=0\) covers boundary coordinates.

Support entropy gives \(H(\rho_*)\le\log_2m\). Under

\[
r+1<N2^{-\varepsilon/w},
\]

the number \(L=\log_2(N/(r+1))\) exceeds \(\varepsilon/w\). For
\(\lambda=2^{-k}\),

\[
h_2(\lambda)\le(k+2)2^{-k}.
\]

Exponential decay supplies a finite \(k\) making the entropy deficit strictly
larger than \(\varepsilon\). The resulting alternative is strictly positive
and lies in the same affine chart. The sparse endpoint is never used as an
input to the state evolution.

## 8. Harmonic packet

On each terminal class, the harmonic value is the stationary reader mean
\(a_j=\sigma_jg_j\). The transient equation

\[
(I-Q)a_T=\sum_jR_j(a_j\mathbf1)
\]

has a unique solution. Block multiplication gives \(Pa=a\).

Using \(x(I-Q)=\xi_T\), the initial harmonic expectation is

\[
\xi a=\sum_j\beta_ja_j.
\]

The occupation row, class masses, stationary rows, and reader are common on
the chart, so this scalar packet is common even though the transient harmonic
column can vary with the candidate kernel.

## 9. Correct Poisson gauge

On each terminal class, the Poisson right side has zero stationary mean. The
column equation is solvable and its solutions differ by a class constant.
Grounding one chosen representative coordinate to zero gives a unique class
solution. The transient equation then gives a unique global column for that
grounding.

For a chain with \(c\) terminal classes, the full harmonic kernel has dimension
\(c\). Its elements are obtained by selecting one constant on each terminal
class and extending those constants through \(I-Q\). Therefore the complete
Poisson solution set is a translate of \(\ker(I-P)\), not merely a translate of
the global constants.

The old source and old self-audit were false on this point. The counterexample
\(P=I_2\), \(g=a\), makes every two-coordinate column a solution.

The corrected proof fixes representatives and defines the finite span of that
grounded column. If \(q\) is any harmonic column, then

\[
(\xi-\mu_H)q=\xi q-\xi P^Hq=0.
\]

Thus the exact endpoint identity is gauge invariant, while its displayed span
constant belongs to the explicit gauge. This is sufficient for the two fixed
laws.

## 10. Finite boundary and limsup contradiction

The finite telescoping sign is

\[
b_HP-b_H=(\mu_H-\xi)/H.
\]

Therefore

\[
b_Hg-\Pi_g
=b_H(I-P)h
=(\xi-\mu_H)h/H.
\]

The endpoint expectations are both convex combinations of the coordinates of
the grounded column, so their difference is at most its oscillation. Applying
this to the two laws gives an upper gap of order \(1/H\).

The two limsup hypotheses supply separate eventual pointwise bounds. The early
null terms can reduce the null average by at most \(T_0/H\), and the early
alternative terms can increase the alternative average by at most
\(T_1/H\). With \(\zeta=(1-2\delta)/4\), the asymptotic lower gap is
\((1-2\delta)/2\). The displayed large-horizon inequality makes the two bounds
strictly incompatible.

This proves

\[
r+1\ge(n-1)2^{-\varepsilon/w}
\]

and hence the state lower bound.

## 11. Doeblin relation

The minimal lower theorem needs only one finite grounded Poisson solution at
each of the two fixed positive laws. It does not logically require a uniform
Doeblin constant.

The D5 protected-segment construction is a stronger quantitative route. It
lazifies each recurrent class, obtains a uniform minorization along the chosen
positive segment, constructs class Poisson columns with a common span bound,
and controls the transient resolvent by uniform escape. This produces one
explicit \(\Omega_*\) valid throughout that segment. The rational pairing and
supplied-Doeblin algebra have an exact successful kernel receipt. The real path
minorization and analytic series remain written mathematics.

No result is weakened by retaining both routes. The tree route provides finite
algebraic existence; the lazy route provides uniform quantitative gauges.

## 12. Affine-feature sharpness

The hub--leaf witness is a legal homogeneous one-sample machine with the hub as
the predetermined initial state. Every positive active symbol returns its leaf
to the hub; the fixed hub randomization reaches every leaf; the hub self-loop
makes the chain aperiodic.

Stationarity gives

\[
\pi_ip_i=\pi_0c_i,
\qquad
\pi_0=\left(1+\sum_i c_i/p_i\right)^{-1}.
\]

The exact reciprocal midpoint identity has a strictly positive right side for
unequal positive arguments. Hence \(\sum_i c_i/p_i\) is strictly midpoint
convex. A fibre defined by fewer than \(d=s-1\) affine equations on the
\(d\)-dimensional open slice has a nonzero kernel direction and contains a
short symmetric segment. Constancy of the packet on that segment would imply
constancy of the reciprocal potential, contradicting strict midpoint
convexity.

The conclusion is limited correctly to exact affine fibres. It does not rule
out nonlinear level sets, local tangent constraints, or a smaller actual rank
for a particular machine.

## 13. Matching C5 upper construction

The corrected synthesis now quotes the exact C5 allocation. With estimation
accuracy \(\varepsilon/3\),

\[
d_0=2^{\lceil\log_2(128/\min(1,\varepsilon/3))\rceil},
\]

the C5 source proves

\[
S_{\rm up}
\le88\cdot16384\,n d_0^6(\ell+3)^2+Rd_0+1
\]

and

\[
T_*\le640\,n d_0^3(\ell+3).
\]

The prior synthesis had copied the different constants of the 20261209
inventory while calling the machine C5. This did not affect \(O(n)\), but the
quantitative attribution was imprecise and is now repaired.

The threshold \(\alpha\log_2n-\varepsilon/2\) lies strictly between the null
and alternative successful-estimation ranges. No state or transition is added
by thresholding.

## 14. Formal evidence boundary

Exact receipts verify only the scopes they state:

* finite support paths, terminal enumeration, finite packet boundaries, and
  rational positive-leak algebra;
* rational Poisson pairing, scaled harmonic boundary, nonexpansiveness, and a
  supplied Doeblin split; and
* finite complete-trial traces, ranked concatenation, literal state coding,
  scaled ordinary-time risk, and the BOS-shaped compiler.

The complete real chart, rank-refined Carathéodory theorem, entropy gap,
harmonic gauge theorem, real Poisson existence, limsup composition, and affine
sharpness result are written mathematics. The structured formal specification
lists the exact declarations and missing adapters. The existence of a Lean
source without a successful receipt is not counted as kernel verification.

## 15. Priority and review boundary

The rerun targeted search did not identify a later primary theorem stating the
same intermediate entropy result or affine sharpness theorem. A 2026
adversarial finite-state hypothesis-testing paper uses a different adaptive
adversarial sample model. The absence of a match in the searched channels does
not establish exhaustive novelty.

Exhaustive priority cannot be closed locally because complete citation-index,
unpublished, multilingual, thesis, contemporaneous-manuscript, and human
contribution-disclosure coverage is unavailable. The exact limitations are
recorded in the source dossier.

No truly independent review of the corrected exact source was found in the
repository refs or PR history. The review packet is updated to this target. A
separate human review request is required and must include a conflict and
independence declaration.

## Conclusion

The corrected source supports, at written-proof level:

1. the end-to-end lower bound
   \(S\ge(n-1)2^{-\varepsilon/w}\);
2. the effective affine-rank refinement;
3. the original ordinary-time BOS contradiction;
4. the relationship between the finite-tree and Doeblin routes;
5. the exact C5 matching upper order; and
6. worst-case sharpness of the universal \(s-1\) affine-feature budget.

The audit itself does not close independent review, end-to-end kernel
verification, exhaustive priority, authorship, acceptance, or resolution. No
Lean command, model invocation, numerical simulation, package operation,
system-configuration change, or resource-limit change was performed.
