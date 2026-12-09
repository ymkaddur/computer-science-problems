# Alberti–Sanna–Santacesaria — Inverse problems with a single random measurement

- Primary: https://arxiv.org/abs/2612.13517v1; https://arxiv.org/html/2612.13517v1.
- Submitted 8 December 2026, 17:07:23 UTC; qualifies for RECENT48 at the 9 December 21:54 UTC cut. The current arXiv abstract title says “measurement”; the v1 experimental HTML body heading says “experiment”.
- Theorem 2.5: for a countable union of `C^1` model pieces of dimension at most `d`, if equality of two responses at an input forces the input derivative of their difference to have rank at least `r`, then `m` independent nondegenerate Gaussian inputs identify every model element almost surely when `mr>2d`. For `mk>2d`, `k` independent scalar Gaussian measurements per response also suffice.
- Theorem 2.7 adds a tangent-rank condition and obtains Lipschitz stability on compact subsets of a `C^2` model manifold when `mr_s>2d` and `mr_t>2d-1`.
- Applications: one-current Calderón identification for positive `W^{2,∞}` conductivities in dimension `n≥3`; one small positive boundary datum for a semilinear Calderón-type PDE; one random input for injective time-invariant systems; one heat flux under stationary Calderón injectivity.
- Proof: implicit-function elimination of `r` Gaussian coordinates per experiment; the exceptional collision set has dimension at most `2d` inside a space of dimension `mr`. Appendix A transfers the stability theorem to sufficiently large finite-dimensional projections under rank conditions at a fixed reference input.
- Scope: identifiability, not noisy statistical estimation or efficient reconstruction. The pairwise derivative-rank hypothesis is the essential gate. It is an adjacent research direction for finite-state machine families, not a direct theorem transfer to CSP-0028.
