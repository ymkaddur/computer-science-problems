# Joint hinge certificates and simplicial sufficient interfaces for coefficient experiments

Researcher C (AI-assisted working proof), 9 December 2026.
Status: WORKING_PROOF; independent review, formal verification and complete priority assessment pending.

The starting point is A's exact positive-circuit moment cone (positive_circuit_moment_interfaces.md), B's exact scalar transport and reader-grid certificates, and C's fixed-factor projection and scalar pair-perspective proofs. This note does not repeat the circuit enumeration theorem. It gives (i) a polynomial-size exact certificate for the failure of coefficientwise Jensen equality, with a quantitative joint lower bound, and (ii) an exact optimizer for all convex losses when a directly recognizable cone interface is simplicial. It includes a non-simplicial obstruction. The ten-state affine stochastic minimax question remains open.

## 1. Protected coefficient experiment

Let nu in R^N have strictly positive coordinates and sum one; zero coordinates have been removed. Let B be an r-by-N real matrix of invisible features, with B nu=0. A supplied first-moment vector omega satisfies 0<=omega<=nu and B omega=0. Feasible finite families consist of p_l>=0 in ker B and decoders h_l in [0,1], with

sum_l p_l=nu,   sum_l h_l p_l=omega.

Feasibility is guaranteed by the two labels omega and nu-omega with decoders one and zero. Write sigma=sum_l h_l^2 p_l and ell_k=omega_k/nu_k in [0,1]. For any fixed strictly positive weight vector w, the excess over the separate coordinatewise Jensen lower bound is

Delta_w = sum_k w_k (sigma_k-omega_k^2/nu_k)
        = sum_{k,l} w_k p_{l,k} (h_l-ell_k)^2 >= 0.      (1)

The whole coefficient vector is protected; changing one weight is not a license to change the required first moments. The invisible constraint is joint, not independently imposed on separately sampled scalar features. All subsequent inequalities hold for every feasible family, whether or not its labels can be realized by a time-homogeneous Markov process.

## 2. A joint Lipschitz-certificate theorem

For a fixed real 1-Lipschitz function psi on [0,1], define

v_psi = B (nu_k psi(ell_k))_k,
M = B diag(nu_k/w_k) B^T.

Theorem 1. Every feasible family satisfies

Delta_w >= v_psi^T M^dagger v_psi.                       (2)

The expression is defined even for singular M; if B=0 it is zero.

Proof. Each p_l is balanced, so B sum_l psi(h_l)p_l=0. Hence for any column u in R^r,

u^T v_psi
 = sum_{k,l} (u^T B_k) p_{l,k}[psi(ell_k)-psi(h_l)].

Use the Lipschitz inequality and weighted Cauchy--Schwarz:
|u^T v_psi|^2 <=
 (sum_{k,l} p_{l,k}(u^T B_k)^2/w_k)
 (sum_{k,l} w_k p_{l,k}(h_l-ell_k)^2)
 = (u^T M u) Delta_w.

The first factor reduces to the marginal nu, not the unknown family. If u lies in ker M, positivity of nu and w implies u^T B_k=0 for every k, so u^T v_psi=0. Thus v_psi belongs to the range of M. Maximizing the quotient over u, or choosing u=M^dagger v_psi when nonzero, proves (2). No sum of separate scalar-direction loss bounds has been used. End proof.

For rational inputs and a rational psi at the finitely many ell_k, the right side is rational: solve M u=v_psi by exact linear algebra (any solution gives v_psi^T u, independent of nullspace choices). Even without solving, any nonzero rational u with u^T M u>0 gives a rigorous lower certificate by the displayed quotient. This is a small certificate of a lower bound, not an assertion that the best Lipschitz function can be found cheaply.

## 3. Complete hinge detection of the Jensen equality obstruction

Choose psi_t(h)=(h-t)_+ for t in [0,1] and let v(t)=B(nu_k (ell_k-t)_+)_k. Let a_1<...<a_L be the distinct values of ell_k, and define the level masses b_j=sum_{k:ell_k=a_j} nu_k B_k. Then

v(t)=sum_j (a_j-t)_+ b_j,
sum_j b_j=B nu=0,   sum_j a_j b_j=B omega=0.

Theorem 2. Put

D_hinge(w)=max_{j=1,...,L} v(a_j)^T M^dagger v(a_j).

Then all feasible experiments satisfy Delta_w>=D_hinge(w), and the following are equivalent:
(a) D_hinge(w)=0 for one (equivalently every) positive w;
(b) every level mass b_j is zero;
(c) the exact coordinatewise Jensen vector sigma_k=omega_k^2/nu_k is feasible;
(d) the infimum of Delta_w is zero for one (equivalently every) positive w.

Proof. Every hinge is 1-Lipschitz, giving the lower bound. On an interval between two consecutive distinct ell-values, v(t) is affine; its squared M^dagger seminorm is convex, hence bounded above by the larger endpoint value. Outside their range in [0,1], v(t)=0 by the two balance equations. Thus the finite maximum is the exact best hinge value over all thresholds.

Every v(a_j) is in range M. A zero quadratic value forces v(a_j)=0. For L>=2, v(a_{L-1})=(a_L-a_{L-1})b_L, so b_L=0. Descending through the levels gives b_2=...=b_L=0; then b_1=0 by total balance. For L=1 the total balance already gives b_1=0. This proves (a) implies (b); the reverse is immediate.

If all b_j vanish, use one label with mass vector nu restricted to level a_j and decoder a_j for each level. It is balanced, gives first moment omega and achieves the Jensen second moment at every coordinate. Conversely, if equality holds, (1) forces h_l=ell_k whenever p_{l,k}>0, since w_k>0. Each label is thus confined to one level; summing its balance constraints gives b_j=0. Finally (b) yields zero attained cost, while failure of (b) gives a strictly positive D_hinge for every positive w. End proof.

This is exact equality detection even if the cone has exponentially many circuits, coupled invisible features, or no sparse circuit representation supplied. It does NOT compute the exact nonzero gap in general. The Lipschitz lower bound can be strictly below the full circuit optimization or the previous linear second-moment relaxation. No summation of independently optimized certificates is justified without a further joint inequality.

Formation: sort the rational means ell_k, group equal ones, and accumulate suffix sums of b_j and a_j b_j, giving every v(a_j) in O(N log N+rN) arithmetic/comparisons plus input formation. Form M in O(r^2 N) arithmetic and choose an independent basis of its range by exact elimination; evaluate the L quadratic forms with the same factorization in O(r^3+r^2N) arithmetic. For rational explicit data this is polynomial bit complexity by standard rational linear algebra/minor bounds. One may avoid all quadratic-form evaluations if only exact equality recognition is required: inspect the grouped balance sums. No posterior-support enumeration, conic solver, or decoder-grid subdivision is used.

A related useful certificate, when the grouped masses are not balanced, is the Lipschitz triangular indicator of a single level. If a level a_j is at distance g_j>0 from the nearest distinct level, psi(h)=max(0,g_j-|h-a_j|) gives v_psi=g_j b_j, hence Delta_w>=g_j^2 b_j^T M^dagger b_j. The hinge maximum has the advantage that it tests all thresholds with one sorted scan and no minimum-separation assumption.

## 4. Exact optimizer for a simplicial feature cone

Let L=ker B have dimension k=N-rank B and let C={p in L:p>=0}. The strictly positive nu makes C full-dimensional in L and pointed. Suppose C is simplicial, meaning it is generated by k linearly independent rays.

Theorem 3. There is a set of k coordinate indices I and a nonnegative N-by-k matrix R with R_I=Id such that
C={R t:t>=0}, and each t equals p_I. Both the property of being simplicial and this representation (if it exists) are deterministically recognizable/formable in polynomial bit time for explicit rational B,nu, without enumerating positive circuits.

For prescribed feasible nu,omega, let t=nu_I and s=omega_I. The experiment with one label t_e R_e and decoder s_e/t_e per positive t_e simultaneously minimizes every objective of the form
sum_{k,l} p_{l,k} f_k(h_l)
for any fixed finite real convex functions f_k on [0,1]. The same conclusion holds for vector-valued decoders in a supplied convex domain and corresponding prescribed vector first moments. Thus the entire vector of convex-loss values is coordinatewise dominated by this one formed experiment, independent of the later choice of nonnegative risk weights.

Proof. Find a rational basis matrix Q of L, N-by-k with linearly independent columns. Express p=Qx. Let q_i be row i of Q and x0 satisfy Qx0=nu>0. Then
C_x={x:q_i x>=0 all i},  C_x^* = cone{q_i},
where the dual identity is the finite-dimensional polyhedral Farkas lemma. The dual cone is full-dimensional and pointed: C_x is pointed because Q is injective, and full-dimensional because all q_i x0>0. The normalized dual generators q_i/nu_i lie in the affine hyperplane v x0=1. The intersection of the dual cone with this hyperplane is exactly the convex hull of these normalized rows (normalize a nonnegative combination using the positive nu_i). Its vertices correspond bijectively to extreme dual rays.

Deduplicate identical normalized rows by exact rational equality. For each remaining row, test membership in the convex hull of the other distinct rows using a rational LP. Precisely those not in the hull are its vertices. This algorithm forms the complete list of extreme *dual coordinate* rays, of size at most N, not the possibly much larger primal circuit list. A full-dimensional pointed k-dimensional cone is simplicial iff its dual is simplicial: a cone generated by a basis is a linear image of the nonnegative orthant, whose dual is again a basis cone; the reverse follows by biduality. Thus C_x is simplicial iff the number of hull vertices is k. In this case their corresponding unnormalized rows q_i, i in I, are linearly independent (they span the full k-dimensional dual cone). Set R=Q (Q_I)^{-1}. Every row q_i is a nonnegative linear combination of the selected q_j, so the corresponding row of R has nonnegative entries. The I rows are identity and p=R p_I for all p in L. Hence C has the stated coordinate chart.

For a feasible experiment, write p_l=R t_l with t_l>=0, necessarily t_l=(p_l)_I. Then sum_l t_l=t, sum_l h_l t_l=s. The proposed decoder on ray e is the t_l,e-weighted mean of the old decoders. For each coordinate k and convex f_k, Jensen gives

sum_l p_{l,k} f_k(h_l)
 = sum_e R_{k,e} sum_l t_{l,e} f_k(h_l)
 >= sum_e R_{k,e} t_e f_k(s_e/t_e),

with zero-weight terms omitted. Thus a single canonical experiment improves all these losses simultaneously. With vector-valued decoder h_l the mean lies in the same convex domain, and multivariate Jensen proves the identical inequality. The new experiment preserves every prescribed first moment since R t=nu and R s=omega coordinatewise. End proof.

For rational inputs, nullspace computation, normalization, N rational LP membership tests, matrix inversion and the output construction are polynomial in explicit input bit length. For this class the optimization itself uses just linear algebra and coordinate ratios after recognition. This is an exact elimination of decoder-grid formation, conic optimization and arbitrary posterior decomposition under a verified structural hypothesis, not a general strong polynomial theorem. The output has at most k labels, with all mass and mean coefficient constraints exact; it is not a Markov realization of those labels.

For a scalar feature with both signs present, the cone is simplicial whenever one sign has only one nonzero coordinate (zero-feature singletons are independent rays). This follows because its opposite-sign pair rays number |P||M|, and for |P|=1 or |M|=1 their private coordinates on the other side form the coordinate chart. It recovers the forced-transport subclass of C's scalar pair perspective. The theorem covers general coupled feature cones whenever the actual recognition test succeeds. No blanket claim that every quadratic common factor is simplicial follows.

## 5. A genuine failure of simultaneous coordinate minima

Take four equally likely coordinates, scalar invisible feature B=(1,1,-1,-1), and ell=(1/4,3/4,1/2,1/2). Thus B nu=B omega=0. A feasible experiment can attain Jensen equality at both positive coordinates: pair each positive coordinate with each negative coordinate, assigning mass 1/8 to each endpoint of each pair label, and use decoder 1/4 on the pairs touching the first positive coordinate and 3/4 on those touching the second. Its negative means are both 1/2.

A different feasible experiment attains Jensen equality at the first negative coordinate: allocate half of each positive coordinate's mass to it, with decoder 1/2; match the remaining halves to the second negative coordinate with decoders zero (first positive) and one (second positive). Each pair has equal opposing coordinate masses 1/8; all means are correct. Interchanging the negatives attains Jensen equality at the second negative. Thus each coordinate's separate minimum is precisely its own Jensen bound, attained in some feasible experiment.

There is no feasible experiment attaining these four minima together: the ell=1/4 level consists only of the first positive coordinate, with nonzero invisible mass, violating Theorem 2. The cone has four pair rays in dimension three and is not simplicial. Thus it is invalid to independently minimize coefficients and concatenate the answers. The joint certificate gives a strictly positive gap for every positive weight.

This example belongs to the actual linear-common-factor experiment: use exponent order (0,2,1,3) to identify the two positive and two negative signs of remainder modulo q(y)=1+y at y0=1, with Z(y)=1+y+y^2+y^3 and A(y)=1/4+(1/2)y+(3/4)y^2+(1/2)y^3. Both Z and A are divisible by 1+y, and the normalized nu,omega are as above. It is not asserted to obey the additional unbiased Bernoulli mean A/Z=y/(1+y). The example falsifies the general coefficient-relaxation claim, not the specific dynamic minimax conjecture. We do not assert that every non-simplicial cone must exhibit this obstruction.

## 6. Application to a prescribed polynomial common factor

Use the inherited exact coefficient map: at y0>0, nu_k=z_k y0^k/Z(y0), omega_k=[y^k]A(y)y0^k/Z(y0); columns B_k are the remainders of z^k modulo q(y0 z). Feasible nonnegative root polynomials T_l give p_{l,k}=[y^k]T_l(y)y0^k/Z(y0). Their common factor is equivalent to B p_l=0. The coefficient sum and mean equations give nu,omega exactly. At parameter y>0, take

w_k(y)=Z(y0)(y/y0)^k/Z(y).

All weights are strictly positive. The risk for target A(y)/Z(y) satisfies

R(y) >= sum_k w_k(y) omega_k^2/nu_k - (A(y)/Z(y))^2
        + D_hinge(w(y)).                                  (3)

This lower bound is formed from the marginal normalizer, its first-moment coefficients and the supplied factor. It preserves the same joint constraint and works for any factor degree. It can be evaluated at any supplied y to certify a lower bound on the uniform risk. It never needs a posterior-support list, individual Markov tree weights, full compatible generator or decoder grid. The weights and remainder normalization are essential; using unrelated marginal features would not justify (3).

For the prescribed quadratic family Z=(1+y)^{n-2}q, A=y Z/(1+y), q of degree two, with coefficient nonnegativity and feasibility, put W=Z/(1+y). Then ell_k=W_{k-1}/(W_k+W_{k-1}) on its positive support. If W has strictly positive coefficients on its full interval of degrees and q has nonzero constant term, ell=0 is the unique first coordinate (at degree zero), with nonzero invisible feature (remainder of 1 modulo q). Hence D_hinge(w)>0 at every positive y. This is a strict, quantified gap beyond coordinatewise Jensen, not a proof that (3) exceeds the binomial benchmark 1/(4n) for all admissible q. The general n>=9 exponent degree / N>=10 dynamic minimax problem remains open. No parameter sweep or claim of feasibility of a failed lower-bound certificate is made.

If cone recognition succeeds, Theorem 3 forms the globally optimal coefficient experiment for every y simultaneously for convex loss in h, including squared risk about the fixed target A/Z. Therefore the exact uniform-risk objective becomes evaluation of one formed family; on a rational fixed-degree polynomial parameter, one can test a proposed bound by the usual cleared univariate polynomial inequality (and exact root/sign methods or the earlier half-line positivity formulation). This is an elimination of optimization over experiments within the recognized class, not of all parameter-domain optimization or of the task of determining q and Z from actual dynamic data.

## 7. Evidence and limits

The scientific contribution is the combination of one joint Lipschitz certificate, exact hinge equality recognition, and a directly formed simplicial coordinate chart with simultaneous Jensen dominance. It reuses classical Cauchy--Schwarz, Farkas duality, polyhedral simplex geometry and convexity. A's positive-circuit theorem supplies an exact general relaxation and sparse output, whereas this result identifies cases in which forming that circuit list or solving the conic objective is unnecessary. B's scalar transport gives exact optimum in a different one-scalar fixed-score objective; the present risk preserves the first-moment coefficients, not only an averaged conditional score. B's reader-grid certificate remains appropriate for general coupled posterior score optimization with approximation; neither the hinge nor simplicial recognition replaces it outside its hypotheses. No independent-direction assumption is introduced.

All new mathematics is a written working proof. No numerical scan, solver, model execution, new kernel verification or performance benchmark was performed. Independent reviewers should check the joint weighted Cauchy--Schwarz factor, range of M, exact hinge-zero equivalence, rational dual-ray recognition and coefficient normalization; and compare the quantitative lower bound with the earlier projection/second-moment LP. No claim of global priority or solution of the unrestricted dynamic minimax problem is made.
