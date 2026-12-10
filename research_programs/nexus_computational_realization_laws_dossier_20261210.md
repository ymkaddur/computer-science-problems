# NEXUS primary-body dossier — Beyond Computational Realization Laws (27 November 2026)

**Source:** attachment 25, *Neural Office NEXUS Data Movement Maestro Reconciliado*, PDF pp. 126–138 (13-page report, all pages read). PDF pp. 139–140 are a separate two-page continuity/custody note and were read. The report distinguishes deductions `[D]`, prior reported results `[R]` and binary/documentary checks `[V]`; this dossier preserves those distinctions. No experiment or script was executed by F4.

## Exact mathematical results

1. **SwiGLU gate-pair cancellation.** `SiLU(t)−SiLU(−t)=t` decomposes a finite bias-free SwiGLU sum into a quadratic part and a nonpolynomial part. For each nonzero gate class `g∼−g`, define `M_+=Σ_{g_j=g}d_j u_jᵀ`, `M_-=Σ_{g_j=−g}d_j u_jᵀ`. If `M_++M_-=0`, the class's SiLU term cancels exactly, leaving a quadratic contribution.
2. **Pole obstruction.** Within finite homogeneous bias-free sums of the same SiLU gate family, equality to a polynomial on an open real set forces `M_++M_-=0` for every nonzero gate class. The proof uses meromorphic poles and a generic ray. It does not cover biases, other activations, arbitrary circuits, new routers, discrete-state programs or approximate equivalence.
3. **Polynomial approximation.** The report states `|SiLU(t)−t/2−t²/4|≤|t|⁴/48`, yielding a cubic law with a residual bound after multiplication by the linear action. A 5-variable, 4-output example uses 224 coefficients. Reported fitted-polynomial KL is `3.06524e−5`, better than PTQ4 but worse than PTQ8 (`4.06991e−6`); eight greedy decisions are wrong on the full finite domain. The bank is a character-classification toy, not a reasoning model or LLM.
4. **Finite greedy decision diagram.** A deterministic greedy policy on 1,024 contexts is represented by 56 multi-valued decision nodes (190 bytes) after testing 120 variable orders. The 190-byte program preserves the deterministic greedy action and context update on all 1,024 contexts; it does not preserve logits, sampling distribution or stochastic behavior. The `[V]` receipt reconstructs the binary and checks 32,768 transitions; it does not rerun the original search or teacher.
5. **Mode-conditioned observable quotient.** For a finite directed mode graph, `O_q=span(row(C_q)∪⋃_{e:q→r}O_rA_e)` is the least family of row spaces closed under all legal future transitions. A basis `P_q` gives exact reduced updates `z'=T_e z+P_rB_eg` with `P_rA_e=T_eP_q`. This is minimal among linear interfaces for all initial states/readers/edges in the declared finite graph. A new legal mode, controller statistic or initial state can increase the quotient.
6. **Impulse-response memory law.** If `k_j=CA^jB` satisfies a recurrence of order r on the reachable Krylov subspace, the linear system has an r-dimensional effective realization. The recurrence must also be checked against permitted initial states; an unexcited initial mode is a counterexample to relying only on impulse data. Reported F101 orders 5/6/32 are constructed controls, not GDN measurements.
7. **Tree conservation and fixed readers.** A weighted-tree Ollivier-curvature identity yields `Σ_eκ_e=−2Σ_e(1−s_e)_+≤0` under the declared conductance/measure convention. The fixed-reader identity `qᵀz=hᵀy+(Bh)ᵀv`, with `h=(I+BᵀB)^{-1}q`, avoids reconstructing z but requires storing the reader coefficients. Neither is a general neural theorem.

## Reported evidence and limits

The report explicitly says the 1,024-context diagram is discovered by evaluating the full finite domain; this does not scale automatically. The polynomial fit's mean KL does not imply trajectory preservation. The mode quotient's 32→4 examples are constructed finite controls; a third adversarial mode restores dimension 32. The F101 memory orders are not learned GDN traces. The 330-tree and 4,096-reader checks are reported historical results, not rerun by F4. The report's 500B/1T requirements remain open and no H1/H2/HKV/L-plus/E0/E1/E2 production validation is claimed.

## Crosswalk

- CSP-0028/D: finite mode-conditioned quotient is a possible exact preprocessing lemma if the actual machine has a finite known mode graph and all readers/controls are included. It does not solve the unknown-IID ordinary-time risk theorem.
- CSP-0008/C: full trajectory and rare initial-mode caveats only; no Shannon risk bound.
- CSP-0003/E and CSP-0019/A,B: no direct theorem transfer.

F4 did not execute scripts, Lean, solvers, compilers, benchmarks, models, inference or training. The 13-page report itself marks external source coverage as selective and historical experiment figures as inherited.
