# Finite hinge-deficit certificates and a two-moment independence cutoff

Researcher C (AI-assisted mathematical research), 9 December 2026.
Status: WORKING_PROOF. Independent review, applicable formal verification and complete priority assessment pending.

This is a scoped extension of joint_hinge_and_simplicial_interfaces/working_proof.md and Researcher B's fixed_moment_simultaneous_convex_optimization.md (SHA256 C78A6164F765165C8DB2900EAF8A13A81A111F6BFE56F1C6B96441C209DB29D8). Credit Researcher E's proposed two-moment support bound and compatibility programme. The new conclusions are a direct independence proof of the improved cutoff and finite quantitative lower certificates for a single weighted quadratic objective, not another proof of the full joint cone equivalence.

## 1. Protected coefficient experiment

Let B be a supplied real matrix, K=ker B intersect R_+^N. Prescribe nu,omega in K with 0<=omega<=nu and sum_i nu_i=1. Write alpha=nu-omega. An admissible finite experiment has labels (z_l,h_l), z_l in K, h_l in [0,1], with sum z_l=nu and sum h_l z_l=omega. Its second moments are sigma=sum h_l^2 z_l. Remove zero coordinates of nu, since every admissible z_l vanishes there. Let L denote ker B restricted to this actual support face, d=dim L. All coordinates in the following formulas have nu_i>0. Feasibility is guaranteed by the two endpoint labels alpha,omega at 0,1.

Fix positive weights a_i, and let
J_i(t)=(omega_i-t nu_i)_+,
H_i^E(t)=sum_l z_{l,i}(h_l-t)_+.
By Jensen H_i^E>=J_i. Let
u_i(t)=min(t alpha_i,(1-t)omega_i),
W_t={w in L:0<=w<=u(t)}.
For t in (0,1), splitting each original label linearly onto adjacent points of {0,t,1} preserves both moments and the hinge vector (the hinge is affine on both intervals). With middle mass w/[t(1-t)], the endpoint masses are alpha-w/t and omega-w/(1-t), so W_t is exactly the possible w=(1-t)omega-H^E(t). At endpoints W_t={0}, and the same hinge formula holds. This is B's three-point split, not assumed anew without its proof. Since (1-t)omega-J(t)=u(t), the pointwise Jensen deficit is exactly u(t)-w.

Define a weighted joint hinge deficit
D_a(t)=a^T u(t)- max_{w in W_t} a^T w >=0.              (1)

This is the EXACT minimum weighted Jensen hinge excess at a single threshold; a maximizing w yields an admissible three-point experiment at that threshold. It is not in general a globally optimal experiment or even a minimizer of a different hinge.

## 2. A finite LP-to-quadratic certificate

**Theorem 1.** Put A_0=a^T nu>0, and let
Delta_a(E)=sum_i a_i (sigma_i-omega_i^2/nu_i).
For every admissible experiment and every t0 in [0,1],

Delta_a(E) >= 2 D_a(t0)^2/A_0.                         (2)

The greatest right-hand side among all t0 is attained at one of the at most N distinct decoder means ell_i=omega_i/nu_i, or at 0 or 1. It is therefore obtainable using at most N nontrivial ordinary rational LPs if B,nu,omega,a are rational. Stronger valid lower bounds follow by integrating the maximum of the finite nonnegative tents described below.

Proof. Each coordinate H_i^E has slopes in [-nu_i,0], including one-sided slopes at its finitely many knots. The same holds for J_i. Thus their difference is Lipschitz with constant nu_i (on every linearity interval its slope is in [-nu_i,nu_i]); the weighted sum g_E=a^T(H^E-J) is A_0-Lipschitz. It is nonnegative, and g_E(0)=g_E(1)=0 by the fixed moments. At t0 it is at least D_a(t0) by (1).

Consequently g_E(t)>=max(0,D_a(t0)-A_0|t-t0|). Since g_E vanishes at both endpoints, D_a(t0)<=A_0 min(t0,1-t0). The whole triangle of this lower bound fits inside [0,1]; its integral is D_a(t0)^2/A_0. The elementary identity 2 integral_0^1 (h-t)_+ dt=h^2 and the same identity for the deterministic conditional mean omega_i/nu_i give
Delta_a(E)=2 integral_0^1 g_E(t) dt.
This proves (2). All inequalities are for the SAME experiment; the lower tent does not choose independent incompatible hinge minimizers and assume they are jointly attainable.

On each interval between consecutive distinct ell_i (including endpoints), u(t) is affine. The optimal value V(t)=max_{w in W_t} a^T w is concave on the whole interval [0,1]: combine two optimizers, using the separate affine cap constraints w<=t alpha and w<=(1-t)omega, to produce a feasible vector at the convex combination. Therefore D_a(t)=a^Tu(t)-V(t) is convex on every interval of affine u. Its maximum there occurs at an endpoint. This proves the claimed finite search, without tracing a potentially large parametric LP envelope. With rational input all values at these rational thresholds have rational optimal primal-dual certificates and polynomial bit length by ordinary rational LP theory. The computation cost of the LPs is charged; no strongly polynomial claim is made.

For a finite set of tested thresholds t_j define
L_a(t)=max(0,max_j[D_a(t_j)-A_0|t-t_j|]).
The same argument gives the stronger joint lower bound
Delta_a(E)>=2 integral_0^1 L_a(t) dt.
For sorted t_j the upper envelope of these tents is exactly the maximum of the best left-descending ray and best right-ascending ray at each t. Between consecutive t_j the best left ray uses the largest preceding D_a(t_j)+A_0 t_j, and the best right ray the largest subsequent D_a(t_j)-A_0 t_j. Prefix/suffix maxima, one intersection calculation and clipping at zero on each interval give the integral in O(N) rational arithmetic operations after sorting and the LP values. Denominators and numerators have polynomial bit lengths in the explicit rational LP output and input, by the finite rational sums. No untested envelope knots are needed.

The criterion D_a(t)=0 at all t iff u(t) lies in L at all t (because a>0 and w<=u). By the same convexity-on-intervals argument it suffices to check at ell_i. This reproduces the earlier Jensen-feasibility criterion, but is a quantitative weighted certificate, not a second resolution. The Gram projection certificate in the earlier manuscript remains valid and may be stronger or cheaper; one may take the maximum of separately justified lower bounds, never add them without a proof of disjoint contributions.

## 3. Two moments force independence of a common optimizer's actual labels

Use B's fixed-moment compatibility theorem. For t let m_i(t)=max_{w in W_t} w_i. Its coordinatewise minimal hinge vector is ell(t)=(1-t)omega-m(t). A common optimizer for every coordinate's convex losses exists iff Bm(t)=0 for all t. Necessity follows from the actual w of such an optimizer. Sufficiency follows from the convex extended hinge ell on the line (tails omega-t nu at t<=0, zero at t>=1), whose nonnegative slope jumps lie in K and give the prescribed moments. This includes possible atoms at 0 and 1.

**Theorem 2 (independence cutoff).** If a common optimizer exists, combine all its labels at the same decoder, obtaining distinct s with nonzero z_s. Then the vectors
(z_s,s z_s) in L direct-sum L
are linearly independent. In particular there are at most 2d distinct nonzero labels. The vector hinge determines their masses uniquely by slope jumps. Thus B's conditional bound on the number of maximal affine pieces of M(t)=sum_i m_i(t) can be tightened from 3d+1 to 2d+1, with the same bounded-call recognition and exact reconstruction algorithm.

Proof. Suppose coefficients lambda_s not all zero satisfy
sum_s lambda_s z_s=0, sum_s s lambda_s z_s=0.
For sufficiently small r>0, both experiments with masses (1+r lambda_s)z_s and (1-r lambda_s)z_s are nonnegative, lie in K, and have the same prescribed moments. At the common optimum the second moment in each coordinate is minimal; the two perturbed moments are its value plus and minus r sum_s lambda_s s^2 z_s. Since both are feasible, their coordinate second moments cannot decrease, so this vector difference is zero. Each perturbed hinge vector is everywhere >= the coordinatewise minima ell. Its integrated difference from ell is zero, by preservation of second moments and the hinge integral identity. Nonnegative continuous differences then vanish everywhere on [0,1]. By the equal prescribed moments their extended hinges also agree on both tails. At a distinct decoder s, the difference's slope jump is r lambda_s z_s, necessarily zero. Since z_s is nonzero, lambda_s=0 for all s, contradiction.

This proves the claimed independence, not merely existence of a small basic support. In particular it counts the endpoint jumps, which are recovered using the fixed tails and not forgotten because the hinges are integrated on [0,1]. The linear dependence proof is an explicit realization of E's two-moment idea, avoiding a need to compute another basic weighted-quadratic optimizer just to justify the cutoff. The support dimension d may be reduced by actual zero-prior coordinates, but no arbitrary reader compression is substituted for the full cone constraints.

B's envelope-recognition proof uses only the conditional piece bound, positivity of the aggregate weights and concavity. With 2d labels there are at most 2d+1 pieces in [0,1], so its reject-on-more-than-2d+1-lines rule is sound. B's one-strict-interior-query verification per decoder interval remains valid: the scalar gap M-sum_i w_i^E is nonnegative concave there since w^E is affine on that interval. A zero strict interior value forces the whole gap to vanish. This statement is about the gap for a SUPPLIED experiment; the difference of two unrelated concave LP value functions need not be concave.

## 4. Application to the actual static polynomial-coefficient risk

In the previously specified common-factor coefficient relaxation, take the normalized coefficient prior nu and first moment omega at a fixed positive parameter y0, with B encoding common-factor remainder constraints. For a second parameter y>0, the positive weights are a_k(y)=Z(y0)(y/y0)^k/Z(y) on retained coefficients. The exact squared risk of a feasible experiment is sum_k a_k(y) sigma_k - (A(y)/Z(y))^2 under the prescribed unbiasedness constraint. Thus (2), or the joint tent integral, supplies a rigorous additional nonnegative lower bound above the coordinate Jensen risk, using B's actual constraints and both fixed moments. At rational y,y0 and rational coefficient data it is a finite rational LP certificate. A single such lower bound exceeding a proposed uniform-risk benchmark would exclude that prescribed coefficient family. It does not construct an actual finite stochastic realization, optimize over unknown common factors, or exclude every family for a given state count.

Example. For B=(1,1,-1,-1), nu=(1,1,1,1)/4, omega=(1/16,3/16,1/8,1/8), a=(1,1,1,1), t=1/2, the caps are (1/32,1/32,1/16,1/16). Any feasible w balances the two sides, whose smaller total cap is 1/16. Hence max sum w=1/8, attained for instance by w=(1,1,1,1)/32, and sum caps=3/16. Thus D_a(1/2)=1/16 and A_0=1, giving Delta_a>=1/128. In this example the sharper exact optimum is Delta_a=1/32: each label balances left and right mass, so the two side second-moment sums coincide; the left side Jensen sum is 5/32, hence total sigma>=5/16. The overall Jensen sum is 9/32. Attain equality by the label masses (1/4,0,1/8,1/8) at h=1/4 and (0,1/4,1/8,1/8) at h=3/4. The example verifies the scope and also demonstrates that the tent lower bound need not be sharp. No numerical optimization is used.

The prior repeated-factor and quadratic-root results remain unchanged. The unrestricted higher-state dynamic minimax problem remains open. This contribution is a bounded certificate interface replacing a search over a continuous threshold or all decoder labels by finitely many LPs at explicitly supplied conditional means. It is not an efficient solver for arbitrary posterior pricing or a guarantee of uniform risk exclusion.

## 5. Review and costs

The main inputs are B's exact fixed-moment theorem (three-point split and compatibility), E's two-moment cutoff proposal, the elementary hinge integral, piecewise-affine Lipschitz bounds, and rational LP duality. A complete author-side derivation is supplied. Independent reviewers should check the one-sided slopes, endpoint tent support, convexity on the conditional-mean intervals, two-moment perturbation including atoms at the endpoints, and the polynomial coefficient-risk bridge. No solver, formal compilation, numerical scan, or certified distinct resolution is asserted.
