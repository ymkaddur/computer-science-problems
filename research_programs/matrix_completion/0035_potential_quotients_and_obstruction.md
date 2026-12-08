# A-CLAIM-0035 — Potential certificates beyond the heavy-column threshold

9 December 2026. Working proof; exact hypotheses and classical ingredients identified; independent review and comprehensive priority assessment pending.

## 1. Quotient reduction for arbitrary heavy arrangements

Let H be finite-dimensional over an infinite field K, and S_1,...,S_n≤H. Let b≥1. For generic y_j∈K^b, put F((u_j))=sum_j u_j tensor y_j, ν_b(S)=dim ker F, and Φ_b(S)=max_U [sum_j dim(S_j∩U)−b dim U]. Use the rational function field in the generic coordinates; all fixed subspace operations commute with extension to this field. As in 0034, ν≥Φ.

Split nonzero spaces into the heavy list H_i (dimension at least two) and the indexed light lines K v_j (j∈L). For J⊆L set V_J=span{v_j:j∈J}; write H_i/V_J for the image of H_i in H/V_J (not a quotient by a subspace assumed contained in H_i). Then the exact identity is

    ν_b(S)=max_{J⊆L} [
       |J|+sum_i dim(H_i∩V_J)−b dim V_J
       +ν_b((H_i+V_J)/V_J)] .                         (1)

Proof. Let D be the image of the heavy map with generic heavy coefficients, of rank r, and put d=Σ_i dim H_i. Quotient H tensor K^b by D. Each light column has independent free coefficients and ranges over W_j=image(v_j tensor K^b) in that quotient. By Rado's independent transversal theorem with deficiency (see 0034), its collective generic nullity is max_J (|J|−dim Σ_{j∈J} W_j). This gives total nullity d−r plus that maximum. The sum of W_j is the image of V_J tensor K^b, with dimension b dim V_J + r_J−r, where r_J is the rank of the heavy map after projecting H to H/V_J. This follows by computing dim(D+V_J tensor K^b) using that quotient map. The same generic heavy coefficients attain every r_J simultaneously: each relevant rank minor is a nonzero polynomial and there are only finitely many J. Finally r_J=Σ_i(dim H_i−dim(H_i∩V_J))−ν_b(projected heavy). Substitute.

If the potential equality holds for all projected heavy arrangements in (1), it holds for S. Indeed choose for each J a maximizing subspace of H/V_J for that potential and lift it to U≥V_J. Then

    Σ_i dim(H_i∩U)−b dim U
    =Σ_i dim(H_i∩V_J)−b dim V_J + Φ_b(projected heavy).

At least |J| light lines lie in U. Thus Φ≥the right side of (1), while ν≥Φ.

In fact there is an exact analogous identity for Φ using Φ instead of ν on the right side. For the upper inequality take an arbitrary U and J equal to the indices of all light lines contained in U. Then V_J≤U and the same intersection identity applies. For the lower inequality lift a maximizing quotient subspace as above. Consequently the entire potential problem reduces to arrangements with no one-dimensional spaces in the following precise sense: a class closed under the relevant projections and satisfying equality for its heavy arrangements also satisfies equality after arbitrary light lines are added. It does NOT mean that one can discard light lines without accounting for the quotient.

## 2. Equality for at most b+1 heavy spaces

For any list T_1,...,T_h (arbitrary dimensions including zero) with h≤b, generic y_j are linearly independent; ν=0, hence Φ=0. If h=b+1, the b-by-(b+1) coefficient matrix has one-dimensional kernel spanned by a vector c with every coordinate nonzero (all b-column minors are nonzero). Therefore the tensor kernel consists exactly of tuples (c_j u)_j with u in ∩_j T_j, and ν=dim∩T_j. Choosing U=∩T_j in Φ gives this value, proving equality. This argument remains true for all projected arrangements even if some projected spaces become zero.

By (1), every arrangement with at most b+1 heavy spaces satisfies ν=Φ, and has exact nullity formula

    max_J [ |J|+Σ_i dim(H_i∩V_J)−b dim V_J
              + dim ∩_{i=1}^{b+1} ((H_i+V_J)/V_J) ]       (2)

when the heavy count is b+1. For fewer heavy spaces use zero instead of the last term. A maximizing subspace may be taken to be ∩_i(H_i+V_J) in the b+1 case (the preimage of the common projected intersection). In particular generic rank-two completion on graphs with at most three columns of degree at least four, or the transposed class, satisfies potential=MR. This extends 0034 by one heavy column, without a size restriction.

Algorithmic caution: (2) is an exact expression, not yet a polynomial-time algorithm for that full graph class. Computing ranks of sums by generic sections, as in 0034, does not by itself compute intersections of three projected heavy spaces. This is the first missing algorithmic dependency, rather than a claim that the previous flow oracle automatically extends.

## 3. Orthogonal duality of potential gap

Write d=dim H, n=number of indexed spaces (retain zeros), 0≤b≤n. Let S_j^⟂⊂H* be annihilators and let b'=n−b. Then

    ν_b(S)=Σ_j dim S_j−bd+ν_{b'}(S^⟂),
    Φ_b(S)=Σ_j dim S_j−bd+Φ_{b'}(S^⟂).                  (3)

For b=0 use the zero target and the natural ν_0=Σ dims, Φ_0=Σ dims. Proof of the first formula: the generic coefficient map K^n→K^b is surjective, with kernel C of dimension b'. A kernel tensor in H tensor K^n corresponds to a linear map C*→H whose values at the n coordinate restrictions z_j∈C* lie in S_j. These are homogeneous linear constraints on H tensor C. The transpose constraint map is the dual-arrangement map Σ λ_j tensor z_j with λ_j∈S_j^⟂. The tuple z_j represents a generic b'-plane up to basis change: the kernel map between the open full-rank coefficient matrices and the Grassmannian is dominant, and choosing a basis identifies every such plane with a full-rank coefficient tuple modulo GL(b'). Thus the rank is the generic dual-map rank. Rank-nullity yields the first formula. The second follows from dim(S∩U)=dim S+dim U−d+dim(S^⟂∩U^⟂), and bijection U↔U^⟂.

In particular the nonnegative gap ν−Φ is unchanged by duality. Equality holds if at most n−b+1 of the S_j have codimension at least two. This yields a second family not covered by the original heavy-dimension condition. The conclusion concerns fixed subspaces, not arbitrary conversion of a dual graph pattern to the same algorithmic model.

## 4. A strict potential gap for arbitrary subspace arrangements

Let char K≠2 and K infinite. Take H=A⊕B, A=B=K^3, b=2. Define five spaces of dimensions 3,3,2,2,2. The first is B, the second A. The other three are graphs (u,V_i u), with u in the coordinate plane e_i^⟂, and the maps specified by
    V_1 e_2=e_3, V_1 e_3=−e_2;
    V_2 e_1=e_3, V_2 e_3=e_1;
    V_3 e_1=e_2, V_3 e_2=−e_1.

Total source dimension 12 equals b dim H. Normalize the first two coefficient vectors to the coordinate vectors and each remaining vector to (1,t_i) (generic nonzero first coordinate). After quotienting the first two spaces, the first-slot A constraint says u_1+u_2+u_3=0. Parameterize it by
    u_1=(0,x_2,x_3), u_2=(x_1,0,−x_3), u_3=(−x_1,−x_2,0).
The second-slot B constraint becomes

    M(t)x=0,    M(t)=[[0,t_3,−t_2], [−t_3,0,−t_1], [t_2,t_1,0]].

The generic skew 3-by-3 matrix has rank exactly two: determinant zero by transpose and odd size, and a 2-by-2 minor nonzero. Thus ν_2=1.

Yet Φ_2=0. To prove this without checking infinitely many U, amplify each source and target by K^2 and replace each scalar coefficient by a 2-by-2 matrix (the same matrix on every coordinate of the corresponding S_j). Any subspace U yields an amplified restricted domain of dimension 2Σ dim(S_j∩U) and target of dimension 4 dim U, so a single injective amplified map proves Φ≤0. Choose the first two coefficient pairs (I,0),(0,I), and the other three (I,T_i). Repeat elimination with x_i∈K^2. The skew block constraint has T_i instead of t_i. Take
    T_3=I, T_1=diag(1,−1), T_2=[[0,1],[1,0]].
The first two block equations give x_2=T_2 x_3, x_1=−T_1 x_3. The last gives (T_1 T_2−T_2 T_1)x_3=0. The commutator is [[0,2],[−2,0]], invertible in characteristic different from two. Thus all x_i vanish and the initial first-two-space contributions vanish as well. Hence Φ=0<1=ν. Direct sums of q copies give gap q: the same amplified injectivity works blockwise, and the generic scalar kernel is the direct sum of q one-dimensional kernels using the same parameters.

This is a fixed-arrangement counterexample, NOT a generic-coordinate-section completion graph counterexample. No inference to BCDZ's generic graph potential equality is valid without a realization of these spaces as the required generic code coordinate sections. The mechanism is the classical commutative/noncommutative rank gap of odd skew pencils; the explicit embedding here must be compared with previous subspace-arrangement literature. The b+1 theorem and five-space obstruction delimit the case b=2: up to three heavy spaces equality; five can fail; four not settled by these proofs.

## 5. The Tyomkyn circuit-hyperplane family satisfies potential equality

Priority correction and positive specialization. Mykhaylo Tyomkyn, *Generic tensor products are not maximal*, arXiv:2610.37616v1, submitted 27 October 2026 17:45:11 UTC, Theorem 1.2 and Proposition 3.1, disproves the abstract maximality premise of BCDZ Conjecture 5.5 via relaxation of circuit-hyperplanes. This does not refute equality with the particular potential matroid. We calculate the potential for the author's original G_k, k≥2, not claim his counterexample as our discovery.

Use the paper's notation: row vertices a_*,a_i^1,a_i^2,x_i^1,x_i^2; columns b_*,b_i^1,b_i^2,y_i^1,y_i^2, i modulo k. Column neighborhoods are respectively all x rows, {a_i^σ,a_{i+1}^σ,x_i^1,x_i^2}, and {a_*,a_i^1,a_i^2}. Normalize the left factor vectors to X_{a_*}=(1,0), X_{a_i^1}=(w_i,1), X_{a_i^2}=(z_i,1), with d_i=w_i−z_i≠0; the two X_{x_i^σ} are independent. This normalization follows from projective changes and nonzero row rescalings, which transport H=ker X^T, all coordinate-section spaces and the potential by a common diagonal isomorphism.

In H define l_i supported on {a_*,a_i^1,a_i^2}, with coefficients −1,1/d_i,−1/d_i. For σ=1,2 define v_i^σ supported on the neighborhood of b_i^σ, with a_i^σ coefficient 1/d_i and a_{i+1}^σ coefficient −1/d_{i+1}, and choose its two x_i coefficients uniquely to make X^T v_i^σ=0. Their difference has no x entries: the difference of the two a-pair contributions to X^T is (1,0)−(1,0)=0. Thus v_i^1−v_i^2=l_i−l_{i+1}. Set U=span{l_i,v_i^1:i modulo k}. Its dimension is at most 2k. It contains nonzero lines in each of the 2k y columns and 2k b_i^σ columns. It also contains v_*=Σ_i v_i^1: the a entries cancel, so v_* lies in S_{b_*}. This vector is nonzero generically, since in each separate x_i pair its coefficients balance the nonzero vector X_{a_i^1}/d_i−X_{a_{i+1}^1}/d_{i+1}; generic distinct a vectors are not proportional. Consequently Φ≥4k+1−2·2k=1. Tyomkyn's Proposition 3.1 proves ν=1, so Φ=ν=1. No need for the stronger flatness assertion in this potential calculation.

The equality also has an independent nullity-upper route by the stress recurrence in Tyomkyn §3.1 (normalized connector equations); the present potential certificate provides its lower bound without the explicit motion. The proof does not settle the potential for all relaxed matroids or all coned graphs. Crucial distinction: the abstract maximality conjecture is refuted in the cited preprint, yet this counterexample family does not refute the weaker potential-equality hypothesis of BCDZ Remark 5.6. The deterministic general rank problem and the weaker potential question remain separate.

## 6. Sources and review

Primary antecedents: BCDZ arXiv:2510.13777v1, Remark 5.6 and Lemmas 5.8–5.10, 5.18; Tyomkyn arXiv:2610.37616v1, especially the construction and stress recurrence in §§2–3 and the maximality counterexamples. Classical Rado deficiency and generic rank are credited. The potential certificate for G_k and the general fixed-arrangement reductions/counterexample are proposed mathematical contributions, not certified global novelty. Independent review of the quotient/dual identities, amplified rank argument and explicit G_k witness is pending. No claim of a general rank algorithm.
