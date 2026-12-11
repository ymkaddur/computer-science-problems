# Ordered determinant growth with prefix-rank feedback

11 December 2026. Working written proof; independent review and comprehensive priority assessment pending.

## 1. The second-order theorem

Let x_1,...,x_N be positive reals satisfying x_k/x_(k-1)>=k^alpha for k>=2, with fixed alpha>0. Define the real subset-sum rank as the least cardinality of a finite set of real representing numbers (signed numbers allowed) whose subset sums contain all x_k. Put

    c = 2 alpha/(2 alpha+1),   beta=1-c,
    K_alpha = c/(2 alpha+1) * (ln(4/c)-1).

Then, uniformly over these sequences,

    rk_R({x_1,...,x_N}) >= c N + (K_alpha-o(1)) N/ln N.       (1)

Here K_alpha>0; it is a lower-bound coefficient, not a claimed sharp asymptotic. In particular

    rk_R({1!,...,N!})
      >= 2N/3 + [(2/9)(ln 6-1)-o(1)] N/ln N.                 (2)

The same lower bound applies to integer representations. More generally (1) applies to factorial powers (k!)^alpha, and to k^k and primorials with alpha=1.

Antecedent: D. Grozev, [Ordered Linear Dependence and Subset-Sum Rank](https://arxiv.org/html/2612.10695v1), submitted 7 December 2026, Theorems 1--2, Lemma 6, Corollaries 3 and 5. Its determinant-increasing exchanges give the leading coefficient c in these examples. Corollary 5 includes a positive second-order term for the DIFFERENT family {N,N^2,...,N^N}; the new refinement here concerns the prefix-dependent growth hypothesis of Corollary 3. The exchange mechanism and classical binary determinant bound retain their source attribution. The additional mechanism is to retain every individual exchange threshold and feed back the prefix-rank lower bounds to constrain the omitted-index positions. No matrix determinant was evaluated.

## 2. Ordered product certificate

Take any binary incidence vectors v_1,...,v_N in {0,1}^D and a real functional phi with phi(v_k)=x_k. Every subset-sum representation supplies such vectors, with D its cardinality. Write rho_k for their prefix rank and rho=rho_N. Choose rho coordinate rows on which projection of their full span is injective, so we may regard the projected vectors as binary vectors in R^rho and transport phi to their span. Independence, dependencies and target values are unchanged. This coordinate projection is an existence step in the proof, not symbolic formation in an algorithm.

The ordered greedy basis retains an index iff it increases prefix rank. Write k_1<...<k_l for its omissions, with l=N-rho and k_1>=2. Define S_(k-1)=sum_{i<k}x_i and g_k=x_k/S_(k-1). Let D_r be the maximum absolute determinant of an r-by-r binary matrix.

**Lemma.** For l>0,

    product_{j=1}^l g_(k_j) <= D_rho.                       (3)

Proof. The initial greedy basis has a nonzero integer determinant of absolute value delta>=1. Process the ORIGINAL omitted indices in order. Each current omitted vector v_k is a combination of earlier current basis vectors: initially this follows from greediness, and the exchange below preserves it for all unprocessed omitted vectors. Write v_k=sum a_i v_i using such earlier basis vectors. Applying phi and the triangle inequality gives max |a_i|>=x_k/S_(k-1)=g_k. Replace a basis vector attaining this nonzero maximum by v_k. The absolute determinant is multiplied by |a_i|. In expressing the removed vector using its replacement and the other nonzero terms, all indices are <=k; substitution into any later unprocessed vector's representation therefore still uses earlier indices. This preserves the invariant. After all l exchanges the determinant is at least delta times the product in (3) and is at most D_rho. QED.

The bound retains the original greedy omitted-index list while changing the basis, rather than assuming any order for a maximum-volume basis. Replacing all g_k by a common lower bound gives the determinant budget behind the cited Lemma 6; that loses the location information used below.

## 3. Uniform growth and prefix ranks

Put B_k=S_k/x_k. The recurrence B_1=1, B_k=1+B_(k-1)/(x_k/x_(k-1)) gives B_k<=C_alpha=1/(1-2^(-alpha)). For k>=3 also B_(k-1)<=1+C_alpha/(k-1)^alpha. Thus, enlarging the constant to include k=2,

    ln g_k >= alpha ln k-O_alpha(k^(-alpha)),

uniformly over the input sequences. The total error on any subset of indices at most N is o(N). This holds for finite sequences chosen anew for each N.

Apply (3) to every prefix of length m, projecting to its own rank rho_m. Its greedy omissions are exactly the original omissions up to m. If L=m-rho_m, their j-th index is at least j+1. Hence

    alpha ln(L!)-o(m)<=ln D_(rho_m).

The classical binary determinant bound is

    D_r <= (r+1)^((r+1)/2)/2^r.                             (4)

Indeed the sign matrix obtained by adjoining a row and column of ones to 1-2B has determinant of absolute value 2^r |det B| and all r+1 row norms sqrt(r+1); apply Hadamard. In particular ln D_(rho_m)<=(rho_m/2)ln m+O(m). Using ln(L!)>=L ln L-L and L ln L>=L ln m-O(m) gives

    alpha (m-rho_m) ln m <= (rho_m/2)ln m+O_alpha(m),

with the full-rank case automatic. Thus uniformly

    rho_m>=c m-O_alpha(m/ln m).                            (5)

This applies to the actual incidence rank of every prefix, not merely its minimum subset-sum representation cardinality. It does not need the projected representing coefficients to be distinct.

## 4. Prefix feedback yields the correction

At the j-th omission, j=k_j-rho_(k_j). Equation (5) implies

    j<=beta k_j+O_alpha(k_j/ln k_j).

As k_j>=j+1, it follows that k_j>=beta^(-1)j(1-o(1)), with a uniform error as j grows. Taking logarithms and summing gives

    sum_j ln k_j >= l ln(1/beta)+ln(l!)-o(N).               (6)

For precision, for j>=2 the logarithmic loss is O_alpha(1/ln(j+1)); its total over at most N indices is o(N), and the finitely many initial terms cost only O_alpha(1).

Combining the product certificate, the cumulative-sum bound, (6), and (4),

    alpha[l ln(l/beta)-l]-o(N)
        <= (rho/2)ln rho-rho ln 2+O(ln N).                 (7)

If rho is much larger than cN on the N/ln N scale, (1) already holds. Otherwise, along any subsequence that could violate (1), (5) and the putative violation imply

    rho=cN+z_N N/ln N,   z_N bounded,
    l=beta N-z_N N/ln N.

Substitute these expressions in (7). The left side is alpha l ln N-alpha beta N+o(N), since l/(beta N)=1+O(1/ln N). The right side is (rho/2)ln N+(c/2)N ln c-cN ln 2+o(N). The leading N ln N terms cancel because alpha beta=c/2. The remaining terms require

    -(alpha+1/2) z_N-alpha beta-(c/2)ln c+c ln 2<=o(1).

Consequently z_N>=c/(2 alpha+1)(ln(4/c)-1)-o(1). No subsequence can violate the claimed lower coefficient by a fixed positive epsilon. This proves (1) for the actual incidence rank rho and a fortiori for every representing cardinality D. For alpha=1 it gives (2). All expansions are justified on a bounded-z_N subsequence, so no assumption of a sharp second-order expansion is used.

The positive term comes from the prefix profile, not a better maximum determinant inequality. Simply using k_j>=j in (3) loses (2/9)ln 3 from the factorial coefficient. The bound is uniform for the individual growth hypothesis; we do not claim it for arbitrary averaged-ratio assumptions.

## 5. Falsification and scope

It is false that binary incidence alone makes every basis unimodular: the three rows (1,1,0),(1,0,1),(0,1,1) have determinant -2. An arbitrary binary matroid rank table cannot substitute for determinant magnitude. Equally, a model placing all omissions in the earliest possible positions violates (5). These are the two distinct information requirements: the determinant budget and the actual prefix-rank constraints.

The conservation of an exchange budget across a rank profile is a mathematical link with the E6/E7 relation-carrier and quotient decompositions; it is not a reduction between the subset-sum rank and generic completion rank. No claim follows for general PIT or P versus NP. No matching upper construction or exact leading coefficient is proved. The {N^k} second-order result of Grozev is not claimed to be improved here.

## 6. Reopened factorial-rank intake

Mills, [Some observations on subset sum representations](https://math.colgate.edu/~integers/g25/g25.pdf), Integers 6 (2006), A25, Definition 1.4 and Problem 4.1 (printed page 7, visually inspected), explicitly asks for limiting rank of given increasing positive integer sequences, or the behavior when the limit fails to exist; the preceding discussion singles out factorials and the earlier Develin bound. Grozev's current real-representation theorem strengthens the same factorial lower bound. A targeted subsequent-status search did not identify the exact limiting-rank solution; it is not exhaustive.

**READY_FOR_B (previous H06-04, now supported as a precise research question):** for P_N={1!,...,N!}, determine existence and value of lim rk_R(P_N)/N, or describe the two limiting values if it fails to exist. Retain the classical integer-representation version rk_Z(P_N) as a related scope within the same programme, not an extra admission. The rationalization identity rk_R(P_N)=min_{q positive integer}rk_Z(qP_N) proved in the earlier codegree/Sidon intake does not imply equality at q=1. The original Develin article's abstract and bibliographic record were retrieved; complete primary-body access remains a separate debt. The stronger lower bound (2) is a working result for review, not an open-problem count.

The proof and limiting calculations are written derivations; no mathematical script, model, solver, compiler, experiment or formal verifier was executed. Independent review and comprehensive priority assessment remain pending.
