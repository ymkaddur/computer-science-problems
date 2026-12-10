# Uniform conditional-parity stability under multiplicative perturbation

Status: supplementary written lemma; independent review and formal verification pending.
This is a post-manuscript addition, not part of the preceding TeX source or its publication manifest.

## Precedent and precise transfer

Adler and Tang, [Efficient Mismatch-Tolerant Coding for Model-Driven Compression](https://arxiv.org/html/2612.14170v1), arXiv:2612.14170v1, submitted 9 December 2026 01:56:47 UTC, Proposition 1 and Theorem 1, use cancellation of the softmax normalization to bound conditional log-odds changes by twice the maximum logit perturbation. Their coding theorem uses helper bits and guarded intervals to make encoder and decoder agree. Those extra inputs are not available in the original BOS estimator. The following independent adaptation concerns the parity coin, not their coding theorem or empirical results.

Let M>=1, a_j=1/((2j-1)2j), A=sum_j a_j, and f_M(q)=(1-sum_j(a_j/A)(1-2q)^(2j))/2. In the parity machine f_M is the output-one probability of a trial conditional on its selected parent.

**Lemma.** Let p and p' be finite-alphabet laws on the same support with p'(x)=p(x)r(x)/Z for r(x)>0, Z=sum_x p(x)r(x), and exp(-eta)<=r(x)<=exp(eta). For a parent U of positive mass with both children of positive mass, let q and q' be the conditional probabilities of child one. Then

    |f_M(q')-f_M(q)| <= eta,

uniformly in M and in the parent mass. If one child has zero mass both probabilities agree at the same endpoint, so the bound still holds.

**Proof.** Write l=log(q/(1-q)), l'=log(q'/(1-q')). As in the conditional odds argument of the cited Proposition 1,

    exp(-2 eta) <= (q'/(1-q'))/(q/(1-q)) <= exp(2 eta).

Indeed the common normalization Z cancels, and each child mass is multiplied by a weighted average of r between exp(-eta) and exp(eta). Thus |l'-l|<=2 eta.

Write x=|1-2q|=tanh(|l|/2). At l != 0 the absolute derivative of f_M with respect to l is

    (1-x^2)/(4 A) * sum_{j=1}^M x^(2j-1)/(2j-1)
    <= (1-x^2)/(4 A) * sum_{j=1}^M x^(2j-1)
    = x(1-x^(2M))/(4 A)
    <= 1/2.

The equality is the finite geometric identity and the final bound uses A>=1/2. At l=0 the derivative is zero because f_M is an even polynomial in 1-2q. The mean-value theorem now proves the claim. No dependence on 1/p(U) occurs. No learned predictor is needed or evaluated.

For comparison, a uniform conditional bound proportional to additive TV distance of the original laws is impossible. Take p=(rho/2,rho/2,1-rho), p'=(3rho/4,rho/4,1-rho), 0<rho<1, with parent U={0,1}. Their TV distance is rho/4 but conditional probabilities are 1/2 and 1/4. The parity-coin mean difference is at least w_1/8>0 for fixed M, independent of rho. This refutes any bound C_M TV(p,p') for all parents and all rho with finite C_M. In contrast, the multiplicative perturbation contract protects the conditional odds uniformly.

The derivative is a mathematical proof tool; the machine uses only rational hazards and parity. This lemma concerns one conditional output distribution and does not by itself establish global risk under non-iid input, arbitrary additive perturbation, or implementation with bounded fair random bits. Parent-selection weights still need to be accounted for at the hierarchy level. It is an optional stability result, not a hypothesis of the principal BOS proof.
