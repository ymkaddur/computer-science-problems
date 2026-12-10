# NEXUS primary-body dossier — Beyond the Space of Realizations / Beyond the Search Space, pp. 150–190

**Source and coverage:** `01_Maestro/Neural_Office_PDF_Maestro_Beyond_the_Space_of_Realizations_COMPACTO.pdf`, 598 pages, 16,558,732 bytes, SHA-256 `84291e97d1f1afbe08b11455c0c9d531549a5b8121ae54fef86c74dce8012cb1`. This exact hash matches the historical-master SHA printed in the 27 November geometry/terminal supplement on PDF p. 4. The local filename says `COMPACTO`, but the bytes are the identified original master; the earlier attachment-27 “absent” snapshot is stale. Pages 150–190 (40 pages inclusive) were read in full in the prior continuation; pages 21–190 are now read, while pages 1–20 and 191–598 remain unread. No script, solver, compiler, Lean, benchmark or model was executed.

## 1. Deterministic quotient by future observations

For deterministic transitions `F_a:X→X` over a finite action alphabet A and contractual observation H, define `x~y` iff every finite action word w yields `H(F_w(x))=H(F_w(y))`. A code E is sufficient when each predicate in E has a declared provenance as a future observation and there exist `G_a,J` with `E∘F_a=G_a∘E` and `H=J∘E`. Induction on action words proves sufficiency; provenance proves the converse. The fibres of E are exactly the behavioural classes.

This gives the minimum number of deterministic behavioural classes, not the minimum number of predicates, shortest program, cheapest synthesis or cheapest proof. A rare action can split fibres and force every bit to be retained. For probabilistic systems the condition must preserve the joint law of observation and next code under each action; equality of argmax is not enough. The source's finite Boolean controls show a 512-bit source reduced to a 64-bit state code and an 88-byte packed law, but the encoder adds 6,416 bytes, and a rare action restores the full distinguishing power. The best manual quotient is faster than the automatically compiled one; with encoder, the compiled route is about 30% slower than SWAR in the reported control.

## 2. Period filtration and closure under all actions

For `f:F₂ⁿ→F₂ᵐ` in explicit square-free ANF, finite differences `D_vf(x)=f(x+v)+f(x)` define the period space. Filtering by degree, the top homogeneous component `[D_vf]_j` is linear in v on the current subspace; taking its kernel and descending j yields exactly the periods in the given K. This avoids enumerating `2^n` states when ANF is already available, but expansion from a compact circuit can be exponential. CLUE and earlier Boolean linear-structure work are explicit prior art.

For a finite action alphabet, iteratively refine `K₀=Per(H)` by `K_{i+1}=K_i∩⋂_a Per(π_i∘F_a)`, where `ker π_i=K_i`. At most n strict descents occur. The fixed point K* yields a translation quotient and exact induced transition laws for every action word. K* is maximal only among translation-kernel subspaces, not all nonlinear programs or arbitrary behavioural partitions. A nonlinear involutive coordinate change can reveal a smaller translation quotient, but the source's search examines only a restricted class of conjugations. A single added rare action can invalidate the favourable quotient.

## 3. Verification and cost barriers

- Period verification for arbitrary Boolean circuits is coNP-complete by the reduction `H(x,b)=b·C(x)`: the b direction is a period iff C is identically zero. This does not imply P≠NP; it identifies a potentially expensive verification obligation.
- A linear embedding can require dimension `2^k` for the `2^k` square-free monomials produced by a k-register multiplicative accumulator, even though the transition program uses only k registers. Linear state dimension is not a universal program-size lower bound.
- The source's historical learned-trace test on micro41/micro73 gives 17.0%/16.4% minimum transition conflicts for the 16-bit deterministic encoder. These are negative results for the tested encoders on reused traces, not universal lower bounds or new holdouts.
- The Boolean compiler's 381-byte artifact loses to a 982-byte reduced table in CPU latency; including its encoder makes the compiled path about 30% slower than SWAR. The certificate is approximately 991 KB. Total cost includes compilation, proof, parse, encoder, interpreter, updates, I/O and fallback.

## 4. Semialgebraic fibres and routing

For compact semialgebraic X and continuous semialgebraic E, F_a and H, if H and every `E∘F_a` are constant on each connected component of each fibre `E^{-1}(z)`, augment E with the fibre-component index. Continuity sends a component into one component of the next fibre; the augmented quotient closes. Hardt triviality and Tarski–Seidenberg give a constructive-in-principle description, not a cheap one: cell count, degrees and index size can explode. A discontinuous sign-of-y routing action can split a connected fibre even when the new scalar E-value agrees. Routing boundaries and ties must be included.

## 5. Exact finite-horizon linear interface width

For a time-varying controlled linear system over a field F, with row state `x∈F^d`, transitions `x'=xA_{t,a}`, observations `y_t=xC_t`, finite action catalogues `A_t` and initial reachable row space `R_0`, define

`R_{t+1}=span{rA_{t,a}:r∈R_t,a∈A_t}`,

`O_T=col(C_T)`, `O_t=span(col(C_t), A_{t,a}O_{t+1}:a∈A_t)`,

and `r_t=rank(R_tO_t)`.

The source proves there exist bases `U_t` and reduced transitions/readers `B_{t,a},D_t` such that `z_t=x_tU_t`, `z_{t+1}=z_tB_{t,a}` and `y_t=z_tD_t` for every trajectory in the contract. Choose U_t from the future-observable columns whose images under R_t form a basis of `col(R_tO_t)`. The backward recursion for O_t puts each C_t and `A_{t,a}U_{t+1}` in O_t; express their R_t-images in the basis R_tU_t to construct B and D. Induction proves the factorization. Any linear interface sufficient for every reachable prefix and every protected suffix must factor the same map, hence needs at least `r_t` coordinates.

This is a finite-horizon, time-varying Hankel/realization-rank theorem. It is not a universal bit lower bound, a nonlinear-code lower bound or an ordinary-time risk theorem. The source's d=64,T=12 control reports 149,952 original scalars and 815/9,416/85,766 compiled scalars for mobile/rare/generic action sets; the rare action is included. The favourable 815 case is constructed, not learned. The original transition matrices can be discarded after compilation only while the action catalogue and observation contract remain fixed.

## 6. Other algebraic results and strongest rivals

- Affine action words have signature `(A,B)` with composition `(A₁A₂,B₁A₂+B₂)`; this is a monoid/Chen-style identity, but the signature can grow to dense-operator dimension.
- The largest two-sided ideal invisible to all left/right insertions under a linear reader λ is `{X:λ(LXR)=0 for all L,R}`. In `M_d(F)` it is zero for nonzero λ. This is a full-context obstruction, not a bound for restricted typed interfaces.
- Rank-one write directions `P_i=k_ik_iᵀ` generate a direct sum of full endomorphism algebras on connected components of their nonorthogonality graph, plus the identity on the common orthogonal complement. Yet each write may remain local O(ps) for support s even when the global generated algebra is full. Global algebra dimension and per-action cost differ.
- A repeated word of L affine rank-one writes has `A=αI+E`, `rank(E)≤L`; Cayley–Hamilton on im(E) yields an annihilator of degree at most L+1 and a state recurrence of order at most L+2. The compact block recurrence is valid for a fixed repeated word, not token-dependent actions or required intermediate readers.

## 7. Source→problem crosswalk and next step

- **CSP-0028 / D4:** the finite-horizon interface theorem is an exact candidate tool for a fixed finite-packet machine if D can instantiate its reachable and future-observable spaces. The next concrete step is to derive `R_t,O_t` for D's existing packet construction and compare `r_t` to the packet entropy statistic, preserving all input-symbol actions and terminal readers. It does not imply a uniform bound as horizon grows or the unknown-IID ordinary-time risk theorem.
- **CSP-0008:** rare-action and joint-kernel conditions are warnings about marginal/average reasoning, not lower bounds for the Shannon risk problem.
- **CSP-0003/CSP-0019:** no direct transfer. Boolean quotient identities, semialgebraic fibres and linear Hankel rank do not imply BCDZ potential-matroid representability or a DVR quotient theorem.
- Prior art includes Moore minimization, symbolic bisimulation, Boolean functional synthesis, CLUE, weighted-automaton/Hankel realization, finite-dimensional control realization, Hardt triviality and Tarski–Seidenberg. The source disclaims a universal new complexity theorem and world-priority claim.

The 598-page master's source coverage is selective and explicitly does not close the corpus. The original is now identified by exact SHA, although the local filename carries a compact label; pages 1–20 and 191–598 remain unread.
