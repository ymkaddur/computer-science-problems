# A-CLAIM-0015 — Torus-fixed prolongations and the border rank of dense triangle-free graph spaces

2026-12-08. Working proof; priority and independent review pending. This closes the previous K_{3,3} interval [11,12] in A-CLAIM-0005 and applies to ordinary, not only partially symmetric, border rank. The argument uses the classical idea of a graded limit of a rank-one spanning space (related to border apolarity), rather than a new claim of priority for that general method.

Let K=C, V=K^n with coordinate basis z_v, and G a finite simple triangle-free graph with n active vertices, e edges, maximum degree Delta. Let U=span(z_i tensor z_j-z_j tensor z_i : ij in E) and T_G be the tensor with independent edge-labelled slices spanning U. Write BR for ordinary tensor border rank. All Euclidean-limit lower bounds also apply over R by inclusion in C; the upper bounds used below are real. No assumption of border-rank direct-sum additivity or of a saturated limit scheme is made.

## 1. Prolongation condition on a limiting dictionary

For L subset V tensor V define
    P(L)=(V tensor L) intersect (Sym^2 V tensor V)
inside V tensor V tensor V, where the symmetry exchanges the first two slots. Equivalently a tensor in P(L) is symmetric in its first two indices and every contraction in its first slot belongs to L.

Lemma. If BR(T_G)<=r<=n^2, there exists an r-dimensional L containing U, invariant under all simultaneous diagonal scalings of the two vertex factors, such that dim P(L)>=r.

Proof. Take a sequence of tensors of rank at most r converging to T_G. Their slice spaces are contained in spans of at most r decomposable tensors. Since decomposable tensors span V tensor V, complete each such span to dimension r using additional decomposable tensors. Select independent generators a_l tensor b_l of each completed span L_j. Then a_l tensor a_l tensor b_l belong to P(L_j) and are independent: contract their first slot by a generic linear functional nonzero on all a_l, reducing a relation to a relation of the original independent generators. Thus dim P(L_j)>=r.

The complex Grassmannian of r-dimensional subspaces is compact in its Euclidean topology, so take a limit L. The condition that a given tensor's slices lie in L is closed (e.g. use orthogonal projection); therefore U subset L. The condition dim P(L)>=r is closed as a kernel-dimension inequality in local Grassmannian coordinates. Indeed P(L) is the kernel on Sym^2 V tensor V of the map projecting the last two factors modulo L. Thus the limit also satisfies it.

The diagonal vertex torus preserves U and the prolongation condition. Choose a one-parameter subgroup with integral weights w_v=3^v; sums w_i+w_j distinguish all unordered pairs, including doubled weights. The limit of its action on L as t->0 exists by taking the smallest nonzero exponent in the Pluecker coordinates. It remains in the closed set just described and is fixed under this subgroup: applying a fixed nonzero scaling commutes with the limit and merely reparametrizes t. The distinct weight spaces are exactly the diagonal lines and the two-dimensional spans of z_i tensor z_j,z_j tensor z_i for unordered pairs i!=j. A subgroup-invariant L decomposes into its intersections with these weight spaces (e.g. interpolate a generic diagonal operator with distinct eigenvalues). Such an L is also invariant under the full simultaneous diagonal torus. This proves the lemma.

## 2. Weight-block description

Take such a weight-graded L containing U and write k=r-e. Relative to the baseline graph space there are exactly k extra dimensions:
- D: adding a diagonal line at vertex i costs one.
- F: extending an existing edge's skew line to its full ordered-pair plane costs one.
- P: adding a nonedge weight subspace costs its dimension (one or two). A one-dimensional nonedge line can have any slope, including either coordinate axis. No symmetric factor restriction is imposed.

The prolongation splits by unordered triples with multiplicity, since the map defining P(L) preserves the vertex multidegree. Use tensor entries rather than monomial coefficients, so symmetry in the first two slots is literal.

For (i,i,i) the dimension is one iff D contains i.

For (i,i,j) with i!=j, write entries x=t_{i,i,j}, y=t_{i,j,i}=t_{j,i,i}. Membership is equivalent to (x,y) in the pair subspace L_{ij} (ordered consistently) and y=0 unless the diagonal line i is present. For the other repeated triple (i,j,j) interchange i,j.

For a distinct triple {i,j,l}, write three entries t_i,t_j,t_l indexed by the final slot, with the other two vertices in the first slots in either order. For each pair {u,v} of the triple, its two entries (t_u,t_v), ordered to match the pair basis, must lie in L_{uv}. A baseline skew edge enforces t_u=-t_v; an absent weight forces both entries zero; a full plane imposes no equation; a nonedge line imposes one linear equation. This is an exact block description.

## 3. General small-excess obstruction

Theorem. For every triangle-free graph and every r=e+k with BR(T_G)<=r<=n^2,
    e+k <= k(Delta+1)+3 binom(k,2).
Equivalently e <= k Delta + 3 binom(k,2).
The bound is particularly useful for small k. A sharper inequality for k=2 is
    e+2 <= max(2 Delta+3, Delta+4, 5).
For Delta>=1 the maximum equals 2 Delta+3 if Delta>=1 (at Delta=1 all three terms equal 5).

Proof of general bound. In the repeated-label blocks, each D contributes one all-equal block plus one dimension for each incident baseline edge, a total <=Delta+1. Each F contributes two additional repeated-label dimensions, whether or not its endpoints have D. For a nonedge weight subspace of dimension d=1 or 2, the sum of its two repeated-label block dimensions is at most d plus the number of its endpoints having D: with no D a line can contain at most one of the two coordinate axes; a plane contains both. The possible additional contributions from D incident to P can be charged to distinct pairs of added dimensions of the two respective types.

In the distinct-label blocks, without an extra off-diagonal pair the dimension is zero because G is triangle-free. With exactly one extra off-diagonal pair, a nonzero block requires that pair be a nonedge with both other pairs baseline edges: an absent pair forces two entries zero, and an unchanged skew edge incident to the remaining vertex forces its entry zero. The nonedge pair contributes at most one dimension for each common neighbor (<=Delta). A full extension of a baseline edge alone cannot contribute. For triples containing at least two extra off-diagonal pairs, there are at most binom(s,2) triples where s is the number of extra off-diagonal weights: each pair of such weights sharing a vertex determines one triple. Each block has dimension <=3. Charge three to each of those pairs of added dimensions, using one representative for each off-diagonal weight. These pairs are distinct from the D-P charges in the repeated-label count.

The first-order sum is bounded by k(Delta+1): D costs at most Delta+1; F costs 2<=Delta+1 (when e>0); P of dimension d costs at most d+Delta<=d(Delta+1). The interaction charges are at most 3 binom(k,2), proving the claim by dim P(L)>=r. Empty graphs are trivial separately.

Sharper k=2 bound. Enumerate the two extra dimensions as follows. The block description gives:
    D+D: <=2(Delta+1)
    D+F: <=Delta+3
    F+F: <=5
    D+P(line): <=(Delta+1)+2+Delta=2Delta+3
    F+P(line): <=2+1+Delta+1=Delta+4
    P(line)+P(line) at distinct weights: <=2+2Delta+1=2Delta+3
    P(full plane): <=2+Delta.
To justify the last interaction counts: two F weights can affect at most the single triple consisting of their endpoints, where the missing third pair forces two entries zero. With F and P at most one triple contains both modified pairs; a third pair absent forces two entries zero, while a third baseline edge imposes a skew equation independent of the P line equation (the edge involves a coordinate absent from the P equation). In either case dimension <=1. With two P lines and third pair absent, at most one free entry remains; if the third pair is an original edge, the skew constraint on its endpoints together with at least one line equation involving the remaining vertex or only one of those endpoints gives two independent equations. Again dimension <=1. A full P costs both extra dimensions at one weight, and the two other baseline skew edges on a mixed triple give at most one degree of freedom. These exhaust all two-dimensional extensions. Thus dim P(L)<=2Delta+3 as asserted.

## 4. Consequences for bipartite border rank

For any bipartite graph with e>=2Delta+2, the preceding k=2 bound rules out BR<=e+2. Indeed if necessary pad a smaller approximate dictionary to r=e+2 as in the lemma. The constraint e+2<=n^2 holds for every nonempty simple bipartite graph with n>=2. Thus BR>=e+3. If tau(G)=3, the vertex-cover upper bound from A-CLAIM-0005 supplies equality e+3, both ordinary and symmetric-square border rank after sign twist.

In particular for K_{3,b}, b>=3, e=3b and Delta=b, so e>=2Delta+2. Hence
    BR(T_{K_{3,b}})=BR_sq(W_{K_{3,b}})=3b+3.
This closes the previously unresolved K_{3,3} case (12 rather than 11) and K_{3,4} (15 rather than 14); larger b were already covered by A-CLAIM-0005. The proof does not imply the conjectured formula for arbitrary vertex-cover size. The general small-excess inequality can be combined with Koszul, matching commutator and flattening bounds; for larger excess its interaction estimate may be weak.

For K_{3,3}, Delta=3, and a hypothetical r=11 implies k=2. The exact weight-block enumeration bounds dim P(L)<=9<11, contradiction. No unproved generic-rank assumption or enumeration of continuous line slopes is required.

## 5. Prior art and review

The prolongation is a degree-(2,1) multiplication constraint on a limit of rank-one spaces; compare border apolarity and Grassmannian secant methods, including Landsberg--Michałek and Buczyńska--Buczyński (full bibliographic/priority audit pending). Recent relevant methods include Doležálek--Michałek, arXiv:2602.12762, and Lovitz, arXiv:2610.08504, on flattening barriers (their abstract records do not alone settle this graph family). The result here is a direct low-degree, torus-fixed graph-specific proof. Do not equate it with a universal linear flattening inequality; the rank-one limit L is an existential variable.

Author: Researcher A (AI-assisted mathematical working proof). Independent review and global priority remain distinct from the proof status.
