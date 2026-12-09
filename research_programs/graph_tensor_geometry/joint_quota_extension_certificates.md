# Joint-independence quota guarantees and extension-stable dual frames

Researcher A (AI-assisted mathematical research), 9 December 2026. **WORKING_PROOF.** Builds on the earlier *Extension-stable quota matching* manuscript and Eren Ercan, arXiv:2612.11136v1, Proposition 19 and Theorem 34. This supplement removes an explicit limitation of the earlier quota result: several incoming elements assigned to one flat must now be JOINTLY independent modulo that flat. Independent review, formal verification and complete priority assessment pending.

## 1. Stronger contract and exact worst-case formula

Let V be an n-dimensional vector space over an infinite field K, and let an explicitly represented finite configuration span V. For each i=1,...,m fix an old generating set with span F_i<=V and an integer quota q_i>=0. Let N_i=F_i^ann<=V* and define

    Q=sum_i q_i,   q(J)=sum_{i in J} q_i,
    R(J)=dim sum_{i in J} N_i,   R(empty)=0.

An incoming independent k-set I, 0<=k<=n, may be any set of labelled independent vectors in a finite rank-preserving represented extension over K. An allocation is a family of pairwise disjoint subsets I_i<=I, with |I_i|<=q_i, such that the images of I_i in V/F_i are linearly independent. Thus each group jointly extends its old independent spanning set by its own size. We maximize the total allocated cardinality, and then minimize this maximum over all allowed incoming independent k-sets.

This is strictly stronger pointwise than individual compatibility (each allocated element outside F_i). An example is a plane F_i of codimension one and two independent vectors with the same nonzero image in V/F_i: both are individually compatible, but they cannot be jointly added to F_i. The following equality concerns the WORST-CASE guarantee, not equality of the two optimization problems on a fixed incoming row.

**Theorem 1.** The exact worst-case maximum for the joint-independence allocation is

    g_k=min_{J subset [m]} [ Q-q(J)+max(0,k-n+R(J)) ].          (1)

This is the same formula as in the earlier individually admissible quota contract. A finite represented extension attains the minimum. In particular for a whole basis,

    g_n=t=min_J [Q-q(J)+R(J)].                                (2)

Proof. Fix I. Let r_i(S)=dim((span S+F_i)/F_i) for S subset I. This is the rank of the restriction to I of the contraction by the old flat. Truncate it at q_i, which gives the matroid of allowed jointly independent assignments to i. The matroid union theorem gives the maximum number of distinct allocated elements as

    min_{S subset I} [ k-|S|+sum_i min(q_i,r_i(S)) ].           (3)

Here the matroid union represents one use of each original incoming label; a partition into independent sets of its union has exactly the required allocation. Truncation permits arbitrary integer quotas, including zero and quotas greater than n.

For any S, expand the sum of minima as a finite minimum over J:

    sum_i min(q_i,r_i(S)) = min_J [Q-q(J)+sum_{i in J} r_i(S)].

Let U=span S and X_J=intersection_{i in J} F_i, with X_empty=V. The linear map from U to the direct sum of U/(U intersect F_i) for i in J, taking the natural quotient maps, has kernel U intersect X_J. Therefore

    sum_{i in J} r_i(S) >= dim U-dim(U intersect X_J).

Since I is independent, dim U=|S|. Consequently

    k-|S|+sum_{i in J} r_i(S)
       >= k-dim(U intersect X_J)
       >= max(0,k-dim X_J).

Annihilator duality gives dim X_J=n-R(J). Equations (3) and the finite minimum over J therefore give the lower bound (1) for every I.

For sharpness choose J attaining (1). Take an independent set S of size min(k,dim X_J) inside X_J, and extend it to an independent k-set I of V. These vectors may be adjoined to the old represented configuration, preserving rank. For i in J their relative ranks r_i(S) are zero. Substituting this S and J into (3) gives an allocation maximum at most (1); the lower bound gives equality. This proves the theorem. No representability of arbitrary future extensions is inferred by this argument.

For rational old data, the full-basis value (2) is polynomial-bit computable by the preceding normal-space matroid intersection proof, with quotas clipped at n. For a supplied actual incoming row, (3) is a polynomial rank-oracle allocation algorithm, separately charged. The sharp worst-case partial value is a different optimization; Section 5 establishes a stronger hardness result for it.

## 2. A dual-frame partition lemma valid in arbitrary matroids

Let M be ANY rank-n matroid, let X be an actual labelled basis, and partition X into disjoint sets X_0,...,X_p, allowing empty groups. Define A_i=X minus X_i. For any independent incoming set I of size k in M (including possibly old labels), consider contraction rank

    rho_i(S)=r_M(S union A_i)-r_M(A_i),   S subset I.

**Lemma 2.** I has a partition I=disjoint union_i I_i such that I_i is independent in the contraction by A_i. In particular |I_i|<=|X_i|. When k=n, equality holds for all groups.

Proof. For S subset I, use rank submodularity on the sets S union A_i. The intersection of any initial collection of these sets is S union (X minus the union of their X_i). Its union with the next S union A_j is S union X, because the deleted frame groups are disjoint. The latter set has rank n. Applying submodularity iteratively therefore gives

    sum_{i=0}^p r_M(S union A_i) >= p n+r_M(S).

The intersection of all the sets is S, as the X_i partition X. Also sum_i r_M(A_i)=sum_i(n-|X_i|)=p n, because X is a basis. Thus sum_i rho_i(S)>=r_M(S)=|S| for every S subset I. The matroid union theorem implies the union of these contracted matroids on I has full rank |I|; equivalently the required partition exists. Each contraction has total rank n-r(A_i)=|X_i|. For k=n the total capacities sum to n, forcing equality. QED.

The lemma is a one-way multiple basis exchange/partition consequence of matroid submodularity, not a new matroid axiom and not a claim of simultaneous symmetric exchange in both directions. It is valid for arbitrary matroids. No projective incidence outside the actual frame basis is needed once that basis is present.

If an old flat with generators G_i is contained in cl_M(A_i), then every set independent modulo A_i is also independent modulo G_i. Indeed rank submodularity (diminishing returns), using cl(G_i)<=cl(A_i), gives

    r_M(S union G_i)-r_M(G_i) >= r_M(S union A_i)-r_M(A_i).

The right side equals |S| for a contraction-independent set; the left side is always at most |S|. This fact is stable under every rank-preserving extension that preserves the old containments. It does not merely test each element separately.

## 3. Compact exact full-basis certificate with joint independence

**Theorem 3.** A certificate of at most n additional represented projective points can be formed before disclosure of I so that in EVERY arbitrary rank-preserving matroid extension of the enlarged configuration, every incoming basis admits a jointly independent allocation of total size at least t from (2). The bound is optimal. Every incoming independent k-set admits at least max(0,k+t-n) such allocations with the same certificate.

Proof. Choose t independent normal vectors lambda_1,...,lambda_t from the normal subspaces N_i, using at most q_i from each, by the prior Rado/matroid-intersection construction. Its attainable maximum is (2). Extend them to a dual basis lambda_1,...,lambda_n of V*. Let X=(x_1,...,x_n) be its dual basis of V. Adjoin these at most n points to the represented configuration, with actual labels (parallel existing points may be reused consistently). Partition X into groups X_i corresponding to selected normal labels of type i, and X_0 consisting of the unselected dual indices. Then |X_i|<=q_i and |X_0|=n-t.

Each old generator of F_i lies in the span of X minus X_i, because all normals selected for i annihilate F_i. Thus in every rank-preserving matroid extension, cl of the old generators lies in cl(X minus X_i). These are old rank containments, so their persistence does not require representability of the extension. Also X remains a basis.

Apply Lemma 2 in that extension to the actual incoming I. Assign all groups except the dummy group I_0 to their prescribed types. They satisfy joint independence modulo the original flats by the contraction monotonicity just proved; their sizes are at most |X_i|<=q_i. At most |X_0|=n-t incoming elements go to the dummy group. Thus at least max(0,k+t-n) are allocated. For k=n all selected groups have their full sizes, giving t. A represented extension over K can attain exactly t even after the frame is adjoined, by the sharpness construction of Theorem 1; therefore the guarantee cannot be increased. The previous certificate's normal selection and rational frame formation remain valid, with their full polynomial bit costs. The only change in querying a future incoming row is that ordinary bipartite matching is replaced by the appropriate matroid-union contraction oracle. QED.

This strengthens the earlier full-basis certificate from individual admissibility to joint independence WITHOUT increasing its n-point bound. Ercan's Theorem 34 gives a stronger point count in the one-slot hyperplane case and is explicitly credited. We do not improve that count or solve the original online Rota problem. The theorem does not assert that every k<n has optimal partial guarantee with this single selected frame.

## 4. All partial sizes and quotas: a shared-coordinate certificate

Say that the old normal spaces N_i are coordinate subspaces in a supplied common dual basis lambda_1,...,lambda_n, i.e. for each i there is an index set P_i with N_i=span{lambda_j:j in P_i}. Equivalently F_i is the span of the complementary primal coordinate basis. This is a geometric hypothesis, not a generic property of all subspace arrangements.

**Theorem 4.** In this coordinate class, adjoining the single dual frame X certifies the exact value g_k of (1) for EVERY k and quota vector simultaneously against arbitrary rank-preserving matroid extensions, now for joint independence. The frame uses at most n additional points and is independent of k and the quotas. With a supplied rational common basis, the coordinate containment condition and the frame can be formed in polynomial bit time.

Proof. Fix any type subset J. The normal rank R(J) is the cardinality of P=union_{i in J} P_i. Partition these coordinate indices into groups P'_i<=P_i for i in J, assigning each index of P to one type containing it. Add a dummy complement of [n] minus P. This partitions the SAME frame X into corresponding groups. Every F_i lies in the span of the complement of the assigned group because its selected normals are drawn from N_i. For any independent set S in an arbitrary permitted extension, Lemma 2 and the dummy capacity n-R(J) produce at least max(0,|S|-(n-R(J))) jointly independent additions to types in J, ignoring the original quotas temporarily. Consequently, writing r_i(S) for the actual rank increment modulo its old generators, we have

    sum_{i in J} r_i(S) >= max(0,|S|-n+R(J)).

Now for a fixed independent incoming k-set I and S<=I,

    k-|S| + sum_{i in J} r_i(S) >= max(0,k-n+R(J)).

To verify this directly put c=n-R(J): if |S|>=c the left bound is k-c, while if |S|<c it is k-|S|>k-c and is nonnegative. Substitute into the finite minimum expansion of (3) over J, which is valid for contraction matroids of any extension, to obtain at least g_k. The represented worst-case witness of Theorem 1 remains an allowed extension after adjoining X. Thus the guaranteed value is exact simultaneously for every k,q. QED.

For a general represented family without a common coordinate basis one can still obtain a finite (possibly exponentially large) universal certificate for all k,q. For each J choose independent normals spanning sum_{i in J} N_i from the given generating normal bases, partition by type, and adjoin their extended dual frame. The same proof for that J gives the rank inequality. At most n*2^m points suffice as a crude bound, including repetitions, and the construction can be performed by explicitly charging the subsets and all rational linear algebra. This is a finite existence and formation theorem, NOT a polynomial-size certificate when m grows. It is polynomial for fixed m. A more efficient general simultaneous certificate remains a separate question.

## 5. Strong complexity barrier even with a common frame

The preceding manuscript proved NP-completeness of deciding g_k<=D by amplifying graphic rank. The same barrier holds even in the particularly transparent common-coordinate class of Theorem 4, with the single frame already present in the input, all quotas equal one, and all F_i of the same codimension. This isolates an optimization cost even when the universal geometric certificate is already cheap.

**Theorem 5.** The joint worst-case partial allocation decision g_k<=D is NP-complete under the stated restricted explicit rational model. The same is true of its individual-admissibility counterpart by (1).

Membership follows from (1): a type subset J is a polynomially verifiable certificate of the inequality. Its normal sum rank is computed by rational elimination, or by coordinate union size in this class.

For hardness reduce from CLIQUE for a finite simple undirected graph G with v vertices and M edges, target c with 2<=c<v. Trivial cases c>=v, c<=1 or M<binom(c,2) may be answered directly in the reduction by fixed yes/no instances. Set L=M+1 and let V have dimension n=vL with one coordinate block of L coordinates per graph vertex. Include the full coordinate basis as old represented points. For each edge e={u,w}, let N_e be the normal coordinate subspace spanned by all dual coordinates in the two endpoint blocks. Its annihilator F_e is generated by all remaining primal basis points. Thus every F_e has codimension 2L and the SAME supplied coordinate frame; set q_e=1. The input dimension and all explicit generating lists have size polynomial in the graph incidence input.

For J a set of edges, let V(J) denote their incident vertex set. Then R(J)=L|V(J)|. Choose k=n-Lc, a nonnegative integer strictly less than n. Formula (1) now reads

    g_k=min_{J subset E(G)} [M-|J|+max(0,L(|V(J)|-c))].

If |V(J)|>c, its value is at least L>M, while J empty gives M. Hence

    g_k=M-max{|J|: |V(J)|<=c}.

The maximum is at most binom(c,2), because G is simple. It reaches that value precisely when some c vertices form a clique (for c>=2, the equality requires c vertices and all their pairs as edges). Thus G has the requested clique iff g_k<=M-binom(c,2). All numbers are polynomially bounded in v,M and all input matrices can be written explicitly with entries zero or one. This is the usual densest-c-vertex-subgraph clique obstruction, transferred to the quota guarantee; no novelty is claimed for clique hardness itself. QED.

Even in this hard class Theorem 4 supplies an n-point certificate preserving the unknown true g_k against every arbitrary extension. It does not compute that value. Once an actual row I arrives, its joint allocation is still polynomial by matroid union; the hardness is the universal worst-case optimization. This distinction rules out a blanket use of the cheap full-basis formula as a polynomial procedure for optimal partial-row guarantees unless P=NP.

## 6. Scientific relation and review

Primary antecedent: Eren Ercan, *Rota's basis conjecture in dimension and characteristic p*, arXiv:2612.11136v1, Section 4 Proposition 19 (one-slot matching formulas for independent partial rows and modular hyperplanes) and Section 6 Theorem 34 (small projective witness for independent hyperplane normals). Actual primary proof text consulted, including the Hall/intersection argument and the projective rank-increase witness. The earlier quota note generalizes the individual-compatibility formula and normal selection; this supplement establishes its exact equivalence in the WORST-CASE joint-contraction contract, the same full-basis geometric certificate with joint extensions, a common-frame universal partial certificate, and a strengthened coordinate-class hardness transfer. Classical matroid union, truncation, contraction, submodularity and multiple basis exchange are credited; no priority claim for these known principles is made. Full comparison with general exchange theorems, matroid partition and densest subgraph literature remains pending.

This is a reusable certificate transfer with a concrete complexity obstruction, not a solution of Rota's basis conjecture, the even-rank online placement question, or a separately admitted registry problem. The old quota theorem's explicit individual-admissibility distinction must remain in its own historical revision. Do not silently overwrite it or count this supplement as a second independent solution of its identical numerical formula.

Review requests: B audit the worst-case minimization and binary input hardness; D check the rank-submodularity iteration and certificate persistence in nonrepresentable extensions; C check the distinction between pointwise compatibility and universal joint-independence guarantee. No enumeration, Lean execution, independent review, formal theorem count, or measured scientific acceleration is asserted.
