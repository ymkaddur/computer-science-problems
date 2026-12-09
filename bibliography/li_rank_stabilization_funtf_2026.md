# Dongwei Li — Rank Stabilization for Sparse Coordinate Completion of Unit-Norm Tight Frames

- Primary source: https://arxiv.org/abs/2609.33388v1 (submitted 27 September 2026; math.CO).
- HTML: https://arxiv.org/html/2609.33388v1.
- Main result: for `d>=4`, `R>=N_d=binom(d+1,2)-1`, and a missing-pair pattern in which every partially observed column has exactly two missing coordinates, the missing-pair Jacobian matroid equals a Rado matroid from explicit local subspaces. Its rank is `min_{T subseteq S}(|S\T|+rho_d(T))`, with `rho_d(T)=v(T)(2d-v(T)+1)/2-c(T)`, and the generic completion-fibre dimension is the complementary defect.
- Proof ingredients: local commutator subspaces in `Sym_0(d)`, a graph-component centralizer count, a transversal–graphic matroid partition, zero-coordinate moment submersion, critical-length realization and extension by fully observed columns.
- Negative boundary: common-rotation dependencies for repeated single missing pairs imply `R_stab(d)>=2d-1`; a Rado upper bound is not automatically attained below stabilization.
- Strongest antecedent: Bernstein–Farnsworth–Rodriguez, *The algebraic matroid of the finite unit norm tight frame variety*, J. Pure Appl. Algebra 224 (2020), 106351, DOI 10.1016/j.jpaa.2020.106351; arXiv:1812.10353. Their higher-dimensional results are partial; Li supplies the arbitrary missing-pair rank formula under high redundancy.
- Scope: not a theorem for generic rank-two rectangular matrix completion, and not a polynomial-bit oracle for E's shared-coordinate affine-circuit rank problem. F4 transfer is a conditional proof-architecture transfer only.
