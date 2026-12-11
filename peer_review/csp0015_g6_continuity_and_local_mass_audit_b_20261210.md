# CSP-0015 — continuity and local mass: independent derivations, bounded scope

Status: PARTIAL_PROOF_AUDIT; neither external global asymptotic is certified.
Research date: 2026-12-10. This supplement does not change an OPEN_SUPPORTED classification or declare a resolution.

## 1. Scope and attribution

This note supplements the existing canonical CSP-0015 audit. The sources are:

- Barletta–Dytso, arXiv:2609.10039v1, Appendices B.1–B.4 (https://arxiv.org/html/2609.10039v1).
- Li, arXiv:2612.10235v2, Proposition 7, Appendix E-C, equations (281)–(294); Proposition 8 and Proposition 9; Appendix F-A (https://arxiv.org/html/2612.10235v2).
- Fan et al., arXiv:2612.08808v3, Lemma 3.1 and §4.4 (https://arxiv.org/html/2612.08808v3).
- F6's separate critical-gap-exponent note, pinned commit 139dd5e97147ecc0262e04b208c6941da434cdcb, blob b10f9f471817de2ef48a7bda033b780ad2a69def, path research_programs/gaussian_critical_gap_exponent_20261210.md. Its Gaussian determinant mixed-Hessian and critical-exponent arguments are attributed to F6, not claimed as new here.

The original proofs and their announced conclusions belong to their authors. Below, the continuity argument is independently reconstructed and the Fourier estimate is proved conditional on the exact upstream localization inequality. The full derivation of the latter and the final phase/count steps are not verified here.

## 2. Weak continuity of the optimizer and local convergence of all KKT derivatives

Consider the scalar Gaussian channel with standard Gaussian noise and input support [-A,A]. Let A_j→A>0. Choose B bounding A and every A_j. For any laws P_j supported on [-B,B] converging weakly to P, write
f_j(y)=∫φ(y-x)dP_j(x), where φ is the standard normal density. For each fixed y, f_j(y)→f(y). Uniformly over such laws,

    φ(|y|+B) ≤ f_j(y) ≤ (2π)^(-1/2) exp(-((|y|-B)_+)²/2).

The lower bound implies |log f_j(y)|≤c_B(1+y²), while the upper bound yields an integrable common majorant for |f_j log f_j|. Dominated convergence therefore proves continuity of the output differential entropy and of the mutual information (the noise entropy is fixed).

Let P_A be the unique optimizer at A (uniqueness follows from strict concavity of output entropy on distinct densities and injectivity of Gaussian convolution). To get a feasible sequence for A_j, push P_A forward by x↦min(1,A_j/A)x. The push-forwards converge weakly to P_A, proving liminf_j C(A_j)≥C(A). Conversely every subsequence of optimizers P_{A_j} has a weakly convergent subsubsequence on [-B,B]; any limit is supported on [-A,A], by the support bounds and weak convergence, and the continuity just proved implies limsup_j C(A_j)≤C(A). Every limit is thus the unique P_A. This gives convergence of both the capacities and the optimizers, without assuming continuity of individual atoms, their number, or their weights.

For complex z define

    G_j(z)=∫φ(y-z) log f_j(y)dy.

On each compact set K of z-values, the Gaussian factor satisfies |φ(y-z)|≤c_K exp(-y²/4), and the previous bound on log f_j gives a common integrable majorant. Thus G_j is entire (e.g. integrate over triangular contours and apply Morera), and G_j→G uniformly on every compact K: the difference is bounded by the integral of the supremum of |φ(y-z)| on K times |log f_j-log f|, which tends to zero by dominated convergence. Cauchy's integral formula on circles of a fixed positive radius around points in a smaller compact set now gives local uniform convergence of derivatives of every fixed order.

The information-density KKT function for the standard Gaussian channel is -G_j(z)-h(φ)-C(A_j) (in nats); the analytic continuation uses the constant noise entropy. It and all its derivatives consequently converge locally uniformly. This independently verifies the continuity input in Appendices B.1–B.4 of Barletta–Dytso. In particular a separate posterior-mean computation is unnecessary for continuity of the second derivative once this holomorphic argument is established.

**Boundary of the deduction.** Neither weak convergence nor uniform holomorphic convergence alone excludes merging/splitting of real zeros or a change in atom count; the multiplicity/variation-diminishing and transition arguments are still needed. For example, the polynomials z²-t converge locally uniformly to z², while two distinct real zeros coalesce as t decreases to zero.

## 3. Gaussian smoothing: an independently proved local mass implication

Use the Fourier convention hat f(ξ)=∫exp(-iξx)f(x)dx. Let μ be a positive locally finite measure, ω a positive integrable weight with 0<ω≤1, and ν=ω(μ-dx) a finite signed measure. Assume that σ=φ*ν is in L² and

    ||σ||₂ ≤ K exp(-c h²),  h≥1, c>0.                         (A)

This is the conditional upstream input in Li, equation (281), with the corresponding localized weight/measure. It is not inferred just from the original channel KKT conditions here.

Take L=(√c/2)h. The Gaussian Fourier transform and Plancherel imply

    ∫_{-L}^L |hatν(ξ)|dξ
      ≤ √(2L) exp(L²/2) ||hatσ||₂
      ≤ K √(4πL) exp(-7ch²/8).

Let k_L(u)=[sin(Lu/2)/(Lu/2)]², with k_L(0)=1. It is nonnegative, integrates to 2π/L, and equals (1/L)∫_{-L}^L(1-|ξ|/L) exp(iξu)dξ. Absolute integrability on the finite band and finiteness of ν justify Fubini, giving, for every x,

    ∫ k_L(y-x) ω(y)dμ(y)
      = ∫ k_L(y-x) ω(y)dy + ∫ k_L(y-x)dν(y)
      ≤ 2π/L + (K √(4πL)/L) exp(-7ch²/8).                 (B)

Thus if μ has an atom of mass a at x and ω(x)≥b>0, its mass is at most O_b(1/L)=O_b(1/h). This recovers the Fourier-to-atom step of Li's Appendix E-C, equations (281)–(294); for a weight sech((y-s)/(2h)) centered so that ω(x)=sech(1/2), b is uniform. The power h=(depth)^(1/3) gives the claimed depth exponent for this part of the proof. A separate bounded-depth mass estimate is needed near the boundary.

There is also a local crowding bound, useful even when there are no point atoms. For |y-x|≤1/L, k_L(y-x)≥[sin(1/2)/(1/2)]²>0. If ω≥b on that interval, (B) gives

    μ([x-1/L,x+1/L]) ≤ O_b(1/L).

For the above sech weight this lower bound on ω follows uniformly for h≥1. This is a mass bound, not an atom-count bound. Any arbitrarily large number of distinct atoms can share an arbitrarily small fixed total mass in the interval; consequently a count estimate cannot be inferred without further weight or spacing information. In particular (B) supplies no positive lower bound on individual masses.

## 4. What is verified, and what is not

- Independently derived: continuity of the exact optimizer/capacity and all compact KKT derivatives, with the uniqueness hypothesis justified by Gaussian injectivity; conditional Fourier/local-mass implication and the crowding extension.
- Corroborated with F6's pinned note: adjacent-minor identity for a strictly totally positive Gaussian kernel yields nonnegative mixed derivatives of log determinant, and translation invariance gives row and column sums equal to one. The argument using Cauchy–Binet and generalized Vandermonde determinants for positive ordered abscissae supports strict positivity; adjacent row/column minors give the required positive sign. This is not a proof of nonvanishing for arbitrary confluent determinants, and no new F6 credit is assigned to B6.
- Still open in this audit: full derivation of Li's localized exponential estimate (281), all half-cell and edge inputs, saturation/endpoint interpolation, complete phase and count argument; Fan's uniform contour/localization and mode-selection steps and their final count implication; the origin zero-count and transition arguments beyond the continuity step in Barletta–Dytso. The source's Proposition 7/8 estimates and Fan's corresponding gap estimates are dependencies, not certified lemmas of this audit.
- The two announced support-size asymptotics cannot be treated as independently established just because their constants coincide. No Lean compilation, PDF verification, numerical test, or external independent verdict is claimed by this supplement.

## 5. Precision for the companion CSP-0028 note

In Section 6 of csp0028_head_tilt_and_facial_load.md, read “All statements of Sections 1–5 apply” as applying to the **finite** statements with the face's own alphabet size, root, and graph. The fixed-parameter asymptotic conclusions do not follow automatically for sequences of changing faces; they require their respective uniform/fixed-parameter hypotheses. The finite inequalities and the inclusive-face valuation/leading-coefficient results are unaffected.
