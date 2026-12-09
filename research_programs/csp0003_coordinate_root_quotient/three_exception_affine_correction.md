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

## 5. Formation and complexity boundary

The four circuit matrices have polynomial dimensions. `H_A,H_B` have `h+2` vertices; `H_G` has `h+|I_3|+2`; and `H_Delta` has `h+|I_3|+4`. Each has at most `|A|+|B|+2h` triple columns, each with exactly three nonzero entries, and every entry is a difference of two coordinates from `{t_1,...,t_h,0,1}`. Their sparse descriptions have `O((h+|A|+|B|)log h)` bits, apart from the input graph encoding, and are formed by neighbourhood set operations.

The three-exception field is exactly `K=Q(t_1,...,t_h)`; no numerical specialization or extension field is used, and the anchor coordinates are rational constants 0 and 1. The ranks `r_A,r_B` are ordinary generic one-dimensional affine-rigidity ranks and are computable in deterministic polynomial bit time by the `(1,2)`-sparsity matroid rank oracle. For a candidate edge set `F`, sparsity is checked by minimizing `|X|-2-i_F(X)` over vertex sets containing each edge; this is forced-element submodular minimization. A greedy basis uses polynomially many such calls. The joint matrices for `r_G,r_Delta` have coordinate coincidences: A/B copies of `i in I_3` share `t_i`, and the two anchor pairs in `H_Delta` also share 0 and 1. Replacing these shared coordinates by independent indeterminates changes the represented matrices; the generic `(1,2)`-sparsity theorem does not apply automatically.

More precisely, if `kappa(w)` labels the coordinate class of each non-anchor vertex and `tau_w=t_{kappa(w)}`, then every circuit column satisfies

`c_{abc}=tau_b(e_a-e_c)+tau_c(e_b-e_a)+tau_a(e_c-e_b)`.

Grouping terms by coordinate class gives an affine matrix pencil

`C_H(t)=C_0+sum_{i=1}^h t_i M_i`,

with integer coefficient matrices and total sparse encoding `O(|E(H)|log |W(H)|)`. Repeated-coordinate copies are distinct rows but share the same pencil variable. Thus `r_G,r_Delta` are generic ranks of a structured affine matrix space over `Q(t_1,...,t_h)`. This is a more precise description of the residual oracle; no equivalence with unrestricted affine matrix-space rank or hardness reduction is claimed.

Once a basis of `L` is formed, `delta` is a two-column membership test:

`delta=2+dim(L)-rank([L | 1 | t])`.

This is an exact identity, not a polynomial-bit bound for forming `L`. An `s x s` minor has degree at most `s` and integer coefficient height at most `s!2^s`, hence `O(s log s)` coefficient bits; the number of possible monomials is at most `binom(h+s,s)` and may be exponential. Neither repeated-coordinate rank `r_G` or `r_Delta` nor formation of `L` is claimed to have a deterministic polynomial-bit algorithm. The result is an explicit algebraic characterization with a polynomial-size input representation, not an algorithm with a concealed field-rank oracle.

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

This is the intersection of the represented linear matroid on the `2|R_3|` quotient vectors with the capacity-one partition matroid. It is an exact characterization for every exceptional count. It does not provide a deterministic polynomial-bit algorithm: the raw exceptional generator matrix has `2k` rows and `sum_j q_j` columns, where `q_j=k-|I_j|`. A canonical basis of `U_{I_j}` is `g_j,z g_j,...,z^(q_j-1)g_j`, with `g_j=product_{i in I_j}(z-t_i)`. These basis vectors have polynomial-size product circuits, but their dense coefficient vectors can have exponentially many monomials. Forming a basis of `H_*` over the common field is still required before the linear-matroid oracle can be evaluated. Edmonds' algorithm makes polynomially many oracle calls; witness recovery additionally needs a quotient kernel basis and a lift through `H_*`. Four-or-more-exception quotient formation remains open. No hardness result or deterministic polynomial-bit algorithm for unrestricted CSP-0003 is claimed.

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

## 8. Verification and maturity

This is a written algebraic proof only. No Lean source or kernel receipt exists. No scripts, solvers, numerical experiments or local computation were used. Independent mathematical review, formal/model alignment review and comprehensive prior-art assessment remain pending. The result does not resolve CSP-0003.
