# Exact Gram width on the last ideal in characteristic four

10 December 2026. **WORKING_PROOF.** Written mathematics; independent review and historical priority assessment pending.

## 1. Statement

Let R be any finite commutative chain ring of length two and characteristic four. Its maximal ideal is 2R, the residue field is F=R/2R of size 2^f, and multiplication by 2 gives a well-defined bijection F -> 2R (send a residue to twice any lift). Let A be a symmetric N-by-N matrix with all entries in 2R, and let B be its unique normalized symmetric matrix over F, A=2 lift(B). Let r=rank_F B. The minimum Gram width nu(A) is the smallest m for which A=XX^t over R, with width zero for the zero matrix.

**Theorem.** If r=0, nu(A)=0. Otherwise:
- If B is nonalternating (its diagonal is not identically zero), then nu(A)=2 ceil(r/2).
- If B is alternating, write r=2k. For f odd,

\[
\nu(A)=2k+\begin{cases}
0&k\equiv0\pmod4,\\
2&k\equiv1,2\pmod4,\\
1&k\equiv3\pmod4.
\end{cases}
\]

For f even,

\[
\nu(A)=2k+(k\bmod2).
\]

In all cases an exact minimum-width factor is formed by finite-field elimination, small explicit code generators, and ring arithmetic, in time polynomial in the matrix dimension and explicit ring-table size. No search over isometry classes, local field, compatible lift or BONG is required. The construction also works for an effective field/ring representation supporting square roots of residue units, lifts and the explicit code operations below. All formation costs must be charged in that representation; the table-model claim does not presuppose such a succinct interface.

This is a closed subfamily of the mixed-characteristic question of An--Kim--Liu--Luo [AKLL, Proposition 4.4 and Theorem 4.10]. The general four-width bound of that paper is not needed for this proof.

## 2. Reduction of the source and a residue obstruction

Because 2R is square zero, multiplication by 2 identifies the residue field (as a module) with that ideal. Congruence of B by an invertible matrix over F transports A by any invertible lift of that matrix. First split the radical of B; its zero block can be deleted and restored at no change in width. Hence assume B nonsingular of dimension r.

If X X^t=A, let P be its reduction over F and C the row span of P in F^m. Then C is totally isotropic for the standard nondegenerate symmetric dot product, because A reduces to zero. Write u=dim C. Its preimage kernel W={v in F^r:vP=0} is totally isotropic for B: for v,w in W, the lifted rows lift(v)X and lift(w)X are in 2R^m, so their scalar product is zero. But that product equals lift(v) A lift(w)^t, i.e. twice the residue pairing v B w^t, which is zero only when the pairing is zero in F. Nonsingularity gives

\[
r-u=\dim W\le\lfloor r/2\rfloor,\qquad
u\ge\lceil r/2\rceil,\qquad m\ge2u.
\tag{2.1}
\]

The final inequality uses C contained in its orthogonal complement in F^m. This proof includes nonprimitive factors and does not assume full residue rank of X.

If B is nonalternating, it is congruent over F to I_r. To see this, split any nonzero-norm line, rescale it by a square root of its norm (F is perfect), and continue. An alternating nonsingular remainder is a sum of hyperbolic planes H=[[0,1],[1,0]]. The transformation from H direct sum [1] to I_3 uses the three vectors e_1+e_3,e_2+e_3,e_1+e_2+e_3; their Gram is I_3 in characteristic two. Use the existing unit line as a donor for each such plane. The resulting basis gives I_r. Lift the basis congruence to R. Each 2I_2 is factored by the two rows (1,1),(1,-1); if r is odd the final [2] is factored by (1,1). This attains 2 ceil(r/2) and (2.1) proves minimality. The diagonalization is over the residue field only, where the donor identity is valid; it is not asserted over R.

## 3. Alternating source is equivalent to a singular-code problem

If B is alternating, reduce it to H^{perp k} over F by choosing symplectic pairs. Write E_m={p in F^m:sum p_i=0}. Every isotropic vector for the dot product lies in E_m because p.p=(sum p_i)^2. Define on E_m a quadratic form

\[
q_m(p)=\bigl(\sum_i\tilde p_i^2\bigr)/2\pmod{2R},
\]

where the tildes are any lifts in R. The sum belongs to 2R because its residue is zero. The division is the inverse of the bijection F -> 2R; it is unique as a residue, and changing a lift by an element of 2R changes its square by zero since char R=4. Direct expansion gives

\[
q_m(ap)=a^2q_m(p),\qquad
q_m(p+p')=q_m(p)+q_m(p')+p\cdot p'.
\tag{3.1}
\]

Thus its polar form is the dot product on E_m. For m>=1 the basis b_i=e_i+e_m (i<m) has q_m(b_i)=1 and b_i.b_j=1 for distinct i,j, giving

\[
q_m(\textstyle\sum_{i<m}z_i b_i)
=\sum_{i<m} z_i^2+\sum_{i<j<m}z_i z_j.
\tag{3.2}
\]

In particular it is the scalar extension of the corresponding binary quadratic form (over F_2, q_m(p)=wt(p)/2 mod 2 on even-weight vectors). No special choice of Teichmuller representatives is required.

For every factor X of 2H^k, its residue row span C is contained in E_m, and q_m vanishes on C. Indeed, the norm in R of any linear combination of X's rows equals the quadratic form of 2H^k, which is identically zero because its diagonal is zero and its off-diagonal entries are divisible by 2. By (2.1), dim C>=k.

Conversely, suppose E_m has a k-dimensional totally singular subspace C for q_m. Take a basis p_i, 1<=i<=k, and choose lifts x_i in R^m. All x_i have norm zero; the cross products x_i.x_j lie in 2R. Choose z_j in F^m with p_i.z_j=delta_ij, by surjectivity of the matrix with independent rows p_i. Set y_j=2 lift(z_j). Then x_i.y_j=2 delta_ij and y_i.y_j=0.

For each i<j let d_ij be the unique residue with x_i.x_j=2 lift(d_ij). Choose a_i in F^m so that a_i.p_j=d_ij when i<j, and a_i.p_j=0 for j<=i. All these systems have solutions because the p_j are independent. Replace x_i by x_i+2 lift(a_i). Diagonal products are unchanged, since 4=0. Cross products become 2 lift(d_ij+a_i.p_j+p_i.a_j)=0 for i<j. Products with the y_j are unchanged. Ordering the resulting x_i,y_i as symplectic pairs gives exactly the target Gram 2H^k. This is a linear correction over the residue field, not a local-field lifting argument.

We have proved the equivalence

\[
2H^k=XX^t\text{ with }m\text{ columns}
\quad\Longleftrightarrow\quad
(E_m,q_m)\text{ contains a totally singular }k\text{-space}.
\tag{3.3}
\]

The proof is valid at every width, including arbitrary nonprimitive factors on the left. It remains to evaluate the first possible width.

## 4. Singular subspaces and lower bounds

We give the elementary finite-field facts needed for minimality. If m=2k and a k-dimensional totally singular C exists, C is self-dual for the nondegenerate dot product on F^m. As C is contained in E_m, the all-ones vector belongs to C. Its q_m value is m/2 mod 2. Thus k must be even. In this even-k case the radical of the polar form on E_m is precisely the line spanned by the all-ones vector, and that line is singular. The induced form on E_m modulo that line is nondegenerate of dimension m-2. The image of C would be a singular subspace of half its dimension.

For m=2k+1, the polar form on E_m is nondegenerate of dimension 2k: the orthogonal complement of E_m in F^m is the all-ones line and, for m odd, that line is not in E_m. A k-dimensional singular space would again have half the dimension.

The binary Gauss sum is particularly simple:

\[
\sum_{p\in E_m(\mathbb F_2)}(-1)^{q_m(p)}
=\sum_{j\ {\rm even}}\binom mj(-1)^{j/2}
=\operatorname{Re}(1+i)^m.
\tag{4.1}
\]

For odd m, this is +2^k when m is 1 or 7 modulo 8, and -2^k when m is 3 or 5 modulo 8. For m divisible by 4, dividing the sum by two gives the Gauss sum of the nondegenerate quotient by the singular all-ones line; it is negative for m=4 modulo 8 and positive for m=0 modulo 8. These calculations are made over the binary field, with scalar extension justified next.

A binary nondegenerate quadratic space of even dimension splits into hyperbolic planes and at most one anisotropic plane. Here is a short proof. If the dimension is at least four and no nonzero vector is singular, choose two independent orthogonal vectors using the nondegenerate alternating polar form. Their sum would have q=1+1=0, a contradiction. Given a nonzero singular u, choose v paired to 1 with u and add q(v)u to v to make it singular; split off this hyperbolic plane and repeat. The remaining anisotropic plane, if any, is x^2+xy+y^2. The Gauss sum multiplies under orthogonal sums; a binary hyperbolic plane has sum +2 and the anisotropic plane has sum -2. This determines the last plane from the sign in (4.1).

Extend such a decomposition to F of size Q=2^f. When f is odd, the anisotropic plane remains anisotropic: a nonzero zero of x^2+xy+y^2 would give a primitive third root of unity, which cannot occur since 3 does not divide Q-1. Equivalently this plane is the norm form of the quadratic extension of F. For a nontrivial additive character chi of F, its character sum is -Q: the norm maps the nonzero elements of the quadratic extension onto F^* with Q+1 preimages each, and sum over F^* of chi is -1. The hyperbolic plane has sum +Q (sum chi(xy) over x,y). The total sum of an orthogonal sum with one anisotropic plane is therefore negative. On the other hand a singular subspace of half the dimension would be equal to its polar orthogonal complement; summing chi(q) by its additive cosets yields a positive sum, because each coset contributes zero except the subspace itself, on which q=0. Consequently a negative binary Gauss sign remains a rigorous obstruction to a half-dimensional singular subspace after extension of odd degree.

For f odd, this excludes m=2k when k is not divisible by four: k odd is excluded by the all-ones vector; k=2 modulo 4 is excluded by the negative quotient sign. It also excludes m=2k+1 when k=1 or 2 modulo 4, because m=3 or 5 modulo 8. For f even, the all-ones obstruction still excludes m=2k for k odd; no sign obstruction beyond this is needed below. Widths smaller than 2k were already excluded by (2.1).

## 5. Explicit constructions attaining the lower bounds

For f odd it suffices to construct binary singular codes and extend their bases to F. Use any number of disjoint copies of the following length-eight dimension-four code: index coordinates by all points of F_2^3, and take as rows the constant-one function and the three coordinate functions. The nonconstant rows have weight four, their pairwise overlaps have size two, and their overlap with the constant row has size four. Hence all basis rows have q_8=0 and their polar pairings vanish. They are independent (evaluate at the zero vector and the three coordinate vectors).

For k modulo four, use the appropriate additional disjoint block:
- 0: empty;
- 1: length four, one row 1111;
- 2: length six, two rows 111100 and 110011 (both weight four, overlap two);
- 3: length seven, evaluate the three coordinate functions at the seven nonzero points of F_2^3 (weight four and pairwise overlap two, independent).

Every displayed binary basis stays linearly independent over F and is totally singular by (3.1). On disjoint coordinate blocks the quadratic forms add, so these direct sums have dimension k and lengths exactly 2k+0, 2k+2, 2k+2, 2k+1 respectively. This includes the small nontrivial cases k=1,2,3.

For f even, choose omega in F satisfying omega^2+omega+1=0, possible because F contains F_4. On length four, take the two rows (1,1,1,1) and (1,omega,omega^2,0). They lie in E_4 and are independent, their pairing is zero, and each has q_4=0. For the latter use (3.2) with the first three coordinates: the sum of their squares is zero and their pairwise product sum is omega+omega^2+1=0. The all-ones row has q_4=0 by char R=4. On length three take the row (1,omega,omega^2): (3.2) gives 1+omega^2+omega=0. Use floor(k/2) disjoint length-four blocks and, when k is odd, the length-three block. This gives dimension k and length 2k+(k mod 2). The omega choice can be formed by a residue-field scan in the complete-table model.

Apply the correction in §3 to these code bases, then lift back the original congruence of B and append zero rows if needed. The lower bounds and these constructions prove the theorem. No exhaustive enumeration of matrices or codes is needed. Basis choice and dual formation are Gaussian elimination over F, costing polynomially many field operations (cubic in N+m with straightforward dense elimination); square roots over a finite perfect field can be computed by repeated squaring or by a table scan. Ring lifts, operations and output construction have polynomial cost in the explicit table representation, including O(Nm) output entries.

## 6. A separate exact observation-quotient boundary

For any finite commutative chain ring of characteristic 2^s>2 with length L and e=v_pi(2), the map from symmetric matrices A to scalar quadratic functions x -> xAx^t is *not* injective. For a symmetric difference D, evaluating at coordinate vectors and their pair sums proves

\[
xDx^t=0\text{ for all }x
\quad\Longleftrightarrow\quad
D_{ii}=0,\quad 2D_{ij}=0\quad(i<j).
\]

The converse follows by expanding the quadratic expression, without division by 2. Since ann(2)=pi^{L-e}R, the exact functional quotient of the symmetric matrix module is R^N direct sum (2R)^{N(N-1)/2}, via the diagonal coefficients and twice the off-diagonal coefficients. Its kernel has cardinality q^{e N(N-1)/2}. Neither more scalar quadratic observations nor adaptive choice of the observation vectors distinguishes matrices in one such fibre. This says nothing against the full matrix contract of CSP-0019: that contract observes more information.

For characteristic four and A=2H^k, the quadratic function vanishes identically, while the actual Gram width is at least 2k, with the exact formula above. The difference can grow without bound. At k=1 over Z/4, width four is attained and is necessary; a width-zero factor of the zero quadratic function is not a Gram factor of A.

For several scalar quadratic readers, let M_l denote their coefficient vectors in this quotient module. If a family of s shared square producers realizes all those quadratic functions with arbitrary reader-dependent weights in R, then the submodule generated by the M_l lies in the span of s producer coefficient vectors. Every submodule of an s-generated module over a finite chain ring is generated by at most s elements: pull it back to R^s, use Smith reduction on a matrix of generators of the submodule of R^s, and map the at most s generators forward. Thus s>=mu(span{M_l}), where mu is the minimum generator count. The three laws x_1^2,x_2^2,(x_1+x_2)^2 give the full R^2 direct sum 2R module in two coordinates, with mu=3 because all three cyclic summands are nonzero. They require three shared producers even though each law is a single square. In characteristic two the third law is the sum of the first two, so this lower bound drops to two. This precisely delineates the characteristic hypothesis in the familiar shared quadratic-law span argument. It does not impose a new model on the fixed Gram problem.

## 7. Context and open boundaries

The generalized Hamming weight hierarchy is not a sufficient invariant for the singular-code constraint in (3.3), even among binary self-orthogonal codes. For an explicit comparison, take the dimension-two length-eight codes C_0=span{11110000,00001111} and C_1=span{11110000,11001111}. In each case the basis has even weights and mutual dot product zero, so both codes are self-orthogonal. Their three nonzero weights are respectively 4,4,8 and 4,6,6; both have generalized weights d_1=4 and d_2=8. But q_8 vanishes on C_0, whereas q_8(11001111)=1. Consequently C_0 is admissible in the construction of §3 for 2H^2, and C_1 cannot be the residue row span of any such factor. This is a distinction between admissible residue codes, not a nonexistence claim at width eight.

San-José's recent exact projective Reed–Muller weight hierarchy computes all generalized weights using a numerical semigroup and a Hilbert-function recursion (Theorem 1.1 and §5.2 of arXiv:2612.15073v1). The counterexample above rules out using generalized weights alone as a generic substitute for the quadratic-form condition; it does not contradict the projective Reed–Muller theorem or rule out additional invariants particular to those codes. Thus the useful external mechanism here is a sharp separation of what a support-minimization oracle observes from the additional norm data that the Gram problem needs.

The result covers the entire positive-scale-only sector of length-two, characteristic-four finite chain rings, not just Z/4. It does not classify mixtures with unimodular source blocks, nor arbitrary higher lengths where the residue norm no longer captures all necessary digits. The joint-profile classifier in the companion note covers such mixtures at length two and arbitrary fixed rings with its stated parameter cost; the code characterization is a much smaller direct oracle for this sector.

[AKLL] treats the characteristic-two case and the mixed-characteristic four-width bounds; their Remark 2 supplies a useful field-level identity relating an odd identity form and hyperbolic planes. We use and attribute the elementary field-level identity, not a claim that the identity holds in characteristic four. Guo, Jiang, Liu and Wan [GJLW] study representation counts including the independent-factor bilinear equation X Y^t with prescribed ranks (Theorem 4.6 in the inspected source). A direct import into the equal-factor problem is invalid: here even the zero residue Gram requires a singular-code constraint at the next layer. Equations (3.1)--(3.3) explicitly recover the missing self-pairing information. Priority for these exact width formulas and for their construction is not established by this targeted comparison.

## References and provenance

- Junmin An, Jon-Lark Kim, Hongwei Liu and Jinquan Luo, *Minimal factorization of symmetric matrices over finite chain rings*, arXiv:2612.11326v1, Lemma 4.3, Remark 2, Proposition 4.4, Theorem 4.10, and coding-theory applications.
- Jun Guo, Wei Jiang, Junli Liu and Lingyu Wan, *Representations of bilinear forms by bilinear forms in a finite commutative ring*, arXiv:2612.09274v1, Section 4, in particular Theorem 4.6. A later indexed revision could not be retrieved at the time of this comparison.
- Rodrigo San-José, *The weight hierarchy of projective Reed–Muller codes*, arXiv:2612.15073v1 (9 December 2026), Theorem 1.1 and §5.2.
- Historical shared-quadratic-law and polarization arguments: *SharedProducers.lean* and *QuadraticProducerRank.lean* in the companion mathematical project *quadratic-producer-rank*. The real-field statements require correction when 2 is a zero divisor; §6 gives that correction.
- *An intrinsic finite-ring classifier by joint profiles and saturation*, companion working note.

AI-assisted original written derivations; no mathematical program, solver, proof assistant, compiler or experiment was executed. Independent review, broader priority investigation, and formal verification remain pending.
