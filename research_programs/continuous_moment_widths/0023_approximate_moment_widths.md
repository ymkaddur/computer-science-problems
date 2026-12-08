# A-CLAIM-0023 — Singular-value barriers for approximate continuous continuation codes

8 December 2026. Working proof, priority and independent review pending. Extends A-CLAIM-0012, C's exact ratio-continuation and noisy acquisition work, and the historical distinction between stored state and specified readers. Uses the classical Borsuk–Ulam theorem and singular-value decomposition. No claim that these classical tools are new.

## Model

Fix N atoms z_1,...,z_N and a finite set of Q active queries. For each query q use a positive kernel k_q and vector value v_q in R^d (d fixed for simplicity). For a weight vector w in the positive orthant let a_q(w)=sum_j k_q(z_j)w_j, b_q(w)=sum_j k_q(z_j)v_q(z_j)w_j. The current reader is o_q=b_q/a_q. Define the stacked moment matrix F with rows for a_q and every component of b_q. Let D be a compact set of admissible positive weights containing the closed Euclidean ball B(w_0,rho), rho>0. Assume for all w in D and queries q,
    0<a_min<=a_q(w)<=a_max, ||v_q(z_j)||<=V.
For each q assume two fixed legal append probes z_q^+, z_q^- with value separation delta_q=||v_q(z_q^+)-v_q(z_q^-)||>0, values also bounded by V. Choose their positive weights so that each adds precisely the same known kernel mass lambda>0 for that query. The two probes are alternative one-atom continuations of the same original history, not sequential updates and not required to have equal mass at other queries. They are legal independent of w. Let delta=min_q delta_q>0.

A continuous encoder E:D->R^s, with arbitrary decoders, must approximate every current reader and the two probe-continuation readers per query to Euclidean error at most epsilon. The decoder receives query and probe identity (including its appended atom and weight) as side information. No decoder continuity or linearity is required. This is an approximate sufficient-state problem, not an acquisition query-count model.

## 1. Stable identification of the moment vector

For w,w' with the same encoded state the two true outputs for each common probe differ by at most 2epsilon. Put y_q^±(w)=(b_q(w)+lambda v_q(z_q^±))/(a_q(w)+lambda). Then

    y_q^+(w)-y_q^-(w)=lambda (v_q(z_q^+)-v_q(z_q^-))/(a_q(w)+lambda).

Subtract the identical expression for w'. Triangle inequality gives

    |a_q(w)-a_q(w')| <= A epsilon,
    A=4(a_max+lambda)^2/(lambda delta).

Recover b_q=(a_q+lambda)y_q^+-lambda v_q(z_q^+). Each true y_q^+ has norm <=V, by positivity and convexity. Thus

    ||b_q(w)-b_q(w')|| <= B epsilon,
    B=2(a_max+lambda)+V A.

Consequently any encoder fiber has stacked moment diameter at most

    ||F(w-w')||_2 <= C epsilon,
    C=sqrt(Q(A^2+B^2)).

Only the two fixed probe outputs are needed for this implication; the current output is included in the guarantee but not in the proof. A query with constant value would not supply delta>0. Probe mass lambda=a_max minimizes (a_max+lambda)^2/lambda over positive lambda, if such probes are legal; constrained append masses must instead use their actual allowed value.

## 2. Nonlinear continuous dimension lower bound

Let sigma_1>=sigma_2>=... be the singular values of F. For any s<N, take the (s+1)-dimensional span H of the top right singular vectors. The sphere w_0+rho S(H) lies in D. By Borsuk–Ulam, the restriction of the continuous encoder to this s-sphere has two antipodal points with identical state (for s=0 the two-point sphere statement is immediate). Their difference is 2rho times a unit vector of H, and therefore its moment norm is at least 2rho sigma_{s+1}. Applying Section 1 gives the quantitative obstruction

    epsilon >= 2 rho sigma_{s+1}(F)/C.

Equivalently an epsilon-sufficient continuous state must have dimension at least the number of singular values strictly exceeding C epsilon/(2rho). This applies to nonlinear continuous encoders and arbitrary decoders, but not to discontinuous infinite-precision encodings or to a domain without the required ball. It is not a training-time or general bit-complexity lower bound. If F has deficient rank, zero tail singular values give no obstruction.

## 3. Matching spectral upper mechanism (up to stated constants)

Let W=max_{w in D}||w||_2. For the fixed support and query menu, store the first s left-singular coefficients of Fw (equivalently, a linear function of w). Reconstruct the stacked moment vector by its rank-s truncation. Uniform stacked error is at most E_s=W sigma_{s+1}. Each denominator and each numerator-vector error is at most E_s. If E_s<a_min, approximate denominators remain positive. For any query, current ratio error satisfies

    ||b/a - b_hat/a_hat|| <= (1+V) E_s/(a_min-E_s),

by writing b_hat=b+(b_hat-b), a_hat=a+(a_hat-a) and using ||b/a||<=V. The same estimate applies after either known append probe: add its exact moment contribution to the reconstructed original moment vector; the numerator and denominator errors do not change, the true denominator only grows, and the true ratio norm remains <=V. This uses the actual known append information and its kernel/value evaluation, not a free recovery of hidden inputs.

Thus a singular-value threshold controls both a nonlinear continuous lower bound and a linear constructive upper bound in this fixed-support finite-query model, with constants exposing domain inradius, mass floor, value bound and probe contrast. For arbitrary further appends on the same known atom support, the stored projection of Fw updates linearly; the bound applies whenever the updated weights remain in D. For appends outside the support, the same state can be updated by projecting their new moment contribution, but the stated tail bound need not hold unless the resulting family satisfies a separate approximation estimate. No unqualified uniform long-horizon guarantee.

## 4. Cost and source connections

The formation of F (kernel and value evaluations on the support), computation of the SVD or certified approximate subspace, storage of basis and singular coefficients, reading/encoding w, evaluation of compressed moments, append updates, division, and numerical certification are different costs. The inequality isolates a representation-dimension barrier, not a guarantee of savings after preprocessing. It makes the active-query hypothesis of 0012 quantitative: near-constant probe values give a small delta and weak mass identifiability even if the exact moment span has large dimension.

Author: Researcher A (AI-assisted mathematical working proof). Independent review and global priority remain distinct from the proof status.
