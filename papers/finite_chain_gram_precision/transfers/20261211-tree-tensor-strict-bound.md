# Strict pointwise Frobenius approximation for general tree tensor networks

11 December 2026 — A7, written proof candidate, independent review and priority audit pending. Transfer from the exact-cut/rank reasoning of the finite Gram and valuation-profile programme to real tensor approximation. This is a separate real-arithmetic result, not a transfer of local-ring classification or an assertion of model compression performance.

## 1. Antecedents and corrected target

Amsel et al., *Linear Systems and Eigenvalue Problems: Open Questions from a Simons Workshop*, arXiv:2602.05394v3 (21 August 2026), Section 6.1 and Problem 6.1, describe the usual factor m-1 for squared Frobenius error in an m-node tree tensor network and ask for an algorithm improving it. Colbrook and Stepaniants, *Numerical Linear Algebra, Explained: Twenty Problem Resolutions*, arXiv:2611.40370v1 (30 November 2026), Section 8, Theorem 8.72 and Lemma 8.73, prove a strict pointwise improvement for tensor trains by varying the first truncated SVD within tied singular directions. Their text explicitly distinguishes the broader tree question. We give a direct extension of their projection argument to trees by leaf elimination. Priority beyond these sources has not been established.

Let T be a tree of m>=3 vertices. Give vertex v one physical vector space R^{d_v}, allowing d_v=1 to encode a vertex without a physical mode. Fix positive integer bond limits r_e on each edge. Let S consist of tensors with real tree-network representations of those bond dimensions or smaller. Equivalently, as shown below, the unfolding across every edge cut has rank <=r_e. Set D=product_v d_v and

    E_* = min_{Y in S} ||A-Y||_F^2.

The tensor A is given explicitly with D entries. Work in the exact real arithmetic and SVD model of the preceding tensor-train theorem, including exact comparisons of singular values and of squared Frobenius errors. This is not a polynomial-bit approximation claim, nor a uniform improved constant independent of the input.

**Theorem.** A deterministic algorithm using at most d_v(m-1) truncated SVDs, each on a matrix with at most D entries, together with polynomially many real arithmetic operations and polynomial space in the dense input size, tree size and rank encoding, returns X in S with

    ||A-X||_F^2 < (m-1) E_*    if E_*>0,
    X=A                         if E_*=0.

Here v is any fixed initial leaf, selected by an input-independent deterministic ordering. All bond limits are respected. In particular this establishes the strict pointwise version of the broader tree question in the specified arithmetic model, subject to independent review. It does not settle a uniform factor improvement or a bit-complexity version.

## 2. Leaf-compression lemma

Select a leaf v with neighbour w, and let A_v be the unfolding with rows indexed by v. Let U have k orthonormal columns in R^{d_v}, where 1<=k<=r_{vw}. Compress the v index by U^t and fuse its new k-dimensional index with w's physical index. The resulting tensor C is on the reduced tree T-v, with physical dimension kd_w at w and unchanged dimensions elsewhere. Its dense size is kD/d_v<=D. Define J to be the inverse operation on tensors (unfuse at w and apply U to the index assigned to v). Then J is an isometry for Frobenius norm and JJ^t=P acts as UU^t on the original v index.

Every other edge cut has v and w on the same side. For that cut the compression is a linear map on one side of the unfolding, so its rank cannot increase. Lifting by J also acts on one side of every such cut and cannot increase its rank. The rank across the eliminated edge of JZ is <=k, because the v unfolding is in the column span of U. Thus compression sends all tensors obeying the old cut bounds to tensors obeying the remaining bounds, and lifting a feasible tensor of the reduced tree gives one obeying every old bound.

For completeness, cut ranks characterize the tree format. Necessity follows by opening an edge bond: the unfolding factors through a vector space of that dimension. For sufficiency, take U to be an orthonormal basis for the column space of a nonzero feasible tensor's leaf unfolding, so its size k is at most the prescribed bond limit. The compressed tensor satisfies the remaining cut bounds and is exactly recoverable by J. Induct on the reduced tree, unfuse the compressed index at w into the new bond index, and attach U as the leaf factor. The one-vertex case is the full physical tensor; the zero tensor has a zero factor. This is a construction, not an appeal to a classification or cancellation theorem. Hence S is closed (it is the common zero set of the excess-size unfolding minors), contains zero, and E_* is attained on a compact sublevel.

## 3. Ordinary greedy leaf completion

For any current leaf choose the top min(r_e, rank A_v) left singular directions, using a fixed deterministic tie rule. If the tensor is zero, return zero instead. Compress, fuse, and recurse, then lift. This constructs a tree representation in at most m-1 SVDs. For every admissible comparison tensor Y, the local SVD squared error is at most ||A-Y||_F^2 by the best-rank matrix approximation theorem. At each subsequent step the compressed Y remains admissible by Section 2; its error from the compressed current input is bounded by the initial error by contraction. The local discarded component is orthogonal to the range of the lifting isometry. Therefore the squared errors add exactly under lifting, so the resulting approximation has squared error at most (m-1)||A-Y||_F^2.

More specifically, if U is prescribed at the first leaf, and X_U is the result of greedy completion on the remaining tree then lifting, for every Y in S,

    ||A-X_U||_F^2
       <= ||(I-P)A||_F^2 + (m-2)||P(A-Y)||_F^2.       (1)

This follows by applying the ordinary bound to C=J^t A and comparison J^t Y on the reduced tree. The identity ||J^t(A-Y)||=||P(A-Y)|| uses J^t J=I. The error decomposes orthogonally into (I-P)A and J(C-Z). The argument works even if the neighbour has no physical mode or already carries several merged indices. It is the general-tree extension of the tensor-train first-projection inequality.

## 4. Choosing a first projection without knowing E_*

Let r=min(r_{vw}, d_v). Write e^2 for the minimum rank-r matrix approximation error of A_v. If A_v has rank <=r, choose U spanning its column space (the zero tensor is immediate). Otherwise compute an SVD, let tau>0 be the r-th singular value, H the left singular space with values strictly greater than tau, and E the left singular space with values equal to tau. Put h=dim H, t=dim E, s=r-h, where 1<=s<=t.

When s=t there is a single subspace H+E to test. When s<t, fix an orthonormal basis of E, and test t subspaces formed by H plus cyclic windows of s vectors in that basis. Each projection P_j attains the best first-cut loss e^2. Each tied direction occurs in s windows, so the average of these projectors is P_H+(s/t)P_E on the leaf index. For every tested U run the greedy completion from Section 3 and select the result of minimum squared error. The algorithm never needs E_* or an optimal Y.

For the proof take an optimal Y and put R=A-Y. Since its first-cut unfolding has rank <=r, e^2<=E_*. If E_*=0, (1) gives error zero. If E_*>0 and e^2<E_*, (1) gives a strict improvement immediately, including the case rank A_v<=r.

It remains to consider e^2=E_*>0. Here rank A_v>r and Y_v attains the optimal first-cut matrix error. If S_0 is its column space, orthogonal decomposition gives

    ||A_v-Y_v||_F^2=||(I-P_{S_0})A_v||_F^2
                        +||P_{S_0}A_v-Y_v||_F^2.

Equality with the best rank-r matrix error forces Y_v=P_{S_0}A_v and dim S_0=r, since the r-th singular value is positive. In a full left singular basis u_i, let w_i=||P_{S_0}u_i||^2. They satisfy 0<=w_i<=1 and sum_i w_i=r. Maximizing captured energy sum_i w_i sigma_i^2, subtract r tau^2. A positive coefficient sigma_i^2-tau^2 must have w_i=1, and a negative one w_i=0, because those extreme choices and s tied vectors attain the maximum. Thus H is contained in S_0 and S_0 is contained in H+E. In particular P_H R=0 on the leaf. If s=t then P_{H+E}R=0, and (1) gives error at most E_* < (m-1)E_*.

If s<t, averaging gives

    (1/t) sum_j ||P_j R||_F^2 = (s/t)||P_E R||_F^2 <= (s/t) E_*.

At least one tested projection therefore keeps at most (s/t)E_* of the residual energy. By (1), its completion satisfies

    ||A-X_U||_F^2 <= [1+(m-2)s/t]E_* < (m-1)E_*.

Taking the best tested completion preserves this inequality. This proves the theorem, with the strict inequality requiring m>=3.

## 5. Cost and limits

One initial SVD finds the singular directions. There are at most max(1,t)<=d_v trial subspaces; each requires at most m-2 further SVDs. Thus the SVD count is at most 1+d_v(m-2)<=d_v(m-1). Every compression decreases or preserves dense size; merging indices is a reindexing. All matrix multiplication, lifting, comparison and explicit output costs are polynomial in D and m. Bond sizes need not be allocated at their supplied maximum if that is greater than the rank actually used; output with smaller bond dimensions is allowed. Sequential trials keep the best result and its factors. Each SVD is an oracle operation on a dense matrix of size at most D; no assertion about exact singular-vector computation or exact tie detection in a Turing bit model is made.

For m=2 the tree format is just bounded matrix rank and m-1=1; if E_*>0 the requested strict inequality would contradict optimality by definition. For E_*=0 strict inequality against zero is impossible, which is why the target explicitly returns the exact tensor. Pointwise strictness does not yield a uniform gap: the proof uses either an input-dependent first loss gap or the equality case. A general theorem for multiplicative approximation with a dimension-independent improved constant, or for polynomial-bit finite-precision algorithms, remains separate. These scope qualifications prevent counting the literal uncorrected all-input strict inequality as a solved theorem.

The proof transfers the published tie-selection mechanism of Colbrook and Stepaniants, not their tensor-train claim as our original discovery. The new written part is the leaf-compression construction, tree cut-rank equivalence and exact extension of the bound under arbitrary tree topology. The argument also explains why the corresponding projection strategy does not automatically transfer to general cyclic networks: deleting an edge of a cycle need not produce a cut, and a merged pair can lie on opposite sides of a protected cut. No general network claim is made.

Sources inspected: arXiv:2602.05394v3, Section 6.1; arXiv:2611.40370v1, Section 8 (Theorem 8.72, Lemmas 8.73/8.75, Proof 8.77). No mathematical software, model, simulation, PDF build, or independent verification was run. This note is a proof candidate for independent critical review, not a canonical resolution.
