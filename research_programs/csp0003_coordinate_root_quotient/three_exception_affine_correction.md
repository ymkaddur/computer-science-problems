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

Every global affine height `q_w=alpha+beta tau_w` is in the kernel. With two anchors of distinct coordinates fixed to height zero, every affine height is uniquely normalized away. Therefore normalized flex dimension is `|W|-rank(C)` when the anchors are included in `W`.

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

## 4. Boundary behavior and minimal counterexamples

Put `c=h-|I_1 union I_2 union I_3|`, the number of common neighbours of the three exceptional vertices. Since `L` is supported on this union, a vector in `L intersect Aff_1(t)` is an affine function vanishing at every coordinate outside the union. Therefore `c>=2` implies `delta=0`; for `c=1`, `delta` is 0 or 1; for `c=0`, it is 0, 1 or 2. The last two values depend on `A,B`, not just on `c`.

**Zero common neighbours.** Take `h=6`, `k=4`, `I_1={1,2}`, `I_2={3,4}`, `I_3={5,6}`. All exceptional degrees are four. If `A=B=empty`, then `L=K^6` and `delta=2`. If `A` contains one ordinary triple `e={1,2,5}` and `B=empty`, then

`K_A={x supported on {1,2} : (t_2-t_5)x_1+(t_5-t_1)x_2=0}`,

while `K_B=K^{I_2}` and `E_3=K^{I_3}`. Thus `L` is a hyperplane. Its defining functional restricts to affine vectors `x_i=f(t_i)` as

`(t_2-t_5)f(t_1)+(t_5-t_1)f(t_2)`.

For `f(z)=alpha+beta z`, the coefficient determinant is `(t_2-t_5)(t_5-t_1)(t_2-t_1)`, which is nonzero. Hence `delta=1`. The same exceptional sets therefore give `delta=2` and `delta=1` for the two choices of ordinary family, although `c=0`.

**One common neighbour.** Take `I_1={1,2}`, `I_2={3,4}`, `I_3={1,5}`. The union is `{1,2,3,4,5}`, so vertex 6 is the unique common neighbour; all exceptional degrees are four. With `A=B=empty`, `L=K^{\{1,2,3,4,5\}}`; hence `L intersect Aff_1(t)` consists of affine vectors with `f(t_6)=0`, and `delta=1`. If `A` contains the ordinary triple `e={2,3,6}` and `B=empty`, the restricted circuit equation forces `x_2=0`, so `K_A=K e_1` and `L=span{e_1,e_3,e_4,e_5}`. An affine vector in `L` must satisfy `f(t_2)=f(t_6)=0`, hence `f=0` and `delta=0`. The same exceptional sets therefore give both values 1 and 0, although `c=1`.

These examples are minimal in `h`: since `|I_j|<=h-4`, the condition `c<=1` requires `3(h-4)>=h-1`, so `h>=6`.

## 5. Formation and complexity boundary

The three circuit matrices have polynomial dimensions. `H_A,H_B` have `h+2` vertices; `H_G` has `h+|I_3|+2`. There are at most `|A|+|B|+2h` triple columns, each with exactly three nonzero entries, and every entry is a difference of two coordinates from `{t_1,...,t_h,0,1}`. Their sparse descriptions therefore have polynomial size and are formed by neighbourhood set operations.

The field is exactly `K=Q(t_1,...,t_h)`; no numerical specialization or extension field is used, and the anchors are rational constants 0 and 1. Each sparse matrix entry is one difference of two coordinate labels, so the complete matrix encoding has `O((h+|A|+|B|) log h)` bits, apart from the input graph encoding. The ranks `r_A,r_B` are ordinary generic one-dimensional affine-rigidity ranks and are computable by the `(1,2)`-sparsity matroid rank oracle. The joint matrix for `r_G` has coordinate coincidences: the A- and B-copies of `i in I_3` share `t_i`. Replacing them by independent indeterminates changes the represented matroid; the usual generic `(1,2)`-sparsity characterization does not apply to this specialization.

Once a basis of `L` is formed, `delta` is a two-column membership test:

`delta=2+dim(L)-rank([L | 1 | t])`.

This is an exact identity, not a polynomial-bit bound for forming `L`. An `s x s` minor has degree at most `s` and integer coefficient height at most `s!2^s`, hence `O(s log s)` coefficient bits; its dense expansion may nevertheless contain exponentially many monomials. Neither the repeated-coordinate rank `r_G` nor formation of `L` is claimed to have a deterministic polynomial-bit algorithm. The result is an explicit algebraic characterization with a polynomial-size input representation, not an algorithm with a concealed field-rank oracle.

For witness recovery, bases of `K_A,K_B` and the normalized flex space of `H_G` give a basis of `R`, then of `L/E_3` and `L`. Applying `rho` and solving the orthogonal complement in `V_k` gives a basis of `S_A intersect S_B`. A vector outside the triple intersection, together with its two representations in `U_{I_1}+span(P_A)` and `U_{I_2}+span(P_B)`, witnesses failure of the coupled quotient test. For independent columns, the generic-scalar matroid-intersection trace gives a partition and a nonzero minor. All steps are exact linear algebra over `K`; Cramer's rule gives determinant-ratio coordinates, but no polynomial-bit pivot search, basis formation, or expanded witness bound is proved. The decision contract asks only for independence, and no stronger constructive-complexity claim is made.

## 6. Four or more exceptional groups

For any number of exceptional groups, the generic-scalar lemma still gives an exact matroid-intersection rank in the quotient by their full exceptional span. The present three-exception construction does not give a multiway gluing theorem for four or more exceptional groups. Their joint quotient oracle remains open. No hardness result or deterministic polynomial-bit algorithm for unrestricted CSP-0003 is claimed.

## 7. Verification and maturity

This is a written algebraic proof only. No Lean source or kernel receipt exists. No scripts, solvers, numerical experiments or local computation were used. Independent mathematical review, formal/model alignment review and comprehensive prior-art assessment remain pending. The result does not resolve CSP-0003.
