# Ordered mixed-derivative readers: exact minors, correlated rank, and sparse identification

9 December 2026. **Provisional mathematical proof.** Independent review, formal verification and comprehensive priority assessment are pending. The result uses one exact translation-semigroup mechanism for three contracts: rank of heterogeneous polynomial observations, rank of correlated positive-coefficient reader kernels, and identification of a sparse nonnegative coefficient vector. No numerical experiment or determinant enumeration is needed.

## 1. Mixed translation minors

Fix N>=0. A jet reader is a pair (k,s) with integer 0<=k<=N and real s>0. It evaluates f^(k)(s)/k! on polynomials of degree at most N. Let a list of m readers satisfy

    k_1<=...<=k_m,        0<s_1<=...<=s_m.

Discard repeated identical pairs; their observations duplicate the same row. The reader matrix A has entries

    A_(i,j)=binom(j,k_i) s_i^(j-k_i) for j>=k_i,
    A_(i,j)=0 otherwise,                                  (1)

with j=0,...,N. These are linear measurements of the original coefficient vector. The order hypothesis is on BOTH coordinates; sorting merely by s is not sufficient.

**Theorem 1.** A is totally nonnegative. For any ordered subset of distinct reader rows i_1<...<i_l and column indices j_1<...<j_l, the corresponding square minor is positive if and only if

    k_(i_a)<=j_a for every a=1,...,l.                      (2)

Otherwise it is zero. This applies to every minor of the same matrix, including equal evaluation points with different derivative orders and equal derivative orders at different positive points.

**Proof.** Write P(s) for the square upper-triangular translation matrix on the full coefficient space, with entries P(s)_(k,j)=binom(j,k)s^(j-k). Taylor translation gives the exact semigroup identity P(s+t)=P(s)P(t), P(0)=I.

We use the established positivity criterion for upper Pascal minors, for example Lemma 4.2 in X. Qiao and G. Liu, *Finite Differences and Total Nonnegativity of Polynomial Translation*, arXiv:2612.11561v1, 7 December 2026. Their upper Pascal matrix is Q_(i,j)=binom(N-i,j-i) for j>=i. The identity

    Q_(i,j)=binom(N,j)/binom(N,i) * binom(j,i)

shows that P(s) at s>0 is obtained from Q by positive row and column scaling. Therefore all its minors are nonnegative, and an ordered minor on row indices K and column indices J of the same size is positive precisely when K_a<=J_a for all a. This is the established input; we do not reconstruct the Pascal path argument.

It suffices to prove the assertion for an arbitrary selected row list, since it inherits the two monotonicity conditions. Induct on the number of distinct evaluation points in that list. Let s_0 be the smallest point, and let the first g readers have point s_0. Their derivative orders are strictly increasing because identical pairs have been removed. By the semigroup law the entire row matrix is B P(s_0), where B consists of the coordinate rows e_(k_1),...,e_(k_g) followed by the remaining jet rows at shifted positive points s_i-s_0. By induction the latter block is totally nonnegative; all its entries below the largest initial derivative order are zero.

The insertion of the coordinate rows at the front preserves total nonnegativity. Indeed consider any minor of B using some of these coordinate rows. If one of their pivot columns is absent the minor is zero. If any selected column smaller than their largest pivot is not itself a selected pivot, that entire column is zero, because the later jet rows vanish there. Otherwise all selected pivot columns occupy the first positions in the ordered column list. Expansion along the initial unit rows has positive sign, leaving a nonnegative minor of the remaining block (the empty minor is one). Minors using none of the initial rows are already nonnegative. This proves that B is totally nonnegative. Cauchy–Binet proves the same for B P(s_0).

For strictness select l rows, now relabeled 1,...,l, and columns J=(j_1,...,j_l) satisfying (2). In the preceding factorization use the intermediate column list

    K=(k_1,...,k_g,j_(g+1),...,j_l).

It is strictly increasing: k_g<=j_g<j_(g+1) if the tail is nonempty. The corresponding B minor is the tail jet minor on j_(g+1),...,j_l, which is positive by induction, or the empty minor. The P(s_0) minor on K,J is positive by the Pascal criterion. Thus one term of the nonnegative Cauchy–Binet sum is positive. If a single distinct point is present this proof is just the original Pascal criterion, with no tail. Finally if k_i>j_i for some i, the last l-i+1 rows are all zero in the first i columns; no permutation can match them to the last l-i columns. The minor is zero. This proves the equivalence. End proof.

The monotone order assumption is substantive. For example the rows (1,1) and (0,2), on columns 0 and 1, give the matrix [[0,1],[1,2]] of negative determinant. The result is not unrestricted Birkhoff interpolation.

For any supplied finite subset of column indices, rank is the maximum size of a matching between the ordered reader indices k_i and column indices j satisfying k_i<=j. A maximum matching can be formed by the usual sorted greedy scan: consider columns in increasing order and match each to the smallest unmatched k not exceeding it, if one exists. Exchange the first matched reader in any maximum matching for that smallest reader and induct; a column smaller than every remaining k cannot be used. The theorem proves that the matching size is the actual rank, without forming a matrix or evaluating the shifts. Complexity is linear in the sorted lists (plus sorting and duplicate detection if needed). The same procedure tests any chosen row and column restriction. The strictness proof, rather than a generic noncancellation assumption, is what justifies this graph-only rank.

## 2. Coupled reader kernels with an exact common-support criterion

Let a_j>=0 for j=0,...,N and let S={j:a_j>0}=(sigma_1<...<sigma_R). Take two lists of distinct jet readers, each ordered in both derivative order and evaluation point, with derivative indices k_i and h_b respectively. Let A,B be their matrices from (1). Consider their coupled kernel

    G=A diag(a_j) B^t.

This is the actual joint weighted pairing of the two readers on the same polynomial coefficient coordinates, not two independent observations.

**Corollary 2.** G is totally nonnegative. A square minor of size l on ordered selected row indices I and column indices J is positive exactly when l<=R and

    max(k_(I_a), h_(J_a)) <= sigma_(R-l+a)
    for every a=1,...,l.                               (3)

Otherwise it is zero.

Proof. Cauchy–Binet expands the minor over size-l sublists T of S, with factors the two jet minors and the strictly positive product of the selected a_j. Every term is nonnegative. By Theorem 1 a term is positive precisely when its ordered exponents T_a dominate both selected derivative-index lists componentwise. The largest possible ordered list is the l largest exponents of S, and it simultaneously dominates all other size-l lists. This gives (3) and its converse. End proof.

The full rank is the largest l for which l does not exceed either reader-list length or R and the first l derivative orders in BOTH lists satisfy (3). Thus no dense paired kernel, coefficient products or determinant arithmetic need be formed merely to determine its rank or the zero pattern of any requested minor. For a common family of readers with known positive support, this information is reusable across all positive coefficient values and all positive ordered shift choices satisfying the same index contract. For fixed real readers whose values, singular gains or condition numbers are requested, those quantities are not preserved by this discrete support criterion. Repeated reader pairs give repeated rows or columns and may be removed for rank, but a minor using two copies is zero.

The source of the established Pascal-minor criterion also proves a special positive-coefficient kernel using one common derivative list and a list of evaluation points. Its Theorem 1.3 and Section 4 use a product of an upper Pascal matrix, positive diagonal matrix and generalized Vandermonde matrix. The present coupled kernel extends that specific product mechanism to two independent monotone jet schedules; with constant unit shifts on one side and zero derivative orders on the other, the original type of kernel is recovered up to the prescribed positive diagonal scalings. This is not a priority claim for the classical Cauchy–Binet formula or total positivity.

## 3. Sharp criteria for sparse nonnegative identification

Let c in R^(N+1) be a nonnegative coefficient vector with at most s positive entries, where s>=1. The observations are the exact vector A c. All n=N+1 possible coefficient positions are allowed. A has the monotone jet contract above and duplicates have been removed. Define condition C(p) for 1<=p<=n to mean

    m>=p and k_i<=i-1 for all 1<=i<=p.                    (4)

This is checked from the observation schedule alone, without polynomial evaluations.

**Theorem 3.**
(a) All nonnegative vectors with at most s nonzero coordinates are uniquely identified among that same class if and only if C(min(2s,n)) holds.

(b) Every such vector is the unique solution among ALL nonnegative coefficient vectors with the same observations if and only if C(min(2s+1,n)) holds.

In particular under (b), exact nonnegative linear feasibility, with no sparsity constraint or support enumeration, recovers the original polynomial. If a condition fails, a counterexample can be formed with polynomial bit work for rational shifts and explicitly encoded degree bounds.

**Proof of (a).** Set p=min(2s,n). If C(p) holds, every ordered set of l<=p columns has j_i>=i-1 for its i-th index. The first l reader rows have k_i<=i-1, so Theorem 1 gives a strictly positive l by l minor. A difference of two s-sparse coefficient vectors has at most p nonzero entries, and therefore cannot be a nonzero kernel vector. This proves sufficiency.

Suppose C(p) fails. The first p columns are dependent. Indeed if m<p this follows by dimension. Otherwise every p-row selection has its i-th derivative order at least k_i; an index at which (4) fails then prevents a nonzero p-minor on columns 0,...,p-1 by Theorem 1. Choose a minimal dependent sublist of these columns of size l<=p. Its rank is l-1. Choose l-1 independent rows of the restricted matrix; their projection is injective on its column span, because its rank stays l-1. Every maximal minor obtained by deleting one of the l columns is therefore nonzero and is positive by total nonnegativity. The alternating cofactor vector spans the kernel and has strictly alternating nonzero signs. For l=1 the column is zero and the single coefficient is one, with the empty minor equal to one. Its positive and negative parts are distinct nonnegative coefficient vectors with the same observations. Each part uses at most ceil(l/2)<=s coordinates. This proves necessity.

**Proof of (b).** Now set p=min(2s+1,n). If C(p) fails, the same minimal-circuit construction produces two nonnegative vectors, at least one of which has at most floor(l/2)<=s positive entries (including the zero vector if l=1). This violates the claimed uniqueness among all nonnegative vectors.

Conversely, if p=n and C(p) holds, all n columns are independent and there is nothing further to show. Otherwise p=2s+1<n. We prove that every nonzero vector v in the kernel of A has at least p sign changes, counting along its nonzero coordinates and ignoring zeros. Suppose it has t<p sign changes. Take the first t+1 reader rows R_0. As in (a), every ordered maximal minor of this submatrix is strictly positive by (4). Mark the last nonzero index b_i of each sign run except the last (there are t marks). For each column index j define

    g_j=det[A_(R_0,b_1),...,A_(R_0,b_t),A_(R_0,j)].

The marked values are zero. Elsewhere the sign is determined by the number of marked indices greater than j, because the ordered determinant is positive and moving the last column to sorted order introduces exactly that sign. Thus on the nonzero coordinates of v not marked, the signs of g agree with the successive sign runs of v up to one common sign. The last run has at least one nonzero coordinate not marked. Choose that common sign so all the nonzero products g_j v_j are positive and the others nonnegative. Then sum_j g_j v_j>0. But expansion along the last determinant column shows g is a linear combination of the selected reader rows; the kernel hypothesis forces sum_j g_j v_j=0. Contradiction. This proves the sign-change lower bound.

If c is s-sparse and c' is any nonnegative vector with A c'=A c, the difference v=c'-c has at most s negative positions. A nonzero vector with at most s negative positions has at most 2s sign changes, since each negative run can contribute at most two transitions. This contradicts the preceding lower bound. Therefore c'=c. End proof.

If s>=n, the full-column-rank condition in both statements is the correct one. If s=0 only the zero vector is in the sparse class, and (a) is trivial; statement (b) then depends on whether any nonzero nonnegative vector is in the kernel, a separate elementary check. The theorems above deliberately assume s>=1.

For rational shifts and exact rational observations, form the matrix entries using binomial coefficients and powers with their actual bit lengths, and solve rational linear feasibility A c=y, c>=0 in case (b). The unique feasible vector is rational and has polynomial bit size in the explicit matrix and observation encoding. Standard exact LP algorithms give polynomial-bit formation relative to those explicit data. A failed condition can be certified by the deficient first p columns. A minimal dependent subset can be formed by greedy independence and one fundamental dependence, followed by its alternating-cofactor relation. No enumeration of sparse supports is needed for either construction. The matrix-formation and LP costs are charged: the argument does not assert complexity polynomial in log N alone, and no numerical recovery stability follows from exact minor signs. Under only (a) rather than (b), arbitrary nonnegative feasibility need not produce a sparse solution; this gap is precisely why the extra observation is meaningful.

## 4. Source alignment and scope

The substantive recent primary source is Xiaofan Qiao and Guanwu Liu, *Finite Differences and Total Nonnegativity of Polynomial Translation*, arXiv:2612.11561v1, submitted 7 December 2026 at 17:42:41 UTC. The actual definitions (1.1)–(1.4), Theorem 1.3, and Section 4.1–4.2 including Lemma 4.2, its path argument, the positivity criterion and rank/matroid corollaries were inspected at https://arxiv.org/html/2612.11561v1. The present proof uses their stated Pascal-minor criterion and extends the reader order by exact semigroup composition. It does not claim their source solved the mixed-jet problem, nor that the extension is necessarily novel.

Classical total positivity, Birkhoff interpolation, variation diminution and the signed-kernel criteria for nonnegative sparse recovery are relevant established theory. In particular *Non-negative sparse recovery at minimal sampling rate*, doi:10.1016/j.acha.2025.101847, Theorem 7, already gives the positive real Vandermonde signed-kernel result for distinct evaluation nodes. The special case k_i=0 is thus not presented as a discovery. Complete priority comparison for the heterogeneous derivative schedule and the exact schedule criterion (4), including classical interpolation and totally nonnegative matrix results, remains pending.

The proposed reusable contribution is the exact mixed-reader minor criterion, proved without an expanded determinant or a new nonintersection argument, and its consequences for coupled-support rank and sharp sparse identification. The protected contract requires exact polynomial measurements and monotone schedules. It does not give a general information-theoretic lower bound for arbitrary sketches or finite-state machines, or a numerical guarantee for noisy data. These are three consequences of one theorem, not separate certified open-problem resolutions.
