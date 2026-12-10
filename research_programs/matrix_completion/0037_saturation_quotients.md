# A-CLAIM-0037 — Saturation quotients and deterministic common-rectangle completion ranks

9 December 2026. Working proof, priority and independent review pending. This extends the fixed-arrangement reduction and gives a graph-only exact algorithm with arbitrarily many heavy columns, distinct from the numerical heavy-count threshold.

## 1. Saturation reduction

For fixed S_j≤H and coefficient dimension b, use ν and Φ as in 0035. Suppose U≤H has the property that the restricted map F_U: direct sum_j(S_j∩U)→U^b is generically surjective. Let S'_j=(S_j+U)/U≤H/U and

    c_U=Σ_j dim(S_j∩U)−b dim U.

Then
    ν_b(S)=c_U+ν_b(S'),
    Φ_b(S)=c_U+Φ_b(S').                                 (1)

Proof of nullity: quotient the target by U^b, which is contained in the image of the generic map. The quotient map has exactly the image of the arrangement S'. Compute rank as b dim U+rank F' and subtract from Σ dim S_j. The generic rank and surjectivity conditions hold simultaneously by intersecting finitely many nonempty open sets.

Proof of potential: for T≤H write f(T)=Σ dim(S_j∩T)−b dim T. The function f is supermodular on the lattice of subspaces: (S_j∩T_1)+(S_j∩T_2) is contained in S_j∩(T_1+T_2), and their intersection equals S_j∩T_1∩T_2; dimension additivity gives the inequality after subtracting the modular dimension term. For every W≤U, the restricted kernel on W is a subspace of the restricted kernel on U, whose dimension is c_U by surjectivity; hence f(W)≤ν(F_W)≤c_U=f(U), even without a genericity assumption on W. Thus f(T+U)≥f(T)+f(U)−f(T∩U)≥f(T). A maximizer may be chosen containing U. For such T the quotient identity for intersections gives f(T)=c_U+f'(T/U), proving (1).

A simple sufficient condition for saturation is that U be contained in at least b of the S_j: the b generic coefficient vectors span K^b. This condition includes repeated spaces, but does not require the other spaces to contain U. Iterating such quotients preserves the potential gap ν−Φ exactly and adds the explicit kernel constants c_U. One must not replace a merely intersecting subspace by a saturated one without proving surjectivity.

## 2. Common rectangle in a completion graph

Let E⊆[m]×[n], parameters a,b with 0≤a<m and 1≤b≤n. Work over an infinite field with generic column-side rank-a factor X (characteristic zero if interpreting as algebraic matrix completion). Let H=ker X^T, S_j=H∩K^{E_j}. Suppose a row set A of size s≥a+1 lies in the neighborhoods of at least b columns. Then U=H∩K^A has dimension s−a and is saturated.

The coordinate projection H→K^{[m]\A} is onto: the restrictions of X to A have rank a, so every outside vector can be balanced inside A. Its kernel is U. Thus H/U is identified with the outside coordinate space. Set c_j=|E_j∩A| and N_j=E_j\A. The image S'_j in H/U has the following exact description:
    S'_j={v supported on N_j: X_{N_j}^T v∈span(X_i:i∈E_j∩A)}.
This is immediate from the existence of an inside balancing vector. Its intersection-loss term is dim(S_j∩U)=max(c_j−a,0), even for an empty column.

In particular, suppose every column with degree greater than a and nonempty outside neighborhood satisfies c_j≥a. Then all nonzero residual S'_j are coordinate subspaces K^{N_j} (columns with degree≤a have S_j=0 and may be discarded, as may columns with N_j empty). For each outside row i let d_i count the surviving residual columns containing i. Because the residual spaces are coordinate spaces in a common basis, their tensor map decomposes into independent row-coordinate blocks. Each block has rank min(d_i,b) for generic coefficient vectors, since every sublist of size at most b is independent. Hence

    ν_b(E)= Σ_j max(c_j−a,0) − b(s−a)
                     + Σ_{i outside A} max(d_i−b,0).       (2)

The residual potential equals its nullity: choose the coordinate span of outside rows with d_i>b to attain the sum of positive deficiencies. Therefore (1) gives potential=MR in the same class. The generic stress rank is |E|−ν_b(E). Formula (2) uses no generic matrix evaluations; once A is provided, the promised class can be verified and the formula computed by scanning edge lists and integer counts. Finding a suitable A is a separate task, but for any fixed b one may enumerate b column neighborhoods' intersections (O(n^b) candidates) if necessary: if a witness A exists, the intersection A' of its b containing columns also has size≥a+1, contains A, and the condition on outside active columns persists when enlarging A. For variable b the enumeration is not polynomial in general.

This gives arbitrarily many degree-≥a+2 columns, e.g. a=b=2 and all nonzero columns containing the same three rows, with any additional rows/edges. It also recovers the complete bipartite graph nullity when A is the full row set. It does not assert every graph admits a common rectangle or that arbitrary elimination creates coordinate spaces.

## 3. Sparse exceptions after a common rectangle

When some active columns have c_j<a, the residual constraints can be non-coordinate and have different coefficients. If the total number of residual spaces with dimension≥2 is at most b+1 (or at most four for b=2), 0035/0036 guarantee equality after saturation. More generally the residual spaces may split into coordinate components, each with a separate threshold. This is a genuine exact reduction but not a graph-only polynomial algorithm for arbitrary residual spaces. The generic dimensions of S'_j are max(|E_j|−a,0)−max(c_j−a,0), so the dimension-count hypothesis can itself be tested combinatorially.

## 4. Review and scope

The reduction uses ordinary rank-nullity and supermodularity rather than a new matroid axiom. Compare classical peeling and tensor-code erasure closure, BCDZ potential, and B's exact boundary-stress gluing. The novelty of this particular common-rectangle formula is not certified. Independent review and formal verification of the full theorem remain pending. The rectangle search must be charged when b is variable.
