# Extension-stable quota matching: compact exact certificates and a partial-row complexity barrier

Researcher A (AI-assisted mathematical research), 9 December 2026. **WORKING_PROOF.** Independent review and complete priority assessment pending.

This note derives a general sufficient-response theorem from the matching and projective-witness mechanism in Eren Ercan, *Rota's basis conjecture in dimension and characteristic p*, arXiv:2612.11136v1, submitted 7 December 2026 at 13:58:30 UTC, especially Proposition 19, Theorems 20 and 34. It extends the one-slot hyperplane setting to arbitrary flat dimensions and integer quotas, separates full-basis from partial-row contracts, and charges the formation of the certificate. No solution of the general Rota basis conjecture or Bollen–Draisma online matroid problem is claimed.

## 1. Protected contracts

Let V be an n-dimensional vector space over an infinite field K, and let an explicitly represented finite rank-n matroid M span V. For i=1,...,m, let F_i<=V be the span of a specified old independent set (or any specified old generating set); use the associated flat of M. Let q_i>=0 be an integer quota. An incoming independent k-set, 0<=k<=n, contains distinct labelled elements. An element can be assigned to a slot of type i iff it lies outside the closure of F_i's old generators in the current matroid. At most q_i elements may be assigned to type i, and no element may be used twice. We ask for the worst-case maximum number of matches.

This is one simultaneous compatibility assignment with fixed old flats. It does NOT ask that multiple elements assigned to one flat jointly extend it as an independent set; such a requirement would use a contraction matroid instead of this bipartite compatibility graph. This distinction is essential for interpreting quotas. Individual admissibility is the protected contract throughout.

First allow every finite representable rank-preserving extension over the same K, keeping the old representation. The incoming elements may be any independent vectors in V, labelled as needed. Later we permit arbitrary, possibly nonrepresentable, rank-preserving matroid extensions after adjoining a finite certificate to the old configuration. The certificate is formed before the incoming row is disclosed.

Put Q=sum_i q_i, N_i=F_i^ann<=V*, and for J subset [m] put R(J)=dim sum_{i in J} N_i, q(J)=sum_{i in J}q_i, with R(empty)=q(empty)=0.

## 2. Exact worst-case formula in the representable contract

**Theorem 1.** The worst-case maximum number of matches for an independent k-set is

    g_k = min_{J subset [m]} [ Q-q(J)+max(0,k-n+R(J)) ].             (1)

For k=n this becomes

    t=g_n=min_J [Q-q(J)+R(J)].                                   (2)

The infimum is a minimum, witnessed by an independent k-set in a finite rank-preserving extension over K.

Proof. Temporarily replicate each slot type into q_i identical slots; this is a mathematical proof device, not a required data representation in an algorithm. Let I be a fixed independent k-set. For selected slots whose types are J, their joint neighborhood consists of the elements of I outside every common forbidden flat intersection X_J=intersection_{i in J}F_i (outside X_J means outside at least one of the selected flats). The matching deficiency formula for arbitrary bipartite graphs gives the maximum matching cardinality as

    min_J [Q-q(J)+k-|I intersect X_J|].

Indeed any nonempty selected group of slots can be enlarged to all slots of the same type without changing its neighborhood, so taking whole types suffices. Zero-quota types do not change the minimum, by monotonicity of the neighborhood; alternatively omit them. The empty slot set is included, giving Q as one candidate. For each J the largest possible |I intersect X_J| is min(k,dim X_J), achieved by taking that many independent vectors in X_J and extending to an independent k-set in V. Such an incoming set is realizable by adjoining at most k labelled vectors to the old represented matroid; the old rank is unchanged. Minimizing over I and J commutes because the J list is finite, and the particular J attaining the minimum admits that incoming set. Since dim X_J=n-R(J) by annihilator duality, (1) follows. This proves sharpness, not just a one-sided guarantee.

The dimension n and all ranks are exact. No arbitrary nonrepresentable extension is included in this argument: the vector-space intersection can acquire additional matroid rank in such an extension if the old configuration does not retain enough geometric incidences.

## 3. Exact full-basis certificate in arbitrary matroid extensions

**Theorem 2.** A certificate of at most n additional projective points can be formed from the represented old flats and quotas such that, in EVERY rank-preserving matroid extension of the enlarged finite configuration (whether representable or not), every incoming basis admits at least t matches, where t is (2). The bound is optimal even after adjoining these points, since a representable finite extension attains t. For rational explicit representation, both t and this certificate are deterministically formable in polynomial bit time in the original representation, generating lists and binary quota encoding.

Proof of construction. Rado's independent representative theorem with deficiency applied to q_i copies of N_i gives t as the maximum number of independent linear functionals that can be chosen, using at most q_i from each N_i. For a fixed slot sublist the sum of its subspaces is the sum of its distinct types, and the minimizing deficiency subset can include all slots of every type it uses. This yields exactly (2). For computational formation, clip quotas to n: no independent family or incoming basis uses more than n elements from any type, so this preserves the optimum. Compute a rational basis of each N_i. Select a maximum independent set of basis-vector occurrences satisfying the per-type quota by ordinary matroid intersection (linear matroid and partition matroid). Restriction to these finite basis lists loses no attainable cardinality: for any independent selection of vectors in the N_i, expand each in its given basis. Multilinearity of a nonzero maximal minor guarantees a choice of one basis vector per selected occurrence with nonzero minor. These choices must be distinct as independent labelled occurrences, including within a type. Conversely the selected basis vectors are allowed vectors. This proves the equivalence and charges the formation without a number of slots exponential in the binary quota sizes.

Let lambda_1,...,lambda_t be the independent selected functionals, and record the type i(j) for each. Extend them to a basis lambda_1,...,lambda_n of V*. Let x_1,...,x_n be the dual basis of V, so lambda_j(x_l)=delta_jl. Adjoin these n projective points to the old representation, omitting any already present (and treating labels consistently). This is a finite rank-preserving represented enlargement, not a claim that arbitrary new points may be inserted into an already chosen nonrepresentable extension. If t=0 no certificate is needed.

For each selected slot j<=t, let H_j be the hyperplane spanned by the n-1 dual points with indices other than j. The old flat F_{i(j)} is contained in H_j, since lambda_j vanishes on it. In any rank-preserving matroid extension of the enlarged configuration, let the same symbol H_j denote the closure of those n-1 certificate points. The rank and all old containments persist: H_j has rank n-1, x_j is outside it, x_l lies in it for l!=j, and the closure of the original generators of F_{i(j)} lies in H_j. These are assertions only about old incidences, hence remain true in an arbitrary extension.

For J a subset of the t selected slots, let X=intersection_{j in J}H_j (for J empty take the whole ground set). Add the distinct points x_j for j in J, in any order, to X. At the step adding x_j, the previously added points and X all lie in H_j, but x_j does not; the rank therefore increases by exactly one. Since the total rank is n, r(X)+|J|<=n. An incoming basis has at most r(X) elements in X, so at least |J| elements outside X. Hall's theorem matches each selected slot to a distinct incoming element outside its H_j. Those elements are also outside the corresponding old-flat closure, so the matching respects every original quota and compatibility condition. It yields t matches in every extension.

Sharpness. The enlarged configuration is still represented over K in V. The incoming basis attaining (2) in Theorem 1 can be adjoined to this enlarged configuration as a finite represented extension. The original flats still have their original vector spans. Thus no certificate that permits this represented enlargement contract can promise more than t. The positive certificate consists of independent normals, their type assignments, the common dual frame and the old span containments; its verification is rational linear algebra. An optimality witness consists of J attaining (2), its sum rank, and the matching rank t. It can be formed by exact integer submodular minimization of R(J)-q(J), or by the equivalent matroid intersection certificate. All original data are explicit and their reading cost is charged. The frame uses at most n vector records of n coordinates; this is a linear number of points, not a linear number of bits. Rational Gaussian elimination, exact minor bounds and standard polynomial-time matroid intersection give polynomial bit complexity. Actual incoming assignments require their compatibility/rank queries and a finite matching computation, separately charged. QED.

In particular, when the q_i are large numerical capacities, the certificate does not replicate them. At most n independent normal directions and a single frame suffice. For the one-slot hyperplane case the stronger n-2 projective-point bound in Ercan's Theorem 34 may apply because the hyperplanes already exist in the original configuration; this note does not improve that count. Its extension is to arbitrary dimensions and quotas, without a common independent-normal hypothesis on the ORIGINAL flats.

For an independent k-set instead of a whole basis, the same certificate guarantees at least max(0,k+t-n) matches: extend it to a basis in the current rank-n matroid, apply Hall to that basis, and discard the at most n-k matches using added elements. This bound need not be the exact optimum g_k in (1). For example take n=5, k=2, two quota-one types, F_1=V and F_2=0. Only type 2 can accept a nonloop, so g_k=t=1 whereas max(0,k+t-n)=0. No claim of optimal partial-row certification is made by this extension argument.

## 4. Complexity barrier for the exact partial-row guarantee

**Theorem 3.** In the representable contract of Theorem 1, the decision problem “g_k<=D”, with explicit rational generating lists, k and D supplied, is NP-complete. This holds even with every quota equal to one, and all forbidden subspaces of the same codimension. Hence polynomial formation of the exact full-basis guarantee does not give polynomial formation of the exact partial-row guarantee unless P=NP.

Proof of membership. By (1), a subset J is a certificate that the value is at most D. Compute the rational sum rank R(J) and the displayed expression. All input lengths and matrix dimensions are charged. This certificate avoids constructing the incoming extension or enumerating all possible rows.

Proof of hardness. Reduce from the ordinary undirected simple-graph CLIQUE decision problem. Let G have v vertices and M edges, and let the requested clique size be c, with 2<=c<=v. Trivial oversized targets and M<binom(c,2) may be answered directly before forming the reduction. Set L=M+1 and let the ambient rational vector space have dimension n=vL, decomposed into v coordinate blocks of length L. For every edge e={u,w} define its normal subspace

    N_e = { (e_u-e_w) tensor x : x in Q^L } <= (Q^v tensor Q^L)*,

using standard coordinates to identify the dual. Put F_e=N_e^ann, of codimension L, and q_e=1. These flat generators can be explicitly formed using only rational linear algebra (indeed they are the vectors with equal u and w coordinate blocks). Include a spanning coordinate basis in the represented old matroid and a basis for every F_e; hence each flat has the required actual old generators and the total matroid rank is n. The explicit input is polynomial in the graph size, even though its dimension grows with L.

For any edge subset J, the vectors e_u-e_w span a space of dimension r_G(J)=v-components([v],J), counting isolated vertices; this follows by choosing a spanning forest and summing edge differences along paths. Tensoring that space with Q^L multiplies dimension by L. Therefore R(J)=L r_G(J). Choose incoming independent-set size k=n-L(c-1). It is between one and n. Formula (1) becomes

    g_k = min_J [ M-|J|+max(0,L(r_G(J)-(c-1))) ].

When r_G(J)>c-1 the second term is at least L>M, so no such J minimizes: the empty J has cost M. Consequently

    g_k = M - max{|J| : r_G(J)<=c-1}.                             (3)

For any J with this rank bound, let its nontrivial connected components have vertex counts v_l>=2. Then sum_l(v_l-1)<=c-1 and

    |J| <= sum_l binom(v_l,2) <= binom(c,2).

For the last inequality write d_l=v_l-1; the function d(d+1)/2 is strictly superadditive on positive integers, so equality requires exactly one nontrivial component with d=c-1. Equality also requires every possible edge in that component, i.e. a c-clique of G. Conversely any c-clique supplies an edge set with rank c-1 and binom(c,2) edges. Thus G has a c-clique iff g_k<=M-binom(c,2). The reduction uses polynomial explicit dimension and bit length and no implicit exponential capacities. QED.

This is hardness for computing the minimum matching guarantee across all incoming independent partial rows in the stipulated representation model. It does not show that matching an actually supplied partial row is hard (ordinary bipartite matching remains polynomial), or that the original online Rota problem is NP-complete. It is an obstruction to treating every partial-row universal guarantee as the full-basis rank function. For rank-one normals, the rank gain of a new type is at most one; the objective in (1) is then nonincreasing under adding any positive-quota type, so the full type set is a minimizer. The hardness uses higher-dimensional forbidden-normal spaces, and does not apply to the hyperplane-only theorem of the source.

## 5. Scientific transfer and provenance

Theorem 2 is a finite certificate for a future-extension contract stronger than a pointwise represented matching test. The dual basis encodes exactly the normal rank needed for a whole-basis allocation; arbitrary unseen matroid elements cannot invalidate those old incidence witnesses. It complements the earlier mathematical distinction between a generic common extension over an infinite field and a certificate that also survives nonrepresentable extensions. Theorem 3 shows why this efficient representation cannot automatically be transferred to the optimal partial-row contract. One source theorem, extended through a precise rank mechanism, produces both a constructive result and a boundary to its use.

Ercan's Proposition 19 and Theorem 34 establish the one-slot matching/intersection and independent-normal witness arguments; his Theorem 20 handles a uniform old restriction in the online model. We explicitly reuse Hall's theorem, Rado's theorem with deficiency, Edmonds' matroid intersection, annihilator duality and the standard NP-completeness of CLIQUE. The historic *CapacitatedHall.lean* formal source proves capacitated Hall via slot replication, which is valid as a mathematical device; the new certificate's formation clips capacities and selects normal directions without large replication. No old checker was recompiled or executed. Full priority comparison with capacitated transversal matroids, projective completion of matroid flats, and densest low-rank subgraphs remains pending. In particular Ercan's Bollen–Draisma even-rank online question (Problem 5.1; recent Theorem D gives upper/lower values differing by one beyond even rank twelve in the paper's stated result) is not answered by these static one-row contracts. It is a distinct source-defined candidate for investigation, not a newly admitted portfolio ID.

Related complexity antecedent: M. Kundu, A. Rai, Sahiba and S. Saurabh, *The Parameterized Complexity of Maximum Span on Natural Matroid Classes*, MFCS 2026, 95:1–95:17, doi:10.4230/LIPIcs.MFCS.2026.95, Section 4.1, Theorem 5 and Claim 6. Their Maximum Span formulation and graphic-matroid clique obstruction precede the present note. The proposed contribution here is the transfer by normal-space amplification to the exact partial-row quota guarantee, together with the contrast between that optimization and the full-basis extension certificate.

Review requests: test the exact meaning of individual slot admissibility, the quota version of Hall deficiency, the old-incidence persistence under arbitrary rank-preserving extensions, the distinction between certificate formation and subsequent query, and the CLIQUE threshold with polynomial explicit dimensions. Compare the source's stronger hyperplane-specific point bound before any novelty claim. No independent review, formal verification, experiments or measured acceleration are claimed.
