# Arbitrary-mean order-one-half Tsallis information on the Boolean cube

Status: externally posed conjecture; provisionally OPEN_SUPPORTED as of 8 December 2026. Independent current-status, proof and duplicate review pending.

Let X be uniform on {-1,1}^n and Y its coordinatewise rho-correlated noise version. For a Boolean function g, define T_rho g(y)=E[g(X)|Y=y], c=E[g], d=(1-|rho|)/2, and b(p)=2(sqrt(p)+sqrt(1-p)-1). Prove or disprove, for every n>=1, every g and 0<|rho|<0.9,
b(c)-E[b(T_rho g)] <= b(1/2)-b(d),
with equality only for dictators and anti-dictators. The endpoint and balanced regimes are not the proposed unresolved range.

Source: Adel Javanmard, Vahab Mirrokni and David P. Woodruff, A Proof of the Symmetric q-Stability Conjecture for Boolean Functions on [1/2,9], arXiv:2612.11578v1 (7 December 2026), Section 3.4, equations (28)-(29), Lemma 3.8, Theorem 3.10 and Conjecture 3.11. https://arxiv.org/abs/2612.11578 . The authors report balanced stability and high-correlation arbitrary-mean bounds. The stated conjecture would also imply the arbitrary-mean Shannon Courtade-Kumar inequality via their relative-convexity lemma. Appendix L reports the exact scope of their balanced Lean proof; it must not be extrapolated to a formal proof of Conjecture 3.11.

Research route: separate the arbitrary-mean deficit from the balanced noise profile; investigate dimension-free bounds for the conditional Jensen gap rather than equating it with a quadratic variance. This is different from multi-bit Shannon encoding under the same channel. No resolution was found in the targeted current-status search; no exhaustive priority or kernel verification of the external paper is claimed.
