# Li — Gaussian support asymptotics via heat flow

- Primary: https://arxiv.org/abs/2612.10235; https://arxiv.org/html/2612.10235.
- Longguang Li, *Support Asymptotics of the Capacity-Achieving Input Distribution for the Amplitude-Constrained Gaussian Channel via Heat Flow*. Submitted 7 December 2026; v1 at the 10 December 2026 cut.
- Exact model: `Y=X+Z`, `Z~N(0,1)`, `|X|<=A`; `P_A^*` is the unique exact capacity-achieving input and `n(A)=|supp P_A^*|`.
- Theorem 1 states
  `n(A) = (3/(4 pi))(3 pi/2)^(1/3) A^(4/3) + o(A^(4/3))`
  for arbitrary amplitudes tending to infinity. Along saturated amplitudes it gives the frequency profile
  `A^(-1/3) q_A(Au) -> q_*(u)=((3 pi/2)(1-|u|))^(1/3)`
  in `L^1`, where `q_A=2 pi/g` for the local gap `g`.
- Corollary 1 gives the rescaled counting-measure density `q_*(u)/(2 pi)` and local gap asymptotics. Corollary 2 gives the local atom-mass asymptotic `p_i = pi/(A^(4/3)q_*(x_i/A))(1+o(1))` away from the midpoint and endpoints. Equation (171) is the exact count-frequency identity used to integrate the local law.
- The proof architecture follows two Gaussian heat evolutions, a phase constraint at the terminal contacts and a comparison that extends the cardinality law from saturated to arbitrary amplitudes.
- Status boundary: this is a recent primary preprint. The cardinality theorem exactly covers CSP-0015; the spatial and atom-mass profiles have the source's saturated-amplitude qualification. This note does not certify the proof, peer review, priority or canonical registry status.
