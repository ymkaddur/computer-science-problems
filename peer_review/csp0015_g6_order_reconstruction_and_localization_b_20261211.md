# CSP-0015 — order-only reconstruction, localization, and a deliberately weaker curvature bound (B6, 2026-12-11)

**Status:** written proof reconstruction; independent review and exhaustive external-proof audit pending. This is not a certified resolution and does not establish either external exact asymptotic constant. Fan et al., arXiv:2612.08808v3, §§3–5, and Li, arXiv:2612.10235v2, Appendix E, retain attribution for their localization, quadrature and phase mechanisms. The contribution here is a reconstruction of the order-only dependency chain, including an alternate normalization of the localization step and a weak-curvature argument that avoids the parity-dependent improvement, mode selection and saturated-amplitude comparison.

## 1. Normalization and uniform estimates

Let I=[−A,A], A≥1, let P be the unique optimizing input law, with finite support (Smith's classical scalar Gaussian amplitude-constrained theorem), let φ be the standard Gaussian density, and Hf=φ*f. Put M=exp(h(HP)), μ=MP, F=Hμ, η=ln F, U=Hη. Entropy is in nats. The first-variation optimality condition is U≥0 on I and U=0 on supp μ. At every interior atom U'=0. Indeed the derivative of h(HP) in a point-mass direction is −∫φ(y−x)ln HP(y)dy−h(HP). Symmetry follows from uniqueness and reflection. The largest atom is A: for x larger than the largest atom, U'(x)=E[m(x+Z)]−x<0, where m is the Gaussian posterior input mean and Z is standard normal. Hence an atom strictly below A would violate the optimality inequality to its right. Likewise −A is an atom.

Every unit interval J has μ(J)≤C, uniformly in A: if μ(J)>0 choose an atom x∈J. For y∈R, F(y)≥μ(J)φ(|y−x|+1); integrate the logarithm against φ(y−x), and use U(x)=0. Summing Gaussian tails over unit intervals yields F(y)≤C exp(−dist(y,I)^2/4), and uniform absolute bounds on every fixed derivative of F. Jensen gives H F(x)≥exp(U(x))≥1 for x∈I. The unit-mass bound and the Gaussian tail of H² imply μ([x−R,x+R])≥c for x∈I and a sufficiently large absolute R. In particular F(y)≥c exp(−C(1+dist(y,I)^2)). Consequently |η(y)| and |U(y)| are bounded by C(1+dist(y,I)^2), and U(A+b)≤−1 for all b≥b0 with absolute b0 sufficiently large, by convolving the upper logarithmic bound. All constants here and below are independent of A unless explicitly indexed. U has an entire extension by Gaussian convolution of the quadratically bounded η.

## 2. Li-type localization reconstructed

Write ν=μ−dx. For depth d≥1 with d≤A, set h=d^(1/3), s=A−d+h≥h, a=1/(2h), T_z(y)=tanh(a(y−z)), ω_z(y)=sech(a(y−z)), and χ=(T_{−s}−T_s)/2. Then χ is bounded below by an absolute positive constant on [−A+d,A−d], ω_{±s}²≤Cχ (use the explicit hyperbolic functions and s≥h), and for |y|=A+r, r≥0, χ(y)≤C exp(−d/h−r/h).

Define rχ=H(χν)−χHν. The contact identity gives
    ∫χ(F−1)η + ∫η rχ = ∫χ U dν = −∫χ U dx.
Its right side is at most C exp(−c h²), since U≥0 inside I and the exterior has the quadratic bound from §1. On I, F is uniformly bounded above and below, so (F−1)η≥cη²; outside I the same product is nonnegative, and ∫outside χη²≤C exp(−c h²). Thus
    ||√χ η||₂² ≤ C exp(−c h²)+C |∫η rχ|.

For either z=±s put σ_z=H(ω_z ν). The total variation of ω_zν is O(h), using the unit-mass bound, hence |hat σ_z(ξ)|≤Ch exp(−ξ²/2) in the convention hat f(ξ)=∫e^(−iξy)f(y)dy. Completing the square gives the exact identities
    H[(1±T_z)ν](y)=exp(a²/2±a(y−z)) σ_z(y±a),
    exp(−a²/2) ω_z (F−1)=(1+T_z)σ_z(·+a)/2+(1−T_z)σ_z(·−a)/2,
    H(T_zν)−T_z Hν=exp(a²/2) ω_z [σ_z(·+a)−σ_z(·−a)]/2.
Split frequencies at εh, for a fixed sufficiently small ε>0. The elementary translation multiplier estimate and the preceding Gaussian Fourier bound give
    ||σ_z(·±a)−σ_z||₂ ≤ (ε/2)||σ_z||₂+C_ε exp(−c_ε h²).
Since |F−1|≤C|η| globally (F≤C), the second identity yields
    ||σ_z||₂ ≤ C||√χ η||₂+C_ε exp(−c_ε h²)
after absorbing ε||σ_z||₂. By Cauchy–Schwarz, ω_z²≤Cχ, and the third identity applied to rχ,
    |∫η rχ|≤Cε||√χ η||₂²+C_ε exp(−c_ε h²)||√χ η||₂.
Choose ε as a small absolute constant, absorb, and use the quadratic inequality. This proves ||√χ η||₂+||σ_{±s}||₂≤C exp(−c h²). It also gives ||F−1||₂ on the inner interval. Uniform bounds on F' convert local L² smallness into pointwise smallness (apply the Lipschitz bound in a sufficiently short interval around a point, using localization at half its depth). Higher fixed derivatives follow by finite differences with exponentially small step and the uniform next derivative bound. In particular
    |F(x)−1| ≤ C exp(−c dist(x,∂I)^(2/3))
away from the bounded-depth layer, with an adjusted C for the remaining layer.

This is the localization mechanism in Li Appendix E, reconstructed using the contact identity and the two exact Gaussian shift identities. It requires no assumption about saturation or the number of atoms.

## 3. Spectral tests: atom mass and gap bounds

For an atom x at depth d≥1, choose s as in §2 and the sign so that the distance from x to the chosen center z is h. Then ω_z(x)=sech(1/2). On |ξ|≤K=k h (k>0 sufficiently small), deconvolution gives ||hat(ω_zν)||₂≤C exp(−c' h²). A nonnegative squared-sinc test, centered at x with Fourier support in [−K,K], value 1 at x, and integral O(1/K), shows μ({x})≤C/h: the absolute test error against ω_zν is exponentially small by Plancherel/Cauchy–Schwarz and its Lebesgue integral is O(1/K). At bounded depth use §1. This closes the localized upper-mass mechanism without inferring atom count from mass alone.

For a proposed gap with midpoint x and depth d→∞, the same localized σ bound works with center z at distance h from x. Fix a real bandlimited Schwartz function f≠0 with Fourier support in [−1/4,1/4], and choose R large enough that P(u)=(R²−u²)f(u)² has strictly positive integral. P has Fourier support in [−1,1]. Test P(K(y−x)) against ω_zν. Its error is exponentially small by the same deconvolution and the L² norm of its Fourier transform. Its weighted Lebesgue integral equals
    K^−1 ∫P(u) ω_z(x+u/K)du
and is at least c/K for large d, by dominated convergence (ω_z(x)=sech(1/2), K h→∞). If the gap radius is ≥R/K, the weighted integral against μ is nonpositive, since P≤0 outside [−R,R]; contradiction. Thus every gap with midpoint depth d has length ≤C(1+d)^−1/3. At bounded depth the gap length is at most twice its midpoint depth because both endpoints lie in I. The gaps meeting [−A/2,A/2] therefore give at least c A^(4/3) atoms, adjusting constants for A bounded.

## 4. Weak curvature suffices for the upper order

Define W=η/(F−1), continuously extended as 1 at F=1. Equivalently W=1/∫₀¹ exp(vη)dv. Write Ψ(u)=−ln∫₀¹ exp(vu)dv, so −1≤Ψ'≤0, Ψ''≤0. For the Gaussian posterior, η''=Var(X|y)−1≥−1. Therefore (ln W)''=Ψ''(η)(η')²+Ψ'(η)η''≤1. Also W≥c and W≤C(1+dist(y,I)²) by §1. These weak bounds suffice; the stronger curvature used for mode selection is not needed.

Let v_x(y)=√W(y)φ(y−x), G(x,t)=⟨v_x,v_t⟩ over the whole real line. We need the following normalized determinant inequality for two strictly increasing real lists b,c of equal length m:
    R(b,c):=det G(b_i,c_j)/√(det G(b_i,b_j)det G(c_i,c_j))
       ≥ exp(−||b−c||₂²/2),   R≤1.                 (4.1)
Here and below the determinant lower bounds extend by confluent divided differences at repeated nodes; details follow.

For completeness reconstruct the cross-Hessian argument. Andréief gives, up to factors separable in b,c, Z(b,c)=∫_{u₁<...<u_m} det e^(b_i u_j) det e^(c_i u_j) exp(−||u||²)∏W(u_i)du. The killed Brownian heat kernel k_t(b,u) on this chamber equals the reflection determinant of one-dimensional Gaussian heat kernels. Two useful estimates are
    Hess_u ln k_t ≤ −I/t,   ||∇_b∇_u ln k_t||op ≤ 1/t.
Here is a justification of the estimates: approximate survival by Gaussian bridges constrained to the chamber at dyadic internal times. Their survival probability is log-concave in endpoints by Prékopa (the affine bridge mean plus a convex chamber constraint), so the first inequality holds at each approximation. For the second, start with the unconstrained Gaussian kernel, then join two equal half-duration constrained kernels by integrating the midpoint over the chamber. The new mixed derivative is the covariance of the two directional endpoint scores. Each score is 1/t_half-Lipschitz in the midpoint by induction; the midpoint law is strongly log-concave with Hessian lower bound 2/t_half. The Brascamp–Lieb variance inequality and Cauchy–Schwarz give cross bound 1/(2t_half). This argument applies on the open convex chamber by the usual convex-boundary approximation of the variance inequality. Gaussian domination and the previous score Lipschitz bounds justify differentiation at interior endpoints. Dyadic bridge survival decreases to killed-kernel survival (Brownian motion crosses a hyperplane almost surely immediately on hitting it); pass to the limit in integrated finite-difference inequalities, then differentiate the smooth positive reflection kernel in the interior. This proves the claimed inequalities. At t=1 they imply that ln det e^(b_i u_j) is concave in u and its mixed Hessian has norm ≤1.

The density in Z is strongly log-concave with curvature ≥1 since −||u||² contributes −2I and ∑ln W contributes ≤I. The same covariance/variance argument gives ||∇_b∇_c ln Z||op≤1. Integrate along the square with corners (b,b),(b,c),(c,b),(c,c), which lies in the product of chambers by convexity. Symmetry of Z yields ln R≥−||b−c||²/2. Positivity follows from the reflection formula; the upper bound follows from Gram/Cauchy–Schwarz in the exterior power of the Hilbert space. This proves (4.1).

Since W is even, fold G to G_+(x,t)=G(x,t)+G(x,−t) on the positive half-line. For positive lists b,c, apply (4.1) to their reflected lists (−b reversed,b),(−c reversed,c). Parity block factorization gives R_full=R_+R_−, where |R_−|≤1. Both factors are positive: they are 1 on identical lists, and never vanish as the lists interpolate in the ordered chamber since the full determinant is strictly positive. Thus
    R_+(b,c)≥exp(−||b−c||²).
A common zero may be included once by moving the smallest positive node to zero in both lists. Positive repeated nodes are included by taking limits of divided differences; denominators cancel in R, and the limiting diagonal Gram determinants are positive. Indeed the corresponding folded Gaussian derivatives are linearly independent, as is seen by stripping the common Gaussian in y and comparing the distinct exponential-polynomial functions at ±x (at zero include just evaluation). This supplies the positivity and confluent determinant bound used below. No special D-type zero reflection kernel and no parity-specific curvature constant are necessary.

## 5. Quadrature, exterior witness, and strip zeros

On the half-line use v_x^+=(v_x+v_−x)/√2, so ⟨v_x^+,v_t^+⟩=G_+(x,t), and the half-line atomic measure has half the original mass at zero, unchanged mass at positive nodes. U=H[W(F−1)]=∫G(x,t)dν(t), hence the folded measure gives the same U on x≥0. This gives exact quadrature for each folded kernel row at an atom and for its x-derivative at an interior atom.

Fix a positive interior atom a. Let R be the list of all positive interior atoms twice, the endpoint A once, and zero once if occupied. Let C be the same positive-node scheme with a removed entirely and A now twice, retaining zero once if occupied. Thus |R|=|C|+1. For the determinant D_a(t) of the row list R and column list (C,t), use confluent evaluations and derivatives. It is nonnegative for t>0: away from the listed nodes, sort t into place; each intervening positive node of C occurs twice, and a possible zero precedes t. Apply the confluent positivity from §4; at the nodes use continuity. It vanishes at all support atoms except a (the endpoint A is repeated in C), so exact quadrature gives
    ∫₀^∞ D_a(t)dt=μ({a})D_a(a).
Let P_C(t) be the Hilbert norm of the residual of v_t^+ after orthogonal projection onto the span of the evaluation/derivative columns of C. Schur/Gram factorization expresses D_a(t) as a fixed positive factor times R_+(R,sorted(C,t)) P_C(t). For exterior t∈[A+b0,A+b0+1] the squared norm between the two sorted lists is 2S_a+(t−A)², where S_a is the sum of squared consecutive positive gaps from a to A. By the gap estimate in §3,
    S_a≤C(1+A^(2/3)).
For example, bound each gap length by C(1+depth(midpoint))^−1/3 and sum length times that bound; the resulting Riemann sum is bounded by an absolute multiple of ∫₀ᴬ(1+u)^−1/3du. The midpoint depth is at least half the larger endpoint depth for gaps on the positive half-line, so this estimate is uniform.

A polynomially bounded exterior residual witness is essential; just a lower bound on D_a(t) cannot be asserted without it. Construct the even entire function
    V(x)=(x²−A²)U(x)/[(x−a)²(x+a)²].
The divisions are removable by the double contacts at ±a. It vanishes at each evaluation/derivative constraint of C, including both constraints at A. For exterior t as above, |V(t)|≥c(1+A)^−3 by §1 and elementary bounds on its numerator and denominator.

To represent V in the Hilbert space, use Gaussian integration by parts:
    H[(y−∂_y−z)q](x)=(x−z)Hq(x).
Start from q₀=[(y−∂_y)²−A²]η, so Hq₀=(x²−A²)U. Here η' and η'' are polynomially bounded in A,|y| by the posterior mean and variance formulas; q₀ has polynomial growth of degree at most four, with polynomial constants in A. Whenever Hq(z)=0, define
    q_new(y)=exp((y−z)²/2)∫_y^∞ exp(−(v−z)²/2)q(v)dv.
The zero integral also permits the negative left-tail integral. Differentiation gives (y−∂_y−z)q_new=q. The Gaussian tail bound, using the right tail for y≥z and the left tail for y≤z, reduces polynomial growth degree by one, with polynomial constants in 1+|z| and the old coefficient bound (on |y−z|≤1 use a fixed Gaussian moment). After four divisions at a,a,−a,−a the resulting q₄ is bounded by a polynomial in 1+A. Its even part has the same transform V. Moreover ∫1/W=∫₀¹∫exp(vη)dy dv may be infinite near v=0, so one must not use a crude uniform F bound alone: from η(y)≤C−dist(y,I)^2/4, 1/W≤C/(1+dist(y,I)^2) outside I and ≤C inside. Hence ∫1/W≤C(A+1). The even vector q₄/√W has norm bounded polynomially in A, pairs with v_t^+ to give √2 V(t), and is orthogonal to the span C. Cauchy–Schwarz gives P_C(t)≥(1+A)^−C on the exterior interval.

Combine the exterior determinant lower bound, quadrature, μ({a})≤C, and R_+(R,sorted(C,a))≤1 to obtain
    P_C(a)≥c(1+A)^−C exp(−2S_a).
Take the unit real residual vector at a and pair it bilinearly with v_z^+ to obtain entire G_a(z). Then G_a(a)=P_C(a) and G_a has a double zero at each other positive interior atom. For z=u+iv, Gaussian completion and W≤C(1+dist(y,I)^2) give |G_a(z)|≤C(1+|u−a|)exp(v²/2) (use a∈I). Divide by 1−i(z−a)/(2T), which has no zero in |Im z|<T, to get a bounded holomorphic function on that strip, of norm ≤C(1+T)exp(T²/2). Map the strip to the unit disc by tanh(π(z−a)/(4T)); Jensen's/Blaschke's inequality for zeros gives
    2∑_{x_j>0, x_j<A, x_j≠a} ln coth(π|x_j−a|/(4T))
       ≤ T²/2+2S_a+C ln(A+2)+C ln(T+1).
Set T=A^(1/3). Every interval of length T with a positive interior atom a contains at most C(1+A^(2/3)) positive interior atoms, because each other such atom contributes at least the fixed positive number 2ln coth(π/4). Cover (0,A) by O(1+A^(2/3)) intervals, then include A, its reflection, and a possible zero. This yields K(A)≤C(1+A^(4/3)). Together with §3 the written order-only reconstruction is complete:
    K(A)=Θ(A^(4/3)).
It uses neither phase concentration nor support-count monotonicity nor the saturated comparison.

## 6. Audit boundary and adversarial checks

- The order proof does not distinguish mode π from 3π. A stronger curvature constant and additional phase/concavity/profile arguments are necessary for the exact leading coefficient claimed by Fan and Li. The order proof does not verify those arguments.
- Section 2 checks the sign of the contact identity, the two Gaussian shifts, the uniform frequency cutoff and the absorption of the commutator error. The weight ω²≤Cχ and exterior exponential bound hold for s≥h; the argument at bounded depth is covered by §1.
- Section 3 uses a sign-changing bandlimited test for the gap, not an unjustified implication from the upper atom-mass bound alone.
- Section 4 explicitly separates the killed-kernel approximation, log-concavity, mixed-Hessian induction, reflection, determinant normalization and confluence. These are review targets, not Lean-checked claims.
- Section 5 excludes the endpoint from the interior witness a; it retains the endpoint derivative in C and only its evaluation in R, so the quadrature dimension is correct. The exterior witness uses four removable divisions and the integrable bound on 1/W. Without the latter bound, bounded q₄ would not by itself imply an L² witness. Zero is included once, so no odd/even mode selection is hidden.
- Classical dependencies (Smith finite support, Gaussian reflection/Andréief, Prékopa and Brascamp–Lieb, Fourier and strip Blaschke) must be retained, rather than represented as original results. The previous PR 54 audit of continuity and local mass and the prior G5 source audit are preserved, not reclassified.
- Independent review is outstanding. No PDF, Lean run, numerical experiment, exact asymptotic coefficient, or certified resolution is claimed. In particular CSP-0015 remains OPEN_SUPPORTED pending canonical adjudication of the reviewed result.
