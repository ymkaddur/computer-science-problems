# Gale complement transfer of tensor rank and potential

11 December 2026. Working proof; independent review and comprehensive priority assessment pending.

## 1. Complement identity

Let K be an infinite field, V a d-dimensional K-space, and U_1,...,U_n labelled subspaces. Put 0<b<n and c=n-b. For generic independent coefficient variables y_i in K^b (independent as VARIABLES, not necessarily linearly independent vectors), define

    R_b(U)=dim sum_i U_i tensor y_i,
    N_b(U)=sum_i dim U_i-R_b(U),
    P_b(U)=max_Z [sum_i dim(U_i intersect Z)-b dim Z].

For D_i=U_i^perp in V*, define R_c(D), N_c(D), P_c(D) using independently generic c-vectors. Then

    N_b(U)=dc-R_c(D)=dc-sum_i dim D_i+N_c(D),             (1)
    P_b(U)=dc-sum_i dim D_i+P_c(D),                       (2)
    N_b(U)-P_b(U)=N_c(D)-P_c(D).                         (3)

In particular equality of potential and generic tensor nullity is a complementary invariant. This is not a new claim of the known tensor/birigidity duality; the emphasis here is the explicit potential transfer and the use of complementary rank-only certificates developed below.

Proof of (1). Write Y for the b-by-n matrix with columns y_i. A tensor relation is a d-by-n matrix M whose i-th column belongs to U_i and for which MY^t=0. On the nonempty generic chart where the first b columns of Y form an invertible matrix A, write Y=[A B]. The columns of the n-by-c matrix G=[-A^{-1}B; I_c] form a basis of ker Y. Every such M is uniquely ZG^t for a d-by-c matrix Z. With g_i the transpose of the i-th row of G, the i-th column of M is Zg_i. Its membership in U_i is exactly the vanishing of the linear forms D_i tensor g_i on Z. Thus the nullity is dc minus the rank of their span.

The entries of A^{-1}B are algebraically independent over K(A): the invertible rational change of coordinates B=A(A^{-1}B) gives this directly. Independently generic n c-vectors, upon one simultaneous GL_c normalization of the last c vectors to coordinate vectors, have precisely the same generic chart. Tensor rank is invariant under that normalization. Hence the rank just obtained is R_c(D), with genuinely generic coefficient data. No Gale basis needs to be evaluated in the algorithm.

Proof of (2). For any Z<=V and W=Z^perp<=V*, use

    dim(U_i intersect Z)=dim U_i+dim Z-d+dim(D_i intersect W).

Summation, subtraction of b dim Z, and dim Z=d-dim W give

    sum_i dim(U_i intersect Z)-b dim Z
      =dc-sum_i dim D_i+sum_i dim(D_i intersect W)-c dim W.

Orthogonal complementation here is the canonical annihilator bijection, not a choice of positive definite form. Maximizing over Z is equivalent to maximizing over W. This proves (2) and (3), and also transfers a potential maximizing witness by annihilation without requiring the witness to be represented to compute its optimum value. If b>=n then the original generic coefficient vectors are independent, N=P=0 directly; the identity is only needed for 0<b<n.

## 2. A rank-only complementary coordinate oracle

Let X be a generic a-by-m matrix, V=ker X and d=m-a>=0. A column j of an observation pattern has support S_j subset [m]. Its stress section is U_j=V intersect K^{S_j}. Write M_j=[m] minus S_j for its missing rows. Under the natural duality of V, the annihilator of U_j is

    D_j=span{coordinate restriction e_i*|V : i in M_j}.

Any <=d distinct coordinate restrictions are linearly independent, since projecting the generic kernel onto those coordinates is surjective (the complementary generic submatrix has full row rank). Larger sets span V*. Consequently

    r_D(J)=dim sum_{j in J}D_j=min(d, |union_{j in J} M_j|).       (4)

This includes empty missing sets, small observed supports giving U_j=0, repeated supports, and the zero kernel. The formula is explicit: integer union cardinalities and truncation suffice. It does not evaluate X or a Gale representation.

Use any exact r-only oracle for the complementary family with coefficient dimension c=n-b. For example compute

    e_j=r_D(all)-r_D(all minus j),  k_j=r_D({j})-e_j,
    r_C(J)=r_D(J)-sum_{j in J}e_j.

The historical relation-carrier reduction replaces D_j by its intersection with the span of all other sections, preserves tensor nullity and potential, and contributes sum_j e_j to rank. If at most c of the k_j exceed one, the few-heavy Rado formula applied to r_C gives R_c(D) in deterministic polynomial bit complexity, and proves N_c(D)=P_c(D). Equations (1)–(3) give exact primal N_b(U)=P_b(U). This test is performed on the missing pattern rather than on the observed pattern.

Alternatively use the rank-only tree amalgamation theorem in the accompanying note, with (4) as its input table. If that tree certificate accepts the complement, including its zero/full arbitrary-dimensional interfaces, the same primal equality and rank algorithm follow. Either a primal or complementary certified oracle may suffice; a failure on one side is not a reason to answer negatively. This is a sufficient family of deterministic algorithms, not a characterization of all inputs accepted by either oracle.

## 3. Concrete strict gain over the original carrier threshold

Take m=11 rows numbered 0,...,10, n=4 columns, a=b=2, so d=9 and c=2. Define missing sets

    M_1={1,2,3}, M_2={4,5,6}, M_3={7,8,9}, M_4={8,9,10}.

There are 32 observations. Each original section U_j has dimension 6. Every triple of sections contains a pair with disjoint missing sets. That pair has observed-support intersection of size five and thus section intersection of dimension three. Its span has dimension 6+6-3=9=d. Hence every complementary triple spans V, so every original carrier is its entire six-dimensional section. The four heavy carriers exceed b=2. Every pair of observed supports intersects in at least five rows, so every pair intersection of sections has dimension at least three. No nontrivial partition has line interfaces across its cuts; the original single-bag few-heavy test fails. The only common observed row is row 0, so no common two-row anchor exists.

On the missing side (4) gives r_D(all)=9, r_D(all minus 1)=r_D(all minus 2)=7, and r_D(all minus 3)=r_D(all minus 4)=9. Thus (e_1,e_2,e_3,e_4)=(2,2,0,0), and carrier dimensions are (1,1,3,3). Two heavy carriers fit in c=2. In the two-slot Rado formula the light subset J is one of the subsets of {1,2}. If J is empty, the objective is 2+3+3=8. If it has one member, the objective is 1+4+4=9. If it has both, the objective is 0+5+5=10. Its minimum is 8, hence R_c(D)=4+8=12, full domain rank. Formula (1) yields N_b(U)=18-12=6, and the generic rank of the observed rank-two matrix-completion Jacobian is 32-6=26. This is the maximum possible dimension 2(m+n)-4=26. The primal potential equals 6 by (3). Every calculation is a cardinality or finite arithmetic derivation.

More generally for arbitrary m,n,a,b the certificate (4) and carrier test apply even when the observed supports have no common anchor and all their carriers are multidimensional. For variable coefficient dimension c all polynomial bit bounds are in the explicit input size including m,n; no claim is made for implicitly exponentially large row or column universes. On the subclass where union M_j has size <=d all involved coordinate functionals are jointly independent, giving the even simpler complementary rank sum_i min(c, multiplicity of missing row i). Then (1) gives nullity directly. This latter independent-coordinate computation is standard.

## 4. Falsification, scope and priority

The identities (1)–(3) concern the actual annihilator family, not a family inferred from a few matching dimensions. For general subspace arrangements, replacing an annihilator by an arbitrary subspace with the same dimension can change sums and rank. The earlier three-plane obstruction shows that even full sum-rank tables do not justify a universal generic tensor-rank formula. The complement merely gives an alternative certified side; it cannot bypass this obstruction without a new rank theorem. Likewise one must not transfer rank rather than nullity without the offset dc-sum dim D_i.

Brakensiek–Dhar–Gao–Gopi–Larson, *Rigidity matroids and linear algebraic matroids with applications to matrix completion and tensor codes*, arXiv:2405.00778v2, Theorem 1.1 and §2.3, establishes the relevant tensor/birigidity matroid duality. Its complementary kernel calculation is a direct antecedent of (1); see also its §3.1 independent-coordinate cases. The carrier and few-heavy reductions are from the prior laboratory works; the tree oracle is the companion note of this block. Equation (2), its exact gap-transfer consequence and the explicit use of the missing-side certificates are the contributions proved here, without asserting unsearched novelty or excluding prior formulations of the potential identity. No experiment or computation program was executed. The unrestricted CSP-0003 remains open in the current laboratory contract.
