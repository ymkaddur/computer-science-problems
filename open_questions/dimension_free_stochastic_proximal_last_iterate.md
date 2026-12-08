# Dimension-independent stochastic proximal-point last-iterate bound

Status: externally posed open question, provisionally supported by the primary source; not a new conjecture or a confirmed portfolio addition.

Cesari and Colomboni, Optimal Last-Iterate Learning Rates for Stochastic Subgradient and Proximal Point Methods with Constant Stepsizes, arXiv:2612.11644v1 (7 December 2026), https://arxiv.org/html/2612.11644v1, Sections 2–3 and 4.4. For the source's i.i.d. convex G-Lipschitz samplewise losses on a nonempty closed convex domain of diameter D, consider exact stochastic proximal steps with constant stepsize eta>0 and deterministic initialization. Does there exist an absolute C independent of dimension and horizon such that E[population excess risk at W_n] <= C(D^2/(n eta)+eta G^2) uniformly in that model?

The source establishes dimension-dependent optimal last-iterate rates and asks this stronger dimension-free question explicitly. The deterministic proximal bound and stochastic noisy-subgradient-oracle lower bounds concern different contracts and do not resolve it. A possible route is dimension-free control of samplewise proximal replacement under population continuation. Independent review, deduplication and subsequent-status search remain necessary; no resolution is claimed.
