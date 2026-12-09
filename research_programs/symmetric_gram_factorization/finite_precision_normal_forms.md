# Finite-precision normal forms: elimination, counting, and local Gram isometries

9 December 2026. **Provisional mathematical proof.** Independent mathematical review, priority comparison and full formal verification remain pending. The theorem below gives a local, exact reduction for singular as well as nonsingular polynomial congruences. It separates the discovery of a suitable residue class from all subsequent nonlinear lifting within that class.

## 1. Exact elimination of every nonsingular Jacobian direction

Let O be a discrete valuation ring with uniformizer pi and finite residue field of order q. The finite-level statements do not require completeness; for the inverse-limit statements take O complete. Let f:O^n -> O^p be a polynomial map with integral coefficients, x in O^n, and J its Jacobian at x. Suppose J has rank k over the fraction field. Fix invertible integral Smith-coordinate matrices U,V such that

    U J V = diag(pi^a_1,...,pi^a_k,0),

as a rectangular p by n matrix, with 0<=a_1<=...<=a_k. Unit factors can be absorbed in U. Put alpha=a_k if k>0 and alpha=0 if k=0. Fix M>alpha and a target precision L>M. Write d=L-M and t=max(0,d-M).

**Theorem 1 (local elimination with exact multiplicities).** Consider the finite solutions

    y = x mod pi^M,     f(y) = b mod pi^L.

If b-f(x) is not divisible coordinatewise by pi^M, there are no solutions. Otherwise put c=U(b-f(x))/pi^M modulo pi^d. A single compatible change of coordinates on the normalized displacement u=V^(-1)(y-x)/pi^M has the following properties.

1. For i<=k the constraints become pi^a_i z_i=c_i modulo pi^d, with each z_i independent of all the others.
2. If d<=M, the remaining p-k constraints are simply c_i=0 modulo pi^d. There is no nonlinear residual problem.
3. If d>M, the remaining c_i must be divisible by pi^M. The active coordinates z_1,...,z_k are already determined modulo pi^t by their linear equations. The remaining nonlinear congruences have exactly n-k free coordinates at precision t=L-2M. Their coefficients are evaluated by the same inverse coordinate map at precision t. The reduction does not need to form an expanded polynomial inverse.

In either case, after the active linear equations and the necessary zero/divisibility conditions have passed, the number of original solutions is

    q^(sum_{i<=k} min(a_i,d) + (n-k) min(M,d)) * N_res.        (1)

Here N_res is the number of solutions of the residual equations in the n-k coordinates modulo pi^t; at t=0 it is one, provided the zero conditions in item 2 pass. Empty coordinates have their usual unique empty assignment. If any preliminary condition fails the count is zero. Every residual solution gives an explicit original witness by the inverse coordinate map and arbitrary admissible high digits. In particular, if k=p, no residual constraints remain at any precision, and the count (when feasible) simplifies to

    q^((n-p)d + sum_{i=1}^p min(a_i,d)).                      (2)

The requirement M>alpha is sufficient, not claimed necessary for each individual polynomial. The residual problem when k<p is not asserted to be easy.

**Proof.** By expanding integral monomials at x,

    U(f(x+pi^M V u)-f(x))/pi^M = D u + pi^M R(u),            (3)

where D=UJV and R is an integral polynomial vector. This is a formal coefficient identity: the constant term cancels, the linear terms give J, and every remaining monomial has at least two displacement factors before division. It remains valid in positive characteristic and uses no division by factorials.

Define a polynomial map Phi on O^n by

    Phi_i(u) = u_i + pi^(M-a_i) R_i(u)     (i<=k),
    Phi_i(u) = u_i                       (i>k).

Every integral polynomial preserves congruences. Thus g=Phi-id satisfies

    u = v mod pi^j  implies  g(u)=g(v) mod pi^(j+M-alpha)

for all j>=0. For k=0 take g=0. On any finite quotient modulo pi^s, the map Phi is bijective: for given z iterate u_0=z and u_(j+1)=z-g(u_j). The first two iterates agree modulo pi^(M-alpha), and each step improves the agreement of consecutive iterates by at least M-alpha>=1. After at most ceil(s/(M-alpha)) iterations the next iterate is equal to the current one modulo pi^s, giving a preimage. Any two preimages agree modulo pi^0, and their fixed-point equation improves that agreement until they coincide modulo pi^s. Hence the inverse is unique. The bijections commute with reductions by uniqueness. On a complete O their inverse limit gives a bijection on O^n, preserving all congruences in both directions. No inverse power series is needed.

Substituting z=Phi(u) into (3), its first k coordinates are exactly pi^a_i z_i, and its remaining coordinates are pi^M R_i(Phi^(-1)(z)). This proves item 1. If d<=M the latter expression vanishes modulo pi^d. Each active equation is solvable precisely when c_i is divisible by pi^min(a_i,d), and if so has q^min(a_i,d) choices modulo pi^d. The other n-k coordinates are free, proving (1) at t=0.

If d>M, then d-a_i>t for every active index. The active equations fix the first k coordinates modulo pi^(d-a_i), so they fix them modulo pi^t. After division by pi^M the residual equations are at precision t; the inverse Phi^(-1) preserves congruences and therefore depends only on z modulo pi^t. Consequently the unfixed high digits of all active coordinates have no effect on any residual equation. Each fixed residual vector in the n-k other coordinates admits q^((n-k)(d-t)) lifts to precision d. The active high-digit multiplicity is q^sum a_i. These choices are independent and Phi is a bijection modulo pi^d. This proves (1), including its witness assertion. For k=p there are no residual equations, so the n-p coordinates contribute q^((n-p)t) possible residual values and (2) follows. End proof.

In particular this eliminates k nonlinear unknowns even when the map is not locally surjective. No independent lifting of overlapping target coordinates is assumed. The residual equations are in the common transformed coordinates and still retain their entire joint dependence.

## 2. Algorithmic contract and formation cost

A Smith calculation on the actual Jacobian, not an abstract rank bound, supplies U,V and the exponents. A sufficient certificate consists of U,V, their integral inverses, and the diagonal identity. For explicitly supplied integral polynomial data and a fixed effective DVR presentation, all truncated operations below use polynomial bit arithmetic in the actual dimensions, precision and input description. The rank over the fraction field and its exponents must be supplied or formed: a numerical finite-precision matrix alone does not distinguish an identically zero Smith entry from an entry of higher valuation. For Theorem 1 a certified exact rank and sufficient precision to determine its nonzero exponents are required. If a Jacobian is only specified modulo pi^d and d<=M, ordinary truncated Smith data suffice for the direct linear case, irrespective of its exact rank.

The normalized remainder need not be expanded after the change of variables. To evaluate R(u) modulo pi^s evaluate f(x+pi^M V u), subtract its constant and linear parts, and divide exactly by pi^(2M), after applying U. Input coefficients and intermediate calculations must be known to precision at least s+2M (or that much precision must be supplied). The number of evaluations per inverse call is at most ceil(s/(M-alpha))+1; finite output is represented in the original coordinates and is charged. With an explicit polynomial or arithmetic-circuit encoding, each evaluation uses modular operations at the stated precision, not an enumeration of its possible values. Exact derivative formation uses formal differentiation (or circuit automatic differentiation). Any cost of obtaining the required high-precision input and verifying an exact Jacobian rank, as opposed to a supplied field presentation with exact algebraic elements, remains part of the input contract.

In the full-row-rank regime this is a deterministic polynomial-bit witness and counting procedure, given the certified local Smith data. Formula (1) gives a reduced *oracle contract* in the singular regime: the residual must still be solved or counted. For example f(u)=u^2 at zero has k=0 and the residual is again a square equation. This prevents a false extension of smooth local inversion to arbitrary singular systems.

The strict inequality M>alpha cannot be weakened uniformly. Over the dyadic integers, f(y)=y^2 at x=1 has alpha=1. At M=1 all odd squares are 1 modulo eight, while the linear image predicts the residue 5. The nonlinear remainder is then not a strictly contracting perturbation in the active coordinate. This is an actual finite-ring obstruction rather than a numerical precision issue.

## 3. Gram equations: no derivative matrix formation

Let O now have fraction field of characteristic different from two, put e=v_pi(2), and let T be an integral symmetric m by m matrix. For X in Mat_(r,m)(O) consider

    f(X)=X T X^t.

Identify the symmetric output with its r(r+1)/2 upper-triangular entries. Put H=T X^t. The differential at X is the linear map

    D_X(Y)=Y H + H^t Y^t.

Let the nonzero Smith exponents of H be s_1<=...<=s_h (h<=min(m,r)). Put s_i=infinity for h<i<=r. Choose P in GL_m(O), Q in GL_r(O) with P H Q equal to the rectangular diagonal with entries pi^s_i for i<=h. If B is a target symmetric tangent matrix, let B'=Q^t B Q and put Z=Q^t Y P^(-1). Then the tangent equation becomes

    Z (P H Q) + (P H Q)^t Z^t = B'.                         (4)

For diagonal coordinate i the equation is 2 pi^s_i Z_ii=B'_{ii} if i<=h and zero otherwise. For an off-diagonal pair i<j it is

    pi^s_j Z_ij + pi^s_i Z_ji = B'_{ij},

where an absent or infinite-index term is zero. Every equation uses variables disjoint from all other equations (unused rectangular coordinates are free). Thus, as an unordered list, the finite Smith valuations of the Gram differential are

    s_i+e                        (i<=h),
    min(s_i,s_j)                 (1<=i<j<=r, i<=h).         (5)

The remaining (r-h)(r-h+1)/2 output coordinates have zero derivative. For each nonzero pair equation a unit triangular column operation turns the pair into one scalar pivot and one free coordinate; the diagonals are already scalar pivots after removing the unit part of 2. This explicitly supplies Smith-coordinate transformations for Theorem 1 without building or reducing an rm-column Jacobian.

Write gamma_ij for these valuations on all upper-triangular coordinates, using infinity for zero pivots. For every d>=1 the linear congruence (4) modulo pi^d is solvable exactly when every B'_{ij} is divisible by pi^min(d,gamma_ij) (with min(d,infinity)=d). In that event its number of solutions is

    q^(d r m - sum_{i<=j} max(0,d-gamma_ij)),                 (6)

where max(0,d-infinity)=0. This follows directly by counting fibers of each disjoint scalar equation: its image has order q^max(0,d-gamma_ij), and every attained value has equally many preimages.

**Corollary 2 (all sufficiently deep extensions of a given factor).** Suppose T X^t has full column rank r over the fraction field, but allow arbitrary singularity modulo pi. Put a=s_r. If M>a+e, the number of Y modulo pi^L with Y=X modulo pi^M and Y T Y^t=A modulo pi^L is given by (6) with d=L-M, provided A-X T X^t is divisible by pi^M and the transformed target B' from B=(A-X T X^t)/pi^M passes the divisibility test. Otherwise the count is zero. Each solution has an explicit local construction via the scalar equations and the inverse map in Theorem 1. The proof uses (5), which identifies a+e as the largest derivative exponent, followed by (2). It needs no enumeration of lifts and no separate lifting decisions at later precisions.

For arbitrary h, the same count (6) is valid on every short window L<=2M: the quadratic term is zero modulo pi^L, so (4) is exact even if the Jacobian is singular. On a longer window with h>0 and M>s_h+e, Theorem 1 eliminates exactly

    k = r(r+1)/2 - (r-h)(r-h+1)/2

nonlinear coordinates and reduces the residual to the missing symmetric block at precision L-2M. All cross terms are accounted for by the same normal form, rather than replaced by an independent Gram factorization of that block.

For a fixed effective finite-chain input and a supplied factor residue meeting the rank and precision conditions, Smith elimination, congruence transformation, modular polynomial evaluation and the integer exponent in (6) have polynomial bit cost in the explicit matrix dimensions and precision. Even writing the count in binary costs at most O(L r m log q) bits. For full-rank H the needed Smith exponents are detectable as soon as the supplied precision exceeds their maximum. For the singular case an exact rank claim requires the extra certification described in Section 2; the short-window formula uses only truncated Smith data. This does not discover a suitable initial factor, enumerate all initial factor classes or determine their number. It does not prove a global algorithm for the minimum number of columns independently of the integral representation criterion.

## 4. A constructive local extension theorem without lattice classification

The same Smith structure removes another nonlinear object: the search for an orthogonal transformation relating nearby equal-Gram factors. This result is independent of the preceding count.

**Theorem 3 (local orthogonal extension).** Let O be a DVR of fraction-field characteristic different from two and let T be unimodular symmetric of order m. Let X,Y in Mat_(r,m)(O), with r>0, have full row rank over the fraction field and satisfy the exact equality

    X T X^t = Y T Y^t.

No nondegeneracy of this common r-dimensional Gram matrix is required. Write a for the largest Smith exponent of X and suppose Y-X has entries in pi^M O, with M>a+e. There is an explicitly constructible W in GL_m(O) such that

    W T W^t = T,     X W = Y,
    W = I mod pi^(M-a-e).

The stronger bound W=I modulo pi^(M-a) also holds when one uses the factor of two in the Cayley transform, as proved below. The construction uses only rectangular Smith operations, linear equations for a skew matrix and a unit-invertible matrix inverse.

**Proof.** Put S=X+Y and D=Y-X. A right inverse of X over the fraction field with denominator exponent at most a exists by Smith normal form. Since D/2 is divisible by pi^(M-e), the equality X+D/2=X(I+R D/2) for such a right inverse R shows that the two matrices have identical Smith exponents: the parenthesized matrix is integral and congruent to I modulo pi. Thus S=2(X+D/2) has full row rank, with largest Smith exponent a+e.

Set B=D T. Equality of the two Grams gives B S^t skew-symmetric, with zero diagonal: expanding D T S^t leaves Y T X^t-X T Y^t. Seek a skew matrix C with S C=B. The sole field-level compatibility condition is precisely that B S^t be skew. In fact Smith coordinates yield the required denominator control. Choose integral invertible P_0,Q_0 with P_0 S Q_0=[D_s,0], D_s diagonal with nonzero entries pi^b_i. Put C'=Q_0^(-1) C Q_0^(-t) and B'=P_0 B Q_0^(-t). The equation in those coordinates prescribes the first r rows of C' to be pi^(-b_i) B'_i. For i,j<=r, their skewness and zero diagonal follow from B'[D_s,0]^t=P_0 B S^t P_0^t. For i>r,j<=r fill the forced negative transpose entries; set the remaining square block to zero. This constructs a skew C' and hence C. All B' entries are divisible by pi^M; every b_i<=a+e. Therefore C has entries divisible by pi^(M-a-e).

Set K=C T^(-1). Then S K=D, K T+T K^t=0, and K lies in pi^(M-a-e) Mat_m(O). Since M-a-e>0, I-K is integral invertible. Define

    W=(I+K)(I-K)^(-1).

The equality (I+K)T(I+K)^t=(I-K)T(I-K)^t follows from the skew equation. The factors I+K and I-K commute, as do their inverses. Multiplying by the appropriate inverses gives W T W^t=T. Moreover S K=D gives X(I+K)=Y(I-K), and hence XW=Y. Finally

    W-I=2 K (I-K)^(-1)

has valuation at least M-a-e+e=M-a, proving both bounds. End proof.

A stronger output representation avoids forming a dense ambient isometry when only its action is needed. This is possible in the same proof. Let beta=a+e and delta=M-beta>0. Choose a right inverse R_s of S with pi^beta R_s integral and R_s S integral: the Smith form P_0 S Q_0=[D_s,0] gives R_s=Q_0 [D_s^(-1);0] P_0, so R_s S is integrally conjugate to diag(I_r,0). Put R_0=pi^beta R_s and B_0=pi^(-M) B. The alternative skew solution

    C=R_s B-B^t R_s^t-R_s (B S^t) R_s^t

satisfies C^t=-C because B S^t is skew, and S C=B because S R_s=I and S B^t=-(B S^t). Its entries lie in pi^delta: for the last term use R_s B and the integral projection (R_s S)^t. Compute its factorization without forming C:

    U_0=[R_0, -B_0^t],
    V_0=[ B_0-(B_0 S^t)R_s^t ; R_0^t ] T^(-1),
    K=pi^delta U_0 V_0.

Here U_0 is m by 2r and V_0 is 2r by m, both integral. The first block in V_0 is integral by the projection identity. It can be evaluated through the r by r product B_0 S^t and the skinny R_s, without forming the m by m projection. Set V=pi^delta V_0. Then K=U_0 V and V U_0 is divisible by pi^delta, so I_(2r)-V U_0 is integral invertible. Direct multiplication verifies the resolvent identity

    (I_m-U_0 V)^(-1)=I_m+U_0(I_(2r)-V U_0)^(-1)V.

Substitution into the Cayley transform yields

    W=I_m+2 U_0 (I_(2r)-V U_0)^(-1) V.

Consequently any requested row matrix D can be transported by evaluating

    D W=D+2 (D U_0)(I_(2r)-V U_0)^(-1)V.

This proves rank(W-I_m)<=2r over the fraction field, provides O(mr+r^2) scalar records for the formed update, and reduces its inversion to a matrix of dimension 2r. The actual formation of the skinny Smith right inverse, the two products involving T and solves with T, and the explicit output rows must still be charged. In particular a dense arbitrary T input is not read or inverted for free. When T=I, no solve with a dense ambient metric is needed. There is no requirement to form W, C or the full projection in order to apply this exact transport. If a full m by m isometry is requested as output, its expansion cost remains.

This is a local extension by an actual ambient isometry, not just equality of rational isometry classes or the existence of some unrelated factor. It applies also to isotropic row spaces and nonprimitive integral embeddings. All operations are constructive at finite output precision, using certified nonzero Smith pivots and enough extra input digits for the bounded divisions. The premise is exact Gram equality over O; equality only modulo a finite precision does not automatically give this exact skew condition. For instance in Z/8Z the residues 1 and 5 have equal squares and agree modulo four, but cannot be the reductions of two equal-square elements of Z_2, since such elements are equal or opposite. Use Corollary 2 for finite congruences instead.

For the previously developed integral lattice construction, this theorem supplies a local comparison and transport mechanism for compatible represented lifts. It does not replace the global orbit-covering argument, the primitive saturation, or Beli's integral representation theorem for unrelated lattices.

## 5. Exact rank-adapted Gram fiber factorization

For a singular starting factor, Theorem 1 leaves a residual system with fewer unknowns, but it does not use all of the geometry of the Gram map. The local orthogonal extension theorem eliminates the remaining irrelevant freedom in the independent rows.

**Theorem 4 (one top representative suffices).** Let O be a complete DVR with finite residue field of order q and fraction-field characteristic different from two. Let T be symmetric unimodular of order m, and let X in Mat_(r,m)(O) have certified fraction-field rank h>0. By an integral invertible row operation put X=[X_1;0], with X_1 of full row rank h, and apply the corresponding congruence to the target symmetric matrix A. Let s_1<=...<=s_h be the Smith exponents of X_1, put a=s_h, e=v_pi(2), and assume

    M>a+e,      L>2M.

Write d=L-M and t=L-2M. In the transformed row coordinates partition A into A_11,A_12,A_21,A_22 with top size h. Then the number of Gram factors Y modulo pi^L in the ball Y=X modulo pi^M can be obtained by the following exact procedure.

* Compute the number N_top of top rows Y_1 with Y_1=X_1 modulo pi^M and Y_1 T Y_1^t=A_11 modulo pi^L. Corollary 2 gives the necessary and sufficient divisibility test. If it passes, the count is

      N_top = q^(d(hm-h(h+1)/2) + sum_(i=1)^h (h-i+1)s_i + h e).    (7)

  If it fails there is no solution.
* Require A_21 divisible by pi^M and A_22 divisible by pi^(2M). Choose ONE finite top solution F, put C=A_21/pi^M modulo pi^d, and compute a rectangular Smith form

      P T F^t Q = [diag(pi^s_1,...,pi^s_h); 0],

  using the known precision (the s_i are unchanged from X_1). The matrices P,Q are integral invertible. Test coordinatewise divisibility of C Q in its i-th column by pi^s_i. If this fails there is no solution. Otherwise these h pivot columns have a uniquely specified matrix K modulo pi^t, obtained by dividing the corresponding columns of C Q by pi^s_i.
* Put T'=P T P^t. Let N_tail be the exact number of solutions W in Mat_(r-h,m-h)(O/pi^t) of the SINGLE residual quadratic equation

      [K,W] T' [K,W]^t = A_22/pi^(2M)   mod pi^t.               (8)

Then the required count is

    N_top * q^((r-h) (sum_i s_i + (m-h)M)) * N_tail.            (9)

Every top solution has the same number of bottom solutions. An actual factor, if one exists, can be obtained from the chosen F, a witness for (8), and arbitrary compatible high digits. Thus one need not solve (8) again for the other N_top-1 possible top factors. The nonlinear residual has only (r-h)(m-h) unknowns at precision L-2M, as compared to rm unknowns at precision L-M in the original normalized displacement. The nonlinearity remains a quadratic Gram equation with fixed affine rows, not an unrestricted new polynomial system.

**Proof.** The row operation putting X in the required shape follows from Smith normal form; applying it is a bijection of both the factor balls and the target congruences. For every top factor congruent to X_1 modulo pi^M, the Smith exponents of its rows are unchanged. Indeed if R is a fraction-field right inverse of X_1 with denominator exponent at most a, then Y_1=X_1(I+R(Y_1-X_1)), and the factor on the right is an integral automorphism congruent to I modulo pi. Multiplication by T also preserves these exponents. Since d>M>a+e, every finite tangent exponent in (5) for the h top rows is less than d, and its sum is sum_i (h-i+1)s_i + h e. This proves (7).

We first establish that the bottom-fiber count does not depend on the chosen top rows. Choose any integral lifts of two top solutions F and F'. Choose the SAME integral lift of A_11. Set K_0=L-a-e. Since L>2M and M>a+e, one has K_0>M>a+e. The difference between the Gram of each top lift and the chosen A_11 lies in pi^L. By (5), the image of its derivative contains pi^(a+e) times the symmetric integral target module. Applying the full-rank case of Theorem 1 at radius K_0, now with the compatible inverse-limit bijection over the complete DVR, produces exact top factors F_hat and F'_hat with Gram A_11 and congruent respectively to F and F' modulo pi^K_0. More explicitly the required normalized error is divisible by pi^(L-K_0)=pi^(a+e) and hence lies in the actual tangent image; the full-row-rank normal form proves exact solvability. This is valid for degenerate A_11 as well, because full row rank of the factor, not nonsingularity of its Gram, gives surjectivity of the differential.

The exact top factors still lie in the same original ball. By Theorem 3 there is an integral isometry U of T with F_hat U=F'_hat. For any proposed bottom matrix D divisible by pi^M, the map D -> DU is a bijection of the entire bottom residue module modulo pi^L, and preserves its Gram. It also transports its top-cross Gram:

    (DU) T F'_hat^t = D T F_hat^t.

Replacing either corrected top factor by its original finite representative affects the cross term only in pi^(M+K_0), which is contained in pi^L since M>a+e. Thus this same map, reduced modulo pi^L, gives an exact bijection between the bottom fibers for F and F'. No assertion is made that the finite top factors themselves are in a single integral orthogonal orbit modulo pi^L; the harmless higher-digit top corrections are essential.

It now suffices to calculate the bottom fiber for the single constructed F. Write D=pi^M Z with Z modulo pi^d. The necessary divisibilities follow from the cross and bottom Gram equations. The cross equation is Z T F^t=C modulo pi^d. Put Z'=Z P^(-1). It becomes Z' [diag(pi^s_i);0]=C Q, an independent scalar equation in each row and each of the h pivot columns. These are precisely the stated tests. Because d-s_i>t, the pivot columns are fixed modulo pi^t; any allowed residues modulo pi^d above these fixed low digits have the same residual Gram contribution modulo pi^t. Each of the r-h rows has q^sum_i s_i high-digit choices in the pivot columns.

The residual equation, after division by pi^(2M), is Z' T' Z'^t=A_22/pi^(2M) modulo pi^t. Its free columns modulo pi^t are exactly W in (8). Each such free entry has q^(d-t)=q^M high-digit choices, independent of all the pivot high digits and other entries. Hence its full bottom count is the second and third factors in (9). Multiplying by the constant top count proves the formula. A witness uses the same fixed F and these explicit coordinates, transformed back to the original row basis. End proof.

The proof of fiber equality uses exact local isometry and completion only as mathematical devices. The finite counting and witness algorithms do not construct those exact corrected top factors or the transporting isometry for every other top solution. They form one finite F and its Smith data. Precision L plus the charged bounded divisions suffices; the exact top rank and Smith exponents are known from the certified initial rank. The case h=r has an empty bottom equation and N_tail=1. The case h=0 is the trivial rescaling of the original Gram equation by pi^(2M), with q^(rm M) unconstrained high digits when L>2M; it needs no top step. For L<=2M the earlier short-window formula applies without the additional threshold on M.

In particular, when h=m<=r the residual has zero free columns. Equation (8) is then just a direct matrix equality check: all later nonlinear factor choices in that ball can be eliminated, including rank-deficient Jacobians with h<r. When h<m, (8) is still a genuine lower-dimensional simultaneous quadratic system. Its target and metric may be singular, and its fixed columns cannot generally be dropped. No claim is made that this reduction yields a polynomial-time search over the initial residue balls, or that a small number of local constraints implies globally inexpensive factor formation.

The local extension used here is narrower than a global Wall-form or Witt extension theorem but gives an explicit valuation bound in precisely the needed neighborhood. The independent classification and construction of globally compatible starting lattices retain their separate obligations.

## 6. Reuse and verification boundary

The established p-adic precision lemma of X. Caruso, D. Roe and T. Vaccon, *Tracking p-adic precision*, LMS J. Comput. Math. 17 (2014), 274–294, arXiv:1402.7142, Lemma 3.4 and Proposition 3.12, shows that sufficiently small first-order lattices have their exact image given by a surjective differential; its proof uses successive correction and its discussion treats the nonsurjective case via projected output bounds. The actual published Lemma 3.4 proof and Proposition 3.12 were inspected. We do not claim priority for this local image principle, Smith normal form, the Cayley transform, or contraction iteration. The specific deductions here are a single compatible finite-quotient bijection with a residual-fiber count for rank-deficient systems, the explicit Gram Smith reduction, and the bounded-denominator local isometry construction. Complete comparison with existing p-adic cell decomposition, local normal forms, local representation-density formulas, and integral isometry extension results remains necessary.

The theorem applies to a supplied polynomial system in an actual finite precision model, not to an arbitrary black-box representation problem. It cannot remove the cost of obtaining an initial residue class or deciding its global existence. Consequently these are connected structural advances on factor formation and local algebraic reconstruction, not separate certified resolutions of the general finite-chain-ring question or arbitrary singular polynomial systems.

The [finite-precision Lean candidate](../../formalizations/symmetric_gram_factorization/candidates/FinitePrecisionNormalForm.lean) contains proposed proofs of the finite contraction mechanism, explicit inverse iteration and simultaneous fiber transport, independent of topology and classical choice. These declarations are not yet kernel-checked. They do not formalize all Smith valuation computations, polynomial expansions, the residual count, or the Cayley construction. No computation-heavy experiment or numerical benchmark was performed.
