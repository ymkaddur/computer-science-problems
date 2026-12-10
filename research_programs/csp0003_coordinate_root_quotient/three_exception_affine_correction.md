# Exact three-exception quotient formula with affine-motion correction

**Status:** working proof; mathematical review pending; no Lean formalization; no polynomial-bit algorithm claimed for the residual coordinate-coincident rank.

## 1. Model

Let `h>=6`, `k=h-2`, `K=Q(t_1,...,t_h)`, and `V_k=K[z]_{<k}`. For `I subseteq [h]`, set `U_I={f in V_k : f(t_i)=0 for i in I}`. Let `I_1,I_2,I_3` be the non-neighbour sets of three exceptional right vertices, each of degree greater than three. Thus `|I_j|<=h-4=k-2`. Let `R_3` be the remaining degree-three right vertices. For `r in R_3`, write `N_r={a_r,b_r,c_r}` and `p_r(z)=product_{i notin N_r}(z-t_i)`.

For disjoint `A,B subseteq R_3`, define

`S_A=U_{I_3} intersect (U_{I_1}+span{p_r:r in A})`,

`S_B=U_{I_3} intersect (U_{I_2}+span{p_r:r in B})`.

The exact three-exception quotient test asks for `dim(S_A intersect S_B)`.

## 2. Scaled evaluation and the exact correction

For a triple `e={a,b,c}`, define

`c_e=(t_b-t_c)e_a+(t_c-t_a)e_b+(t_a-t_b)e_c`.

Let `C_A` and `C_B` have columns `c_{N_r}` for `r in A` and `r in B`. Put

`K_A={x in K^h : supp(x) subseteq I_1, C_A^t x=0}`,

`K_B={y in K^h : supp(y) subseteq I_2, C_B^t y=0}`,

`E_3=K^{I_3}`, and `L=E_3+K_A+K_B`.

Let `ev_i in V_k^*` be evaluation at `t_i`, `Delta(z)=product_i(z-t_i)`, and define

`rho:K^h -> V_k^*`, `rho(x)=sum_i (x_i/Delta'(t_i)) ev_i`.

Then `rho` is onto and

`ker(rho)=Aff_1(t)=span{(1)_i,(t_i)_i}`.

Indeed, the evaluation matrix `M_A(i,r)=p_r(t_i)` satisfies `M_A=diag(Delta'(t_i)) C_A diag(lambda_r)` for nonzero rational functions `lambda_r`. Thus an affine-circuit stress vector `x` maps to the evaluation-functional coefficients `x_i/Delta'(t_i)`. The annihilator identity is

`(S_A intersect S_B)^perp=rho(L)`.

Consequently, with `delta=dim(L intersect Aff_1(t))`,

`dim(S_A intersect S_B)=k-dim(L)+delta`.                    (2.1)

The term `delta` is the exact correction for the two-dimensional evaluation kernel. In particular it lies in `{0,1,2}`.

## 3. Duplicated-coordinate affine-circuit representation

For a triple family on a vertex set `W` with coordinates `tau_w`, its affine-circuit matrix has one column for `{a,b,c}` equal to

`(tau_b-tau_c)e_a+(tau_c-tau_a)e_b+(tau_a-tau_b)e_c`.

Every global affine height `q_w=alpha+beta tau_w` is in the kernel. With two anchors of distinct coordinates fixed to height zero, every affine height is uniquely normalized away. Therefore normalized flex dimension is `|W|-rank(C)-2` when the anchors are included in `W`.

Construct `H_A` on `[h] union {u,v}` with coordinates `tau_i=t_i`, `tau_u=0`, `tau_v=1`. Its edges are the triples `N_r` for `r in A` and the pins `{i,u,v}` for `i notin I_1`. Let its affine-circuit rank be `r_A`. Construct `H_B` analogously using `I_2`, `B`, and rank `r_B`.

For the joint graph, form

`W_G=([h]\I_3) disjoint_union I_3^A disjoint_union I_3^B disjoint_union {u,v}`.

Every copy of an original vertex `i` has coordinate `t_i`; in particular `i_A` and `i_B` have the *same* coordinate. The anchors have coordinates 0 and 1.

- Lift each edge in `A` by replacing each `i in I_3` with `i_A`; keep other vertices common.
- Lift each edge in `B` by replacing each `i in I_3` with `i_B`; keep other vertices common.
- Lift A-pins `{i,u,v}` for `i notin I_1` by the A rule, and B-pins for `i notin I_2` by the B rule.
- Remove duplicate triples, which produce identical rows.

Let `r_G` be the rank of this explicitly formed affine-circuit matrix over `K`.

### Theorem 3.1 — exact arbitrary-overlap formula

For every choice of `I_1,I_2,I_3` and disjoint `A,B subseteq R_3`,

`dim(S_A intersect S_B)=r_A+r_B-r_G-2+delta`,

where `delta=dim(L intersect Aff_1(t))`.

Since `U_{I_1} intersect U_{I_2} intersect U_{I_3}=U_{I_1 union I_2 union I_3}` is contained in `S_A intersect S_B`, equality with the triple intersection holds exactly when

`r_A+r_B-r_G-2+delta = max(0,k-|I_1 union I_2 union I_3|)`.

For zero or one common neighbour the right-hand side is zero.

**Proof.** Normalized flexes of `H_A` are in bijection with `K_A`: the pins force every coordinate outside `I_1` to zero, and the ordinary triples impose exactly `C_A^t x=0`. There are `h+2` vertices and two affine motions, so `dim(K_A)=h-r_A`. Similarly `dim(K_B)=h-r_B`.

Define `R={(x,y) in K_A x K_B : x_i+y_i=0 for i notin I_3}`. Normalized flexes of `H_G` are in bijection with `R`: at a common vertex `i notin I_3`, assign height `x_i=-y_i`; at `i_A` assign `x_i`; at `i_B` assign `-y_i`; and set anchor heights to zero. The lifted pins enforce support, and the lifted triples enforce the two circuit systems. Conversely every normalized flex gives a unique pair in `R`. Since `H_G` has `h+|I_3|+2` vertices, `dim(R)=h+|I_3|-r_G`.

The map `K_A x K_B -> K^h/E_3`, `(x,y) -> x+y+E_3`, has kernel `R` and image `L/E_3`. Hence

`dim(L)=|I_3|+(h-r_A)+(h-r_B)-(h+|I_3|-r_G)=h-r_A-r_B+r_G`.

Finally `dim(rho(L))=dim(L)-delta`; combine this with (2.1) and `k=h-2`. QED.

### Theorem 3.2 — two-anchor-pair gluing formula

Form `H_Delta` on

`W_Delta=([h]\I_3) disjoint_union I_3^A disjoint_union I_3^B disjoint_union {u_A,v_A,u_B,v_B}`.

Both copies of `i in I_3` have coordinate `t_i`; `u_A,u_B` have coordinate 0 and `v_A,v_B` have coordinate 1. Lift A-triples and A-pins to A-copies and anchors `u_A,v_A`; lift B-triples and B-pins to B-copies and anchors `u_B,v_B`. Let `r_Delta` be the affine-circuit matrix rank over `K`. Then

`dim(S_A intersect S_B)=r_A+r_B-r_Delta`,

and equivalently

`delta=r_G+2-r_Delta`.

**Proof.** Define

`T={(x,y,z) in K_A x K_B x E_3 : x+y+z in Aff_1(t)}`.

The map `(x,y,z) -> x+y+z` is onto `L`; hence `dim(T)=dim(K_A)+dim(K_B)+|I_3|-dim(L)+delta=dim(R)+delta`.

A flex of `H_Delta` determines affine anchor interpolants `g_A,g_B`. Set `x_i=q(i_A)-g_A(t_i)` and `y_i=g_B(t_i)-q(i_B)`; on common vertices the two views are the same, so `x_i+y_i=(g_B-g_A)(t_i)`. On `I_3`, set `z_i=(g_B-g_A)(t_i)-x_i-y_i`. Pins and triples give `x in K_A`, `y in K_B`, and `z in E_3`, with `(x,y,z) in T`. Conversely, given `(x,y,z) in T` and any affine `g_A`, put `g_B=g_A+x+y+z`; assign A-heights `g_A(t_i)+x_i` and B-heights `g_B(t_i)-y_i`. These agree on common vertices, and the circuit/pin equations hold. This is a linear bijection between flexes of `H_Delta` and `T x Aff_1(t)`. Thus

`h+|I_3|+4-r_Delta = dim(R)+delta+2 = h+|I_3|-r_G+delta+2`.

So `r_Delta=r_G+2-delta`. Substitute into Theorem 3.1. QED.

This absorbs the barycentric correction into one additional rank. It is an exact characterization, not an algorithm: `H_Delta` also has repeated coordinates, including the two anchor pairs.

## 4. Boundary behavior and minimal counterexamples

Put `c=h-|I_1 union I_2 union I_3|`, the number of common neighbours of the three exceptional vertices. Since `L` is supported on this union, a vector in `L intersect Aff_1(t)` is an affine function vanishing at every coordinate outside the union. Therefore the exact possibilities are `delta=0` for `c>=2`; `delta in {0,1}` for `c=1`; and `delta in {0,1,2}` for `c=0`. For `c=1`, with unique common neighbour `q`, the only possible nonzero correction is the line spanned by `(t_i-t_q)_i`; `delta=1` exactly when this vector belongs to `L`.

**Zero common neighbours.** Take `h=6`, `k=4`, `I_1={1,2}`, `I_2={3,4}`, `I_3={5,6}`. All exceptional degrees are four. If `A=B=empty`, then `L=K^6` and `delta=2`. If `A` contains one ordinary triple `e={1,2,5}` and `B=empty`, then

`K_A={x supported on {1,2} : (t_2-t_5)x_1+(t_5-t_1)x_2=0}`,

while `K_B=K^{I_2}` and `E_3=K^{I_3}`. Thus `L` is a hyperplane. Its defining functional restricts to affine vectors `x_i=f(t_i)` as

`(t_2-t_5)f(t_1)+(t_5-t_1)f(t_2)`.

For `f(z)=alpha+beta z`, the coefficient determinant is `(t_2-t_5)(t_5-t_1)(t_2-t_1)`, which is nonzero. Hence `delta=1`. The same exceptional sets therefore give `delta=2` and `delta=1` for the two choices of ordinary family, although `c=0`.

**One common neighbour.** Take `I_1={1,2}`, `I_2={3,4}`, `I_3={1,5}`. The union is `{1,2,3,4,5}`, so vertex 6 is the unique common neighbour; all exceptional degrees are four. With `A=B=empty`, `L=K^{\{1,2,3,4,5\}}`; hence `L intersect Aff_1(t)` consists of affine vectors with `f(t_6)=0`, and `delta=1`. If `A` contains the ordinary triple `e={2,3,6}` and `B=empty`, the restricted circuit equation forces `x_2=0`, so `K_A=K e_1` and `L=span{e_1,e_3,e_4,e_5}`. An affine vector in `L` must satisfy `f(t_2)=f(t_6)=0`, hence `f=0` and `delta=0`. The same exceptional sets therefore give both values 1 and 0, although `c=1`.

These examples are minimal in `h`: since `|I_j|<=h-4`, the condition `c<=1` requires `3(h-4)>=h-1`, so `h>=6`.

The remaining value `delta=0` for `c=0` is attained with the same exceptional sets by taking two ordinary triples `{1,2,5}` and `{1,2,6}` in `A`. Their circuit equations on coordinates 1,2 have coefficient matrix

`[[t_2-t_5,t_5-t_1],[t_2-t_6,t_6-t_1]]`,

whose determinant is `(t_2-t_1)(t_6-t_5)`, so `K_A=0`. Then `L=span{e_3,e_4,e_5,e_6}`, which contains no nonzero affine-motion vector because it would have to vanish at both `t_1,t_2`. Thus all three values 0,1,2 occur for `c=0` at the minimum `h=6`.

### Theorem 4.1 — exact moment characterization of `delta`

Put `J=[h]\I_3`, `O=I_1 intersect I_2 intersect J`, and `C=[h]\(I_1 union I_2 union I_3)`, so `|C|=c`. Let `C_A^1` be `C_A` restricted to rows `I_1`, and `C_B^2` be `C_B` restricted to rows `I_2`. Define

`T = [[C_A^1[I_1 intersect I_3,:],0], [0,C_B^2[I_2 intersect I_3,:]], [C_A^1[O,:],-C_B^2[O,:]]]`,

and extend it by zero columns on `K^C` to `Ttilde`. Define two moment rows on `K^A x K^B x K^C` by

`m_j|_A(r)=sum_{i in I_1 intersect J} t_i^j C_A(i,r)`,

`m_j|_B(r)=sum_{i in (I_2 intersect J)\I_1} t_i^j C_B(i,r)`,

`m_j|_C(q)=t_q^j`, for `j=0,1`.

Write `M=[m_0;m_1]`. Then the exact necessary-and-sufficient conditions are

`c=0: delta = 2 - (rank([Ttilde;M])-rank(Ttilde))`;

`c=1`, with unique common neighbour `q`:

`delta=1 iff rank([Ttilde;m_1-t_q m_0])=rank(Ttilde)`, and otherwise `delta=0`.

**Proof.** Let `W=L^perp`. Since `E_3` is contained in `L`, vectors in `W` are supported on `J`. Also `K_A^perp` inside `K^{I_1}` is `im(C_A^1)`, and similarly for B. Thus a representing vector `C_A lambda_A` must vanish on `I_1 intersect I_3`, and `C_B lambda_B` must vanish on `I_2 intersect I_3`; on the overlap `O` their values must agree. These are exactly the three row blocks of `T`. Hence

`W={w in K^J : (w|_{I_1 intersect J},0_{I_1 intersect I_3}) in im(C_A^1), (w|_{I_2 intersect J},0_{I_2 intersect I_3}) in im(C_B^2)}`.

For `c<=1`, the two indicated coordinate sets cover `J\C` and overlap exactly on `O`. Thus every `w in W` is obtained from parameters `(lambda_A,lambda_B,z)` with `T(lambda_A,lambda_B)=0`, by using `C_A lambda_A` on `I_1 intersect J`, `C_B lambda_B` on `(I_2 intersect J)\I_1`, and `z` on `C`. This parameter map is onto W; it need not be injective. Its two moments `sum_i w_i` and `sum_i t_i w_i` are exactly `m_0,m_1`.

For linear maps `T:X->Y`, `M:X->Z`, rank-nullity gives `rank([T;M])-rank(T)=rank(M|ker T)`. Since the parameter map is onto W, this rank increment is the dimension of the moment image

`{(sum_i w_i, sum_i t_i w_i): w in W} subseteq K^2`.

When `c=0`, `Aff_1(t)` is two-dimensional and `L=W^perp`, so its intersection with L is the annihilator of that moment image; this proves the first formula. When `c=1`, every affine vector in L must vanish at `q`, leaving only the candidate `t-t_q 1`. It belongs to L exactly when its pairing with every `w in W` vanishes, which is the stated rank-increment-zero condition. QED.

This gives an exact verifiable condition from the original circuit matrices without first forming a basis of L. It also recovers witnesses: for `c=0`, the annihilator of the moment image gives the affine vectors in L; for `c=1`, a zero rank increment permits solving for `x in K_A`, `y in K_B`, `z in E_3` with `x+y+z=t-t_q 1`, while a nonzero increment supplies a separating `w in L^perp`.

## 5. Formation and complexity boundary

The four circuit matrices have polynomial dimensions. `H_A,H_B` have `h+2` vertices; `H_G` has `h+|I_3|+2`; and `H_Delta` has `h+|I_3|+4`. Each has at most `|A|+|B|+2h` triple columns, each with exactly three nonzero entries, and every entry is a difference of two coordinates from `{t_1,...,t_h,0,1}`. Their sparse descriptions have `O((h+|A|+|B|)log h)` bits, apart from the input graph encoding, and are formed by neighbourhood set operations.

The three-exception field is exactly `K=Q(t_1,...,t_h)`; no numerical specialization or extension field is used, and the anchor coordinates are rational constants 0 and 1. The ranks `r_A,r_B` are ordinary generic one-dimensional affine-rigidity ranks and are computable in deterministic polynomial bit time by the `(1,2)`-sparsity matroid rank oracle. For a candidate edge set `F`, sparsity is checked by minimizing `|X|-2-i_F(X)` over vertex sets containing each edge; this is forced-element submodular minimization. A greedy basis uses polynomially many such calls. The joint matrices for `r_G,r_Delta` have coordinate coincidences: A/B copies of `i in I_3` share `t_i`, and the two anchor pairs in `H_Delta` also share 0 and 1. Replacing these shared coordinates by independent indeterminates changes the represented matrices; the generic `(1,2)`-sparsity theorem does not apply automatically.

More precisely, if `kappa(w)` labels the coordinate class of each non-anchor vertex and `tau_w=t_{kappa(w)}`, then every circuit column satisfies

`c_{abc}=tau_b(e_a-e_c)+tau_c(e_b-e_a)+tau_a(e_c-e_b)`.

Grouping terms by coordinate class gives an affine matrix pencil

`C_H(t)=C_0+sum_{i=1}^h t_i M_i`,

with integer coefficient matrices and total sparse encoding `O(|E(H)|log |W(H)|)`. Repeated-coordinate copies are distinct rows but share the same pencil variable. Thus `r_G,r_Delta` are generic ranks of a structured affine matrix space over `Q(t_1,...,t_h)`. This is a more precise description of the residual oracle; no equivalence with unrestricted affine matrix-space rank or hardness reduction is claimed.

### Theorem 5.1 — coordinate-class defect decomposition

Suppose each coordinate class has one or two vertices, and every triple uses three distinct classes. Collapse each class to one vertex, obtaining the generic affine-circuit matrix `Cbar`; let `d` be the number of duplicated classes and `R` record, for each edge column, its coefficients on the second copies. Choose a column basis `B` of `Cbar`, let `F` be the remaining columns, and write `Cbar_F=Cbar_B Lambda`. Then

`rank(C_H)=rank(Cbar)+rank(R_F-R_B Lambda)`.

**Proof.** Let `P` sum coordinates within each class, let `S` put each class sum on a chosen representative, and let `D` have columns `e_second-e_representative`. Every row vector decomposes uniquely as `x=S(Px)+D(Qx)`, where Q reads the second-copy coordinates. Thus the original circuit matrix is row-equivalent to `[Cbar;R]`. On `ker(Cbar)`, the coefficients of the basis columns are `-Lambda` times the coefficients of the nonbasis columns, so the induced lower block is exactly `R_F-R_B Lambda`. Rank-nullity for the stacked map proves the identity. QED.

The generic collapsed rank is deterministically computable by the `(1,2)`-sparsity matroid. To form `Lambda` without symbolic pivot search, use `G=Cbar_B^t Cbar_B`; it is invertible over the rational-function field because it is positive definite at some real specialization preserving the basis. Hence `Lambda=G^{-1}Cbar_B^t Cbar_F`. Clearing `det G` gives a `d x (m-r_0)` polynomial matrix of degree at most `2r_0+1`, where `r_0=rank(Cbar)`. Its expanded coefficient height has `O(r_0 log(r_0+g+m))` bits, but its monomial count may be exponential. A kernel vector of the defect matrix lifts to an original stress by setting the basis-column coefficients to `-Lambda` times its nonbasis coefficients.

For `H_G`, `d=|I_3|`; for `H_Delta`, `d=|I_3|+2`. In the `h=7` example, collapsing `1_A,1_B` makes the four ordinary columns two duplicate pairs. The defect row on their two fundamental dependencies is `(t_2-t_3,t_4-t_5)`, of rank one, explaining `rank(C_G)=6+1=7`. This decomposition isolates the repeated-coordinate contribution in `d` rows. For unbounded d, the final symbolic rank remains unresolved; no deterministic polynomial-bit algorithm is claimed.

The identity `delta=2+dim(L)-rank([L | 1 | t])` remains valid if a basis of `L` is already available, but Theorem 4.1 gives a direct alternative for `c=0,1` without forming `L`. Its constraint matrix has O(h) rows and O(|A|+|B|) columns, with entries of degree at most one; the two moment rows have degree at most two. The matrices are formed from the original three-sparse circuit columns in O(h+|A|+|B|) arithmetic operations. Their exact rank increments over `Q(t)` are still symbolic-rank problems. An `s x s` minor has degree at most `s` and integer coefficient height at most `s!2^s`, hence `O(s log s)` coefficient bits; the number of possible monomials is at most `binom(h+s,s)` and may be exponential. Neither repeated-coordinate defect rank nor the moment rank increments are claimed to have deterministic polynomial-bit algorithms. The result is an explicit algebraic characterization with polynomial-size input representation, not an algorithm with a concealed field-rank oracle.

For witness recovery, bases of `K_A,K_B` and the normalized flex space of `H_G` give a basis of `R`, then of `L/E_3` and `L`. Applying `rho` and solving the orthogonal complement in `V_k` gives a basis of `S_A intersect S_B`. A vector outside the triple intersection, together with its two representations in `U_{I_1}+span(P_A)` and `U_{I_2}+span(P_B)`, witnesses failure of the coupled quotient test. For independent columns, the generic-scalar matroid-intersection trace gives a partition and a nonzero minor. All steps are exact linear algebra over `K`; Cramer's rule gives determinant-ratio coordinates, but no polynomial-bit pivot search, basis formation, or expanded witness bound is proved. The decision contract asks only for independence, and no stronger constructive-complexity claim is made.

Alternatively, a basis of `ker C_Delta` maps to a basis of `T x Aff_1(t)`; removing the two-dimensional common affine-motion factor and applying `(x,y,z)->x+y+z` recovers `L intersect Aff_1(t)`. This is constructive once the specialized kernel basis is available, but does not solve its formation cost.

### A sparse repeated-coordinate rank drop

Take `h=7`, `k=5`, `I_1=I_2={1,2,3}`, `I_3={1}`. The exceptional degrees are `4,4,6`. Put two ordinary triples `{1,2,3}`, `{1,4,5}` in `A` and two distinct ordinary groups with the same neighborhoods in `B`. Then `H_G` has common vertices `2,...,7`, copies `1_A,1_B`, anchors `u,v`, four ordinary triples

`{1_A,2,3}, {1_B,2,3}, {1_A,4,5}, {1_B,4,5}`,

and four pins `{i,u,v}` for `i in {4,5,6,7}` (the A/B pins coincide and are removed).

The ordinary four-edge subhypergraph on `{1_A,1_B,2,3,4,5}` is `(1,2)`-sparse: every four-vertex subset has at most two edges, every five-vertex subset at most two, and the full six-vertex set has four. Pins at 4 and 5 add edges within the core, but for every core subset `S`, direct inspection by `p=|S intersect {4,5}|` gives `e_ord(S)+p<=|S|`; pins at 6 and 7 each add one new vertex and one edge. Thus the full `H_G` remains `(1,2)`-sparse.

But, since `t_{1_A}=t_{1_B}=t_1`,

`c_{1_A23}-c_{1_B23}=(t_2-t_3)(e_{1_A}-e_{1_B})`,

`c_{1_A45}-c_{1_B45}=(t_4-t_5)(e_{1_A}-e_{1_B})`.

Thus the four ordinary columns have one nonzero dependence and rank exactly three. The four pins are independent; their span meets the ordinary column span trivially because rows 6,7 first force their coefficients to vanish and the two anchor rows then give a nonsingular system for pins 4,5. Hence `rank(C_G)=7`, although there are eight edges. The generic-coordinate `(1,2)`-sparsity theorem would predict rank eight; its hypothesis fails for this repeated-coordinate specialization.

This is minimal for this two-pair dependence pattern among sparse instances. The four-edge core on `{1_A,1_B,2,3,4,5}` is tight, so at most two pin edges may be supported on its four common vertices and two copies of the repeated index. If the repeated index lies in both `I_1,I_2`, it receives no pin, and at least two of the four common vertices must lie in `I_1 intersect I_2`; hence both exceptional sets have size at least three. If it lies in exactly one of `I_1,I_2`, it receives one pin, so at least three common vertices must lie in `I_1 intersect I_2`; the exceptional set not containing the repeated index then has size at least three. If it lies in neither set, its two copies receive two pins, so all four common vertices must lie in `I_1 intersect I_2`. In every case `max(|I_1|,|I_2|)>=3`. Since `|I_j|<=h-4`, this forces `h>=7`, attained here. For this example `c=4` and `delta=0`. The two-anchor matrix has eight A/B pin columns of rank six (the two anchor equations impose `sum alpha_i=sum t_i alpha_i=0`) and the ordinary four columns of rank three. Their spans intersect trivially: an intersection vector must be supported on rows 4,5, but the ordinary span has no nonzero vector supported only there. Thus `r_Delta=9=r_G+2`, as Theorem 3.2 predicts.

## 6. Four or more exceptional groups and the exact general oracle

For `s>=3` exceptional groups, write the original coefficient directions as `(1,s_j)` with independent `s_j`. Use the first two as a basis and rescale; for `j>=3` set `lambda_j=(s_j-s_1)/(s_2-s_j)`, and for each ordinary group set `u_r=(s_r-s_1)/(s_2-s_r)`. The `lambda_j` are algebraically independent over `Q(s_1,s_2)`, and the `u_r` are algebraically independent over the exceptional coefficient field

`K_exc=Q(t_1,...,t_h,s_1,s_2,lambda_3,...,lambda_s)`.

Let `xi_1=(1,0)`, `xi_2=(0,1)`, `xi_j=(1,lambda_j)`, and form

`H_* = sum_j U_{I_j} tensor xi_j` in `V_k tensor K_exc^2`,

`Q_*=(V_k tensor K_exc^2)/H_*`.

For each ordinary group let `a_r=[(p_r,0)]`, `b_r=[(0,p_r)]` in `Q_*`. Its quotient column over `K_all=K_exc(u_r:r in R_3)` is `a_r+u_r b_r`.

The exact generic-scalar rank lemma says

`rank M = dim H_* + max{|J| : choose one of a_r,b_r for each r in J, with the chosen vectors independent in Q_*}`.

**Proof.** For a selected set `J`, expand a nonzero square minor of the columns `a_r+u_rb_r` multilinearly. Its terms are indexed by subsets `B subset J` and carry distinct squarefree monomials `product_{r in B}u_r`. A nonzero minor therefore has a nonzero coefficient corresponding to an independent transversal of the pairs. Conversely, an independent transversal has a nonzero minor whose corresponding monomial cannot cancel with another subset. Maximizing over `J` gives the rank formula.

This is the intersection of the represented linear matroid on the `2|R_3|` quotient vectors with the capacity-one partition matroid. It is an exact characterization for every exceptional count. The coordinate subspaces and their sum can nevertheless be formed deterministically. For each `j`, choose `q_j=k-|I_j|` disjoint private-root sets `B_{j,a}` of size `q_j-1` and form `f_{j,a}=g_j(z) product_{beta in B_{j,a}}(z-beta)`, where `g_j=product_{i in I_j}(z-t_i)`. GM--MDS gives a basis of each `U_{I_j}`. For the full family of `Q=sum_j q_j` polynomials, the same GM--MDS criterion gives an independence test: a subfamily `S` is independent exactly when `|T|+|intersection_{f in T}Z(f)|<=k` for every nonempty `T subseteq S`. The left side is supermodular in `T`, so forced-element SFM gives a deterministic polynomial-bit independence oracle; greedy basis selection forms `U_*=sum_j U_{I_j}` in at most `O(Q^2)` forced-element SFM calls.

Let `F_*` be a coefficient matrix for a basis of `U_*`, `F_j` the explicit basis matrix for `U_{I_j}`, and `G_*=F_*^t F_*`. This Gram matrix is invertible over `Q(t)` by the real-specialization positive-definiteness argument. The exact coordinates `X_j=G_*^{-1}F_*^tF_j` give a reduced `2r_* x Q` generator matrix for `H_*`, with blocks `(X_1,0)`, `(0,X_2)`, and `(X_j,lambda_j X_j)` for `j>=3`, where `r_*=dim U_*`. Clearing `det G_*` gives a polynomial matrix of degree at most `2r_*(k-1)+1` with polynomial-size arithmetic circuits and polynomial coefficient-height bit bounds; its monomial count can be exponential. Thus the formation of every `U_{I_j}`, their bases, their common ambient sum, and a reduced explicit generator matrix for `H_*` is now charged. Selecting a basis of `H_*` still requires the generic rank of this grouped-scalar matrix; the counterexample in Section 7 rules out replacing it by a formula using only subfamily-sum dimensions.

Edmonds' algorithm makes polynomially many independence-oracle calls after a basis of `H_*` is available; witness recovery additionally needs a quotient kernel basis and a lift through `H_*`. The remaining four-or-more-exception problem is now precisely the grouped-scalar symbolic rank of the displayed reduced generator matrix and the associated quotient lifts. No hardness result or deterministic polynomial-bit algorithm for unrestricted CSP-0003 is claimed.

## 7. The withdrawn sum-rank shortcut

The original CSP-0003 statement asks for a deterministic polynomial-bit independence test for the generic Jacobian; it does not posit a subspace-polymatroid formula. A concrete intermediate simplification considered in the earlier reduction was the assertion that for arbitrary fixed subspaces `U_i` and independent generic `x_i in K^2`,

`rank((u_i)->sum_i u_i tensor x_i) = min_{J subseteq[m]} (2 dim(sum_{i in J}U_i)+sum_{i notin J}dim U_i)`.

It is false for arbitrary arrangements. Here is the explicit five-space counterexample.

Let `W=U direct_sum V` with `U=V=K^3` and bases `e_1,e_2,e_3`. Set `A_1=0 direct_sum V`, `A_2=U direct_sum 0`, and `D_1=span(e_2,e_3)`, `D_2=span(e_1,e_3)`, `D_3=span(e_1,e_2)`. For injective maps `V_i:D_i->V`, write `G_i=graph(V_i)`. In both arrangements set

`V_1 e_2=e_3, V_1 e_3=-e_2; V_2 e_1=e_3, V_2 e_3=e_1`.

For the third map use either `V_3^- e_1=e_2, V_3^- e_2=-e_1`, or `V_3^+ e_1=e_1, V_3^+ e_2=2e_1+e_2`.

Every `G_i` has dimension two and meets `A_1,A_2` trivially. Every pair of graph spaces meets trivially: the two domains meet in a coordinate line, and the images of that line are distinct. Hence graph-pair sums have dimension four, while `A_1+G_i` and `A_2+G_i` have dimension five. Any two domains span `U` and any two images span `V`, so one of `A_1,A_2` together with any two graph spaces spans `W`; also `A_1+A_2=W`.

For the triple graph sum, a relation among U-components has the form

`u_1=(0,x_2,x_3), u_2=(x_1,0,-x_3), u_3=(-x_1,-x_2,0)`.

For `V_3^-`, the remaining V-equation has matrix `[[0,1,-1],[-1,0,-1],[1,1,0]]`, a nonzero skew-symmetric matrix of rank two. For `V_3^+`, its columns are `(-1,0,1),(-2,-1,1),(-1,-1,0)`, with the middle equal to the sum of the other two, so its rank is also two. Thus `dim(G_1+G_2+G_3)=5` in both arrangements. These cases cover all indexed subfamilies, proving that every subfamily sum has the same dimension in both arrangements.

Now give `A_1,A_2,G_1,G_2,G_3` generic coefficient directions `(1,0),(0,1),(1,t_1),(1,t_2),(1,t_3)`. After eliminating the unconstrained components, the tensor kernel reduces to

`[[0,t_3,-t_2],[-t_3,0,-t_1],[t_2,t_1,0]]`

for `V_3^-`; it is nonzero skew-symmetric, hence rank two and nullity one. For `V_3^+` the matrix is

`[[-t_3,-2t_3,-t_2],[0,-t_3,-t_1],[t_2,t_1,0]]`,

whose determinant is `-t_3(t_1-t_2)^2`, nonzero. Its tensor nullity is zero. Thus all subfamily-sum dimensions agree but generic tensor rank differs.

This arbitrary-arrangement counterexample does not establish that the arrangements arise from coordinate-root spaces `U_I`; it is not a hardness reduction for CSP-0003. It does rule out the sum-rank-only shortcut and any proof that replaces the actual common-field quotient by those dimensions alone.

## 9. New structural reductions for the two remaining symbolic ranks

### 9.1 Dual affine-potential form of the coordinate-class defect

Choose a representative `rho(i)` for every coordinate class and write `y_w` for every non-representative vertex, with `y_{rho(i)}=0`. Let `P` be the set of copy-offset vectors `y` for which there are class potentials `eta_i` satisfying, for every edge `e={a,b,c}` in distinct classes `i,j,k`,

`(eta_i-y_a)(t_j-t_k)+(eta_j-y_b)(t_k-t_i)+(eta_k-y_c)(t_i-t_j)=0`.

The three adjusted values on an edge are exactly the restriction of an affine function of the class coordinate. If `Z=R_F-R_B Lambda` is the residual matrix from the coordinate-class theorem and `d` is the number of non-representative vertices, then

`rank Z = d - dim P`.

Proof: `ker(Z^t)={y:y^t R annihilates ker(Cbar)}={y:y^tR in rowspan(Cbar)}`. Writing `y^tR=eta^t Cbar` edge by edge gives the displayed three-point affine-circuit equation. Thus the dual space is exactly P. This yields primal collapsed stresses `alpha in ker(Cbar)` with nonzero copy imbalance `R alpha`, and dual copy-offset separators `y notin P` with `y^tR alpha != 0`.

The direct affine-potential system has `g+d+2m` variables (`eta`, `y`, and two affine coefficients per edge), `3m` equations, O(m) nonzeros and degree-one coefficients. Its projected dimension is the same symbolic-rank problem. Fundamental stresses from a collapsed column basis have support at most `r_0+1`; Cramer representations have polynomial degree and coefficient height, but their dense monomial expansions can be exponential.

### 9.2 Evaluation-code reduction of the multi-exception quotient

Let `Delta(z)=product_i(z-t_i)` and `E(f)=(f(t_i)/Delta'(t_i))_i`. For `k=h-2`, Lagrange interpolation gives

`E(V_k)=E_0={x in K^h: sum_i x_i=sum_i t_i x_i=0}`.

For `J_j=[h]\I_j`, the image of `U_Ij` is exactly `E_j=E_0 intersect K^{J_j}`, with dimension `|J_j|-2` because exceptional right degree is at least four. Undo the coefficient-plane normalization and use original directions `(1,s_j)`.

Construct the bipartite graph `Gamma` with left vertices `[h]`, right vertices `[s]`, and edge `(i,j)` iff `i in J_j`. Let `e=sum_j |J_j|`, so `Q=sum_j(|J_j|-2)=e-2s`. The matrix `R_Gamma` has two rows per vertex and one column per edge `(i,j)`, with blocks `(1,s_j)` at left i and `(1,t_i)` at right j. The map

`Psi: direct_sum_j E_j -> E_0 x E_0`, `(x_j) -> (sum_j x_j, sum_j s_j x_j)`

has kernel exactly `ker R_Gamma`: the two moment constraints for each `E_j` are the right-vertex equations; vanishing of the two output coordinates gives the left-vertex equations. Hence

`dim H_* = rank R_Gamma - 2s`.

Multiplying the two left rows at i by `[[0,1],[-t_i,0]]` and the two right rows at j by `diag(-s_j,1)` gives the planar rigidity matrix for points `p_i=(0,t_i)` and `q_j=(s_j,0)`. This is a sparse two-axis bipartite rigidity instance, not a generic planar framework.

For `Gamma=K_{h,s}`, the kernel is `E_h tensor E_s`, so `rank R_Gamma=2h+2s-4` and `dim H_*=2h-4`. In particular `K_{4,4}` has axis rank 12, whereas its generic planar rigidity rank is 13 by Laman's theorem. Its extra infinitesimal motion is `u(p_i)=(0,-1/t_i)`, `u(q_j)=(1/s_j,0)`. Four independent motions (two translations, rotation and this reciprocal motion) imply the necessary count `|F[X]|<=2|X|-4` for every subgraph on at least two vertices in each part. Sufficiency is not claimed.

The matrix has `2(h+s)` rows, `e` columns, four nonzero entries per column, degree one and coefficient height zero; it is formed in O(e) arithmetic operations and O(e log(h+s)) sparse bits. An r-minor has degree at most r, coefficient height at most r!, and up to `binom(h+s+r,r)` monomials. Nonzero rational specializations certify lower bounds; upper-bound certificates require a rational-function factorization whose circuit identity checking is itself a polynomial-identity problem unless expanded. Thus the grouped Plucker obstruction has been compressed to a sparse rigidity rank, not algorithmically eliminated.

### 9.3 Exact frontier

The grouped exceptional rank is polynomial-time equivalent to unrestricted CSP-0003 rank as a rank function. For any bipartite graph `G=(L,R,E)`, add `d_j=max(0,4-deg(j))` private left leaves at each right vertex and, if `|R|<4`, add `q=4-|R|` new right vertices with four private left leaves each. If `ell=sum_j d_j`, the padded graph `Gamma` has all right degrees at least four and at least four right vertices. Every added leaf edge adds exactly one Jacobian rank. The exceptional sets `I_j=[h'] minus N_Gamma(j)` then satisfy the coordinate-root hypotheses, and the grouped space obeys

`rank J_G = dim H_*^Gamma + 2|R| - ell - 2q`.

The padding adds at most `4|R|+20` vertices and `4|R|+16` edges; the `4|R|` term is necessary for isolated right vertices. Conversely, every grouped `H_*` incidence graph with `s>=4` and `|J_j|>=4` is itself a rank-two completion Jacobian instance, with `rank J_Gamma=dim H_*+2s`. These transformations are polynomial-bit and contain no rank or identity oracle. Thus rank functions are polynomial-time equivalent. The original CSP independence decision reduces in one query to the grouped-rank threshold `dim H_*^Gamma >= |E(G)|-2|R|+ell+2q`; in the reverse direction, a CSP independence oracle computes the rank on `Gamma` by greedy scanning with at most `e` queries. Hence the decision equivalence is Turing (one direction is many-one), not claimed many-one in both directions. This is not an NP-hardness or impossibility result. The copy-core theorem below extracts an exact dual collapsed-matroid contribution from the repeated-coordinate residual; its nonempty terminal core remains symbolic. No Laman shortcut or withdrawn generic tensor sum-rank formula is used. The manuscript is v0.5 WORKING_PROOF, Lean NONE, independent review NONE, prior art PARTIAL, PDF_PENDING and NOT_SUBMITTED.

For witness recovery, if `x^(j) in E_j`, put `g_j(z)=product_(i in I_j)(z-t_i)` and choose `J_j^0 subset J_j` of size `q_j=|J_j|-2`. Then

`f_j(z)=g_j(z) sum_(i in J_j^0) [x_ij Delta'(t_i)/g_j(t_i)] product_(l in J_j^0\\{i}) (z-t_l)/(t_i-t_l)`.

The remaining two coordinates follow from the two moment constraints and an invertible 2-by-2 Vandermonde matrix. The inverse interpolation circuit uses `O(h q_j)` gates and polynomial degree/height, although dense expansion may be exponential. The original unnormalized Jacobian stress is obtained by multiplying each normalized stress coefficient by `(a_i b_j)^(-1)`.

## 9.4 Nested-incidence three-exception algorithm

For three exceptional sets, assume `I_3 intersect (I_1 union I_2)=empty` and `|I_1 union I_2 union I_3|<=k=h-2`. This is stronger than merely having two common neighbours: every non-neighbour of the third exceptional vertex must be a common neighbour of the first two. Form three affine-circuit hypergraphs on `[h]` plus two anchors at 0 and 1: `H_A` has the ordinary triples A and pins `{i,u,v}` for `i notin I_1`; `H_B` analogously; `H_union` has the distinct triples in `A union B` and pins for `i notin I_1 intersect I_2` (the union of the two pin families). Let their `(1,2)`-sparsity ranks be `rho_A,rho_B,rho_union`. The normalized flex-space argument gives `dim K_A=h-rho_A`, `dim K_B=h-rho_B`, and the common flex space dimension `h-rho_union`; hence `dim(K_A+K_B)=h-rho_A-rho_B+rho_union`. Since `E_3=K^{I_3}` is support-disjoint from `K_A+K_B`, and the support of their sum omits at least two coordinates, the evaluation map `rho(x)=sum_i x_i ev_i/Delta'(t_i)` is injective on `E_3+K_A+K_B`. The annihilator identity therefore yields

`dim(S_A intersect S_B)=rho_A+rho_B-rho_union-2-|I_3|`.

Each `rho` is computable deterministically in polynomial bit time: a 3-uniform affine-circuit matrix is independent exactly on `(1,2)`-sparse edge sets; independence is tested by forced-element submodular minimization of `|X|-2-i_F(X)`, and greedy computes rank. This covers the actual `h=5` coordinate-root coupling counterexample in E3 record 0010, even though the earlier split-overlap condition fails. It does not cover arbitrary three-exception instances and necessarily has `c>=2`.

## 9.5 Previously established at-most-two-exception class

The E3-0008 theorem remains valid when one bipartition side has at most two vertices of degree greater than three and every other vertex on that side has degree at most three. With no exceptions, the degree-three vertices form the union of two copies of the neighborhood-expansion matroid `|N(S)|>=|S|+2`. With one exception `r_*`, one matroid is strengthened by `|N(r_*) union N(S)|>=|S|+deg(r_*)`. With two exceptions `r_1,r_2`, the two matroids are each strengthened by the corresponding condition `|N(r_j) union N(S)|>=|S|+deg(r_j)`. Private-root GM-MDS gives these exact quotient matroids; their independence tests are polynomially many forced-element SFM calls, and Edmonds' matroid-union algorithm decides full rank in deterministic polynomial bit time. This restricted theorem does not extend to three or more exceptional groups in general.

## 9.6 New 3-core gain theorem for the generic Jacobian

For `G=(L,R,E)`, work over `K=Q(t_i,s_j)` with all vertex coordinates algebraically independent. The stress equations are the two local moments at every vertex. Iteratively delete vertices of current degree at most two. The 2-by-d local Vandermonde matrix at a deleted vertex has full column rank, so every stress coefficient on a deleted edge is zero. Thus stress space is unchanged and

`rank J_G = |E(G) minus E(G^(3))| + rank J_(G^(3))`.

If the 3-core is cubic, order the three incident edges at each vertex and set its local stress generator to `(xi_2-xi_3, xi_3-xi_1, xi_1-xi_2)`, where `xi` is the opposite endpoint coordinate. For an oriented edge `e=uv`, define `g_uv(e)=c_(u,e)/c_(v,e)`. A global stress exists in a connected component iff the product of gains around every cycle is one. If balanced, path propagation from a root constructs a one-dimensional stress space; if unbalanced, the stress space is zero. Therefore

`rank J_G = |E(G)| - b`,

where `b` counts balanced connected components of the cubic 3-core.

The gains are quotients of irreducible differences `t_i-t_j` and `s_k-s_l`. Unique factorization reduces each cycle identity to signed multiset equality of unordered same-side vertex pairs. A spanning forest and all fundamental cycles require `O(|V||E|)` pair operations with `O(log |V|)`-bit labels/counters. Factored stress certificates use `O(|V|)` factors per edge; numerator/denominator degree is `O(|V|)`, expanded coefficient height has `O(|V|)` bits, and dense monomial count can be exponential. The algorithm never expands those polynomials.

This adds a class not covered by the E3-0008 at-most-two-exception input condition. Example: attach two private leaves to every vertex of the cube graph `Q_3`. The original graph has four degree-five vertices on each side, while its 3-core is `Q_3`. The square `000-001-011-010-000` has mismatched right-coordinate pair factors `(s_010-s_100)(s_001-s_111)` and `(s_010-s_111)(s_001-s_100)`, so its gain is unbalanced. The 28-edge graph is independent. For a grouped exceptional incidence graph `Gamma` whose 3-core is cubic, the exact grouped dimension is `|E(Gamma)|-b-2|R(Gamma)|`.

## 9.7 New copy-core decomposition for the repeated-coordinate residual

Let `Cbar` be the collapsed generic affine-circuit matrix with labelled column matroid `M`, and let `R` be the block of rows for non-representative copies. Assume every triple uses three distinct coordinate classes. A non-representative copy of degree one in the current remaining hypergraph has a row with one nonzero entry, so its stress equation is `x_e=0` for its unique edge. Iteratively delete all edges incident to such copy leaves; call the removed set `E_0` and the terminal copy core `E_c`.

At one round, with current edges `F` and newly removed distinct edges `L`, the leaf-row map on `ker Cbar_F` has rank

`dim ker Cbar_F - dim ker Cbar_(F\L)`
`= |L| + r_M(F\L) - r_M(F)`
`= r_((M|F)*) (L)`.

These increments telescope to

`rank Z = r_(M*)(E_0) + rank(R_c | ker Cbar_(E_c))`,
`r_(M*)(E_0)=|E_0|+r_M(E_c)-r_M(E)`.

The collapsed matroid is the generic affine-circuit `(1,2)`-sparsity matroid, with labelled parallel edges allowed. Its rank is deterministically computable in polynomial bit time: each independence test uses at most `|F|` forced-element SFM calls for `|X|-2-i_F(X)`, and greedy rank uses `O(|F|^2)` such calls. Peeling itself is `O(|W|+|E|)`. For any removed-edge prefix `P`, the dual rank is `r_(M*)(P)=|P|-r_M(E)+r_M(E minus P)`; this gives a polynomial-bit basis selection by peeling order. The leaf rows, ordered by peeling round, are a unit lower-triangular transform of coordinate projections on `E_0`. If `E_c` is empty, `rank Z=|E|-r_M(E)` and hence `rank C=|E|`: full column independence is decided in deterministic polynomial bit time. If `E_c` is nonempty, its residual rank is still symbolic. This does not resolve the general repeated-coordinate defect.

The minimum nontrivial example has two triples `e_1={1_a,2,3}`, `e_2={1_b,2,3}` with `1_a,1_b` copies of class 1. The collapsed columns are identical, so `r_M(E)=1`; the copy `1_b` is a leaf, `E_0={e_2}`, `E_c={e_1}`, and `r_(M*)(E_0)=1+1-1=1`. The original two-column circuit matrix is full rank two. One edge cannot exhibit a nonzero collapsed stress, so this is edge-minimal.

## 9.8 v0.9 multiplicity-two saturation for the BCDZ potential

The v0.8 line and two-block theorems admit a new extension that is independent of the three-exception moment oracle. Let the distinct supports of size at least four be `S_a`, and assume every such support occurs with multiplicity `mu_a>=2`. All remaining supports have size at most three. Set

`V_a=C_col intersect K^(S_a)`,

`V_*=sum_a V_a`,

`N=M/V_*`,

`kappa=sum_a mu_a dim(V_a)-2dim(V_*)`,

where `M` is the affine-circuit matroid on the labelled triple-support columns `J_3`. Then

`Phi(E)=kappa+|J_3|-r_(N union N)(J_3)`,

`r_P(E)=r_BR(E)=|E|-Phi(E)`.

For the potential, adding `V_a` to a candidate `U` raises the objective by at least `(mu_a-2)dim(V_a/(U intersect V_a))`, so an optimum contains `V_*`. It can then be reduced to `V_*+span{v_j:j in I}` without losing any term, and its residual objective is `kappa+|I|-2r_N(I)`. Edmonds' union min-max identity gives the formula.

For the completion stress map, two generic coefficient directions from every repeated support class span the coefficient plane. The exceptional image is therefore exactly `V_* direct sum V_*`, and its kernel dimension is `kappa`. Modulo that image, every triple column has the form `(v_j mod V_*,s_j(v_j mod V_*))`, whose generic column matroid is `N union N`. The two stress nullities add.

The contraction is deterministic. Anchor each `S_a` at two coordinates and form its `|S_a|-2` labelled circuit triples. Greedy `(1,2)`-sparsity extraction gives a basis `B_*` of `V_*`; then `r_N(I)=r_Mhat(B_* union I)-|B_*|`. With `e=|E|`, `L=m+n+e`, `b=sum_a(|S_a|-2)` and `q=|J_3|`, the total conservative cost is `O(L log L+(b+q^3)(m^2+b+q))` word operations, including deterministic support canonicalization and grouping. The algorithm uses only incidence labels and `O(log L)`-bit integer counters.

Multiplicity one is a real boundary to this proof. At `m=6,n=3`, the singleton supports `1234`, `1256`, `3456` have pairwise-disjoint two-dimensional sections that span `C_col`. Their exceptional graph image has dimension six rather than eight, although the actual map is injective and `Phi=0`. Thus this is a falsifier of singleton coefficient-plane saturation, not of potential/completion equality. Version 0.10 below handles up to two singleton types after the repeated background is contracted.

## 9.9 v0.10 mixed repeated and singleton sections

Let repeated exceptional support types have sections `V_a` and multiplicities `mu_a>=2`. Allow at most two further exceptional supports occurring once, with sections `W_1,W_2`. Put

`V_R=sum_a V_a`,

`kappa_R=sum_a mu_a dim(V_a)-2dim(V_R)`,

`c_b=dim(W_b intersect V_R)`,

`P_b=M/(V_R+W_b)`.

Then the exact potential and completion formula is

`Phi(E)=kappa_R+c_1+c_2+|J_3|-r_(P_1 union P_2)(J_3)`,

`r_P(E)=r_BR(E)=|E|-Phi(E)`.

The repeated saturation step forces `V_R` into a potential maximizer and gives the constant `kappa_R`. In the quotient `C_col/V_R`, one has

`dim(U intersect W_b)=c_b+dim((U/V_R) intersect ((W_b+V_R)/V_R))`,

so the residual potential is exactly the v0.8 two-block theorem. On the completion side, the repeated image is `V_R direct sum V_R`; each singleton contributes kernel dimension `c_b`, and the two quotient graph subspaces are injective. Quotienting by them leaves the union of the two contractions `P_1,P_2`.

Formation is deterministic. A greedy `(1,2)`-sparse basis `B_R` represents `V_R`. Extending it by the anchor basis of `W_b` gives a basis `B_b` of `V_R+W_b`, and

`c_b=dim W_b+|B_R|-|B_b|`,

`r_(P_b)(I)=r_Mhat(B_b union I)-|B_b|`.

For `e=|E|`, `L=m+n+e`, total distinct-support anchor count `b`, and `q=|J_3|`, the complete cost is

`O(L log L+(b+q^3)(m^2+b+q))`

word operations and polynomial space. The historical `h=5` actual-coordinate coupling example is now in this family: two exceptional columns share a support, the third is singleton, and the two residual columns are line sections.

For three singleton sections `A_1,A_2,A_3`, the exact pure potential identity is

`max_U[-2dim U+sum_i dim(U intersect A_i)]`

`=dim(A_1 intersect A_2 intersect A_3)`.

The three-direction exceptional graph map has the same kernel. Therefore three singleton exceptional columns with no support-three residual have an exact triple-intersection deficiency. More generally, if a formed subspace `U` attains equality and contains every residual line vector, the restricted graph image is `U direct sum U`, so every such line is absorbed and adds one stress dimension. Common-core and full-axis incidence criteria follow. Version 0.11 below performs pair saturation; v0.12 resolves arbitrary one-dimensional owner colours and replaces the remaining mixed boundary by the higher-dimensional saturation defect or the explicit non-distributive overlap quotient.

## 9.10 v0.11 pair saturation and coloured coordinate-root core

Let `I_1,...,I_s` be the non-neighbour sets of any number of exceptional columns, repeated supports included, and assume

`|union_i I_i|<=h-2`.

Set

`Omega=intersection_(i<j)(I_i union I_j)`,

`A_i=Omega\I_i`,

`B=intersection_i I_i`.

The evaluation functionals on the global union are independent. Therefore

`sum_(i<j) U_(I_i union I_j)=U_Omega`.

Adding a pair intersection to a potential candidate costs twice its new dimension and increases two exceptional intersection terms by at least the same total, so a maximizer may be chosen to contain `U_Omega`. Every pair has two distinct coefficient directions, hence the exceptional graph image contains `U_Omega direct sum U_Omega`.

Evaluation on `Omega` identifies the quotient with `K^Omega`. The image of `U_(I_i)` is the coordinate subspace `K^(A_i)`. The owner sets `A_i` are pairwise disjoint; a coordinate in `B` is owned by none. Put

`c_i=h-2-|I_i union Omega|`,

`kappa_Omega=sum_i c_i-2(h-2-|Omega|)`.

For a residual triple column `r`, let `x_r` be its restricted affine-circuit vector and `u_r` its independent right scalar. The exact quotient column has

- two rows `(x_r(a),u_r x_r(a))` at `a in B`;
- one row `(u_r-s_i)x_r(a)` at `a in A_i`.

If the resulting matrix is `C_chi`, then

`nullity_BR(E)=kappa_Omega+|J_3|-rank C_chi`.

The residual BCDZ potential is

`max_U[-2dim U+sum_i dim(U intersect K^(A_i))+|{r:x_r in U}|]`.

Thus a strict gap between the coloured matrix nullity and this explicit potential is exactly a generic-code counterexample to the specific BCDZ equality on this family.

The coloured columns have the port form `a_r+u_r b_r`, so their generic rank is linear-matroid intersection with the capacity-one partition on `{a_r,b_r}`. This identifies the exact residual representation; the unresolved part is the port-matroid independence oracle when three or more owner colours survive.

If at most two owner sets are nonempty, use their coefficient directions as a basis. The matrix becomes

`[X_(R_1);X_(R_2)D_z]`,

where both blocks retain the uncovered coordinates `B` and each owner block occurs in one of them. Hence

`Phi(E)=kappa_Omega+|J_3|-r_(M_(R_1) union M_(R_2))(J_3)`

`=|E|-r_BR(E)`.

Each `M_R` is the affine-circuit matroid contracted by the coordinate section supported outside `R`. An anchor-triple basis implements this contraction through the ordinary `(1,2)`-sparsity oracle. With `s` exceptional columns, `q=|J_3|`, `e=|E|`, `L=h+n+e` and total contraction-basis size `b`, the conservative complete cost is

`O(hs+L log L+(b+q^3)(h^2+b+q))`

word operations and polynomial space. This applies to arbitrarily many exceptional columns, including four or more singleton types. If `Omega` is empty, the exceptional columns saturate the whole coefficient plane and every residual line is absorbed.

Three owner colours cannot be forgotten. At `h=6`, take exceptional supports

`1456, 2456, 3456`

and residual triples

`123, 124, 134, 234`.

Then `Omega={1,2,3}`, each owner block is one coordinate and `kappa_Omega=1`. The four uncoloured restricted circuits form `U_(2,4)`, whose two-fold union has rank four. The actual coloured quotient has rank three: the minor on `124,134,234` is the nonzero product recorded in the manuscript. Therefore the total stress nullity is two and the Jacobian rank is 22.

The BCDZ residual potential is also one, attained at the full `K^3`, so the total deficiency is two. This is an actual coordinate-root falsifier of uncoloured matroid union, not one of the inherited abstract tensor counterexamples and not a `P!=BR` certificate.

Version 0.12 resolves arbitrary numbers of one-dimensional owner colours and identifies the exact saturation defect for higher-dimensional owner blocks. Outside the union-size hypothesis, evaluation no longer supplies a coordinate basis; the next section gives the replacement quotient.

## 9.11 v0.12 saturation defect and non-distributive overlap

Retain the v0.11 quotient

`Q=K^B direct_sum direct_sum_i E_i`,

`H_chi=direct_sum_i E_i tensor (1,s_i)`.

For `W<=Q`, put

`delta(W)=dim((W tensor K^2) intersect H_chi)`,

`sigma(W)=max_(U>=W)[sum_i dim(U intersect E_i)-2(dim U-dim W)]`.

If `W_T` is the span of residual lines indexed by `T`, then

`q-rank C_chi=max_T[|T|-2dim W_T+delta(W_T)]`,

`Phi_chi=max_T[|T|-2dim W_T+sigma(W_T)]`.

Let `theta_W:direct_sum_i E_i -> (Q/W) tensor K^2` be the owner graph map, `K_W=ker theta_W`, and `D_U=direct_sum_i(U intersect E_i)`. For every `U>=W`,

`delta(W)-[sum_i dim(U intersect E_i)-2(dim U-dim W)]`

is exactly

`codim_(K_W)(K_W intersect D_U)`

plus

`codim_((U/W) tensor K^2)(im theta_(W,U))`.

Thus a residual span has zero defect exactly when one subspace captures the whole port kernel and fills the quotient coefficient square. The instance satisfies the specific BCDZ equality exactly when at least one completion-nullity-maximizing residual subset has such a witness. Strict inequality on every completion maximizer would be a generic-code nonrepresentability certificate for the specific potential.

If every nonempty owner block has size one, adjoin its coordinate vector `e_i` to the residual affine-circuit family and let `M^+` be the resulting matroid on `G=J_3 disjoint_union O`. Then, for any number of colours,

`Phi(E)=kappa_Omega+|G|-r_(M^+ union M^+)(G)`

`=|E|-r_BR(E)`.

Choose two global common-neighbour anchors `p,q`. The pair-saturated space is represented by anchor triples `{p,q,a}` on `[h]\Omega`, and owner `i` by `{p,q,a_i}`. Hence `M^+` is an ordinary affine-circuit contraction, tested by `(1,2)`-sparsity. With `g=|G|`, `b=max(0,h-|Omega|-2)`, `e=|E|` and `L=h+n+e`, the complete cost is

`O(hs+L log L+(b+g^3)(h^2+b+g))`

word operations and polynomial space. This theorem handles arbitrary colours, repeated supports, labelled parallel residuals and arbitrary circuit dependencies. It subsumes the v0.11 three-colour calibration.

For arbitrary exceptional supports, let `Bcal` be the distinct pair-support intersections `T_i intersect T_j` of size at least three and let `S` be the sum of their coordinate sections. Let `rho:K^h->V_(h-2)^*` be scaled evaluation with affine kernel and define

`P_Bcal={y:y restricted to every C in Bcal is affine in t}`.

Then

`S^perp=rho(P_Bcal)`,

`dim S=h-dim P_Bcal`.

Adding exceptional type `i` adds the condition that `y|_(T_i)` be affine. Therefore, for `E_i=(U_(I_i)+S)/S`,

`dim sum_(i in J) E_i`

`=dim P_Bcal-dim P_(Bcal union {T_i:i in J})`.

Anchor triples and the affine-circuit sparsity matroid form this complete subfamily-sum rank function deterministically. Equivalently, one affine parameter pair per pair-overlap block, with equality constraints at shared coordinates, gives a sparse direction-network presentation of `P_Bcal`.

The minimum non-distributive coordinate-root obstruction has

`h=6`,

`T_1=1234, T_2=1235, T_3=1456`.

Only the pair block `123` is nonzero, so its saturation space has dimension one. The v0.11 coordinate set would be `{6}` and would incorrectly predict dimension three. In the quotient by the actual pair line, the exceptional images have dimensions `1,1,2`, every pair intersects trivially, but their sum has dimension three. Thus a genuine one-dimensional three-way relation survives after all original pair intersections are removed. This is a registered coordinate-root incidence, not an abstract tensor arrangement.

## 9.12 v0.13 capacity forests and iterated pair closure

For the high-common-neighbour coloured quotient, form the bipartite support graph between residual columns and coordinates in `Omega`. Owner coordinates have capacity one and uncovered coordinates in `B` have capacity two. Let `nu_gamma` be the maximum capacitated matching size. If the support graph is a forest, or a maximum matching has acyclic selected support, then

`rank C_chi=nu_gamma`,

`Phi_chi=q-nu_gamma=max_F(|F|-gamma(N(F)))`.

The rank upper bound follows because every determinant term assigns each column to one nonzero row and hence gives a capacitated matching. For the lower bound, choose rows from a maximum matching and eliminate forest leaves. At a capacity-two coordinate carrying a leaf column `r`, replace `row_2` by `row_2-u_r row_1`; column `r` becomes a pivot and every remaining incident entry becomes `(u_f-u_r)x_f(a)`, a nonzero polynomial. The Hall-deficient set gives the matching potential value through the coordinate space `K^(N(F))`. Therefore the potential and completion deficiencies coincide.

The graph has at most `3q` edges. Cloning every capacity-two coordinate gives an ordinary matching problem with complete cost

`O(hs+L log L+q sqrt(q+|Omega|))`

word operations and linear auxiliary space. The matching, leaf order and Hall set are exact certificates. In the saturation-defect language of v0.12, the Hall coordinate subspace is a complete saturation witness. A strict specific-potential gap therefore requires an essential cycle in every maximum matching certificate.

An isolated cycle on owner coordinates has exactly two determinant products. If any cycle edge joins different owner colours, the products contain different factors `u_r-s_i` and the determinant is nonzero. If the cycle is monochromatic, the common coefficient factors can be removed and its rank is the ordinary affine-circuit rank. Disjoint unions of capacity forests and isolated owner cycles are therefore deterministic exact classes.

Outside the high-common-neighbour regime, write the exceptional local sections as `E_i` and define

`S_0=0`,

`S_(t+1)=sum_(i<j)((E_i+S_t) intersect (E_j+S_t))`.

This increasing sequence stabilizes at the least subspace `S_infinity` whose quotient exceptional sections are pairwise disjoint. A BCDZ-potential maximizer may be chosen to contain `S_infinity`, and the exceptional graph image contains `S_infinity direct sum S_infinity`. The first step is the piecewise-affine pair sum from v0.12; no incidence-only polynomial-bit construction of all later steps is claimed.

The need for iteration is realizable. At `h=7`, take

`I_1=56, I_2=347, I_3=123, I_4=124`.

The only original pair intersection is the line `S_1=U_1234`. Yet `U_(I_1)` and `U_(I_2)` are complementary subspaces of dimensions three and two, both disjoint from `S_1`. Consequently `(U_(I_1)+S_1) intersect (U_(I_2)+S_1)` has dimension two and contains `S_1`, leaving a new one-dimensional quotient intersection. Thus one-step pair saturation is not closed. Together with the `h=6` three-way example, the remaining non-distributive core separates re-emergent pair overlaps from genuine higher-order relations.

## 10. Verification and maturity

This is a written algebraic proof only. No Lean source or kernel receipt exists. No scripts, solvers, numerical experiments or local computation were used. Independent mathematical review, formal/model alignment review and comprehensive prior-art assessment remain pending. The result does not resolve CSP-0003.
