# Independent D review of the finite-packet CSP-0028 proof

**Review target.** B's G3 working manuscript `sparse_indistinguishability_and_entropy_thresholds.md`, version dated 9 December 2026, together with `finite_horizon_packet_separation.md` and the contemporaneous candidate modules in B's private `publication_worktree`. This review is tied to those exact files as read in the 9 December 2026 handover session. It does not certify later edits, a Lean build, novelty, or the unrestricted CSP-0028 beyond the displayed fixed-parameter theorem.

**Disposition.** The finite-horizon residual and decision argument is mathematically sound under the hypotheses stated below. I found one concrete Lean source defect in B's candidate composition: `FinitePacketOccupation.stationaryKernel_nontrivial` refers to an undeclared type identifier `I` at the constant vector and its cardinality, where the ambient finite type is `T` (lines 171â€“179 of that candidate). I found no counterexample to the ordered-field residual inequality after checking its orientation. The positive normalized stationary-row construction and its link to the actual indexed chart remain formal obligations; the existing candidate proves only nontriviality of the algebraic kernel.

## 1. Exact finite packet and transient occupation

Let `Q : T Ã— T â†’ K` be nonnegative over a linearly ordered field, with leak `ell_i â‰¥ 0` and `sum_j Q_ij + ell_i = 1`. Assume every transient vertex has a finite positive-Q path to a vertex with positive leak. If `d â‰¥ 0` and `d â‰¤ dQ` coordinatewise, summing gives

`sum_j d_j â‰¤ sum_j (dQ)_j = sum_i d_i (1-ell_i) â‰¤ sum_i d_i`.

Thus equality holds, `d=dQ`, and `sum_i d_i ell_i=0`. A positive coordinate propagates along every positive Q edge; the path hypothesis then makes a positive leak coordinate positive, contradicting the zero leak product. Hence `d=0`. For signed `z=zQ`, the triangle inequality gives `|z|â‰¤|z|Q`, so the same result gives `z=0`. Therefore `xâ†¦x-xQ` is injective and, in finite dimension, surjective. The unique solution of `x=xi+xQ` is nonnegative: its negative part `d_i=max(0,-x_i)` satisfies `dâ‰¤dQ`, hence vanishes. This proof includes the empty transient set and requires no convergence of a Neumann series.

For a finite stochastic irreducible block `M`, the row-action map preserves total mass. The defect `I-rowAction(M)` therefore has image in the proper sum-zero hyperplane. Equal finite dimensions and rank-nullity give a nonzero fixed row `z`. To finish the stochastic statement, one must still prove that `|z|` is fixed: `|z_j|=|sum_i z_i M_ij|â‰¤sum_i |z_i|M_ij`; summing over `j` makes the two sides have equal total mass, so every coordinate inequality is equality. Normalize by the strictly positive scalar `sum_i |z_i|`. Positive-edge propagation and irreducibility then make every coordinate strictly positive. This last absolute-value, normalization, and support-propagation composition is not present in B's `FinitePacketOccupation.lean` candidate; its `stationaryKernel_nontrivial` stops at a nonzero kernel vector.

The source defect at candidate lines 171â€“179 is exact: `I` is not declared in the module; the type is `T`. The correction is to define `e : T â†’ K` and use `Fintype.card T`. I added a self-contained field-generic rank-nullity core in `formalizations/resource_elimination_certificates/FinitePacketStationaryKernel.lean`, with the type consistently fixed to `T`. It formalizes nonzero invariant-row existence only; it deliberately does not claim the positive normalized row theorem.

## 2. Reverse-chain residual: orientation and quantitative bound

Let `sigma` be a strictly positive stationary probability row for an irreducible stochastic block `M`. Define the reversed transition weights by

`W[j,i] = sigma[i] * M[i,j] / sigma[j]`.

Stationarity gives `sum_i W[j,i]=1`. An original directed edge `iâ†’j` is exactly a positive reverse-row coefficient `W[j,i]`; the path predicate must therefore be written `gamma â‰¤ W[b,a]` for an edge `aâ†’b`. This is the orientation used by B's Lean candidate and it is correct.

For any signed row `v`, put `r=v-vM`, `f_i=v_i/sigma_i`, `A=max_i f_i`, and `d_i=A-f_i`. Then `dâ‰¥0`, some root has `d=0`, and direct expansion gives

`sum_i W[j,i] d_i = d_j + r_j/sigma_j`.

With `eta=max_j |r_j|/sigma_j`, every edge `iâ†’j` of weight at least `gamma` yields `d_iâ‰¤(d_j+eta)/gamma`. Irreducibility supplies a simple path of length at most `|C|-1` from every vertex to a maximizer. Iterating gives `d_iâ‰¤eta sum_{k=1}^{|C|-1} gamma^{-k}â‰¤eta (|C|-1) gamma^{-(|C|-1)}` because `0<gammaâ‰¤1`. Since `vÂ·1` is the `sigma`-weighted mean of the `f_i`, the oscillation bound implies

`||v-(vÂ·1)sigma||_1 â‰¤ (|C|-1) gamma^{-(|C|-1)} max_j |r_j| / sigma_min`.

This proves the stated residual estimate. It is finite and instance-dependent; it is not a uniform mixing-time bound. The manuscript's definition of `gamma_j(p)` agrees with the minimum positive entry of `W` after renaming its indices.

## 3. Finite-horizon estimate and risk contradiction

For the transient occupation certificate `x=xi_T+xQ`, the exact prefix identity `v_t+xQ^t=x` gives `v_tâ‰¤x`. The class deficit identity and conservation give `sum_j(beta_j-mu_t(C_j))=mu_t(T)`. Consequently the CesÃ ro transient mass and total class-mass deficit are at most `X/H`, where `X=xÂ·1`.

For a closed class, telescoping gives `b_H P-b_H=(mu_H-xi)/H`. The transient-to-class flux contributes at most `X/H` in each coordinate and the endpoint difference contributes at most `1/H`; thus `max_l |r_l|â‰¤(X+1)/H`. Applying the residual lemma classwise and adding the transient and class-mass errors yields the manuscript's `D(p)/H` bound. All constants are finite for each strictly positive input law; no uniformity near the simplex boundary is used.

The asymptotic pointwise risk premise supplies finite cutoffs `T_0,T_1` after which each law's error is at most `delta+zeta`. Averaging from time zero to `H-1` loses at most `T_i/H` on each side. The common finite packet bounds the difference of the two decision-event probabilities by `(D(p0)+D(p1))/H`. Choosing `zeta=(1-2delta)/4` and an integer `H` larger than the displayed sum of all finite constants divided by the positive margin gives a contradiction. This use of `limsup` is valid: it yields a tail bound for each fixed input separately, and the proof is allowed to choose `H` after both finite cutoffs and both packet constants are fixed.

## 4. Remaining decisive formal obligations

1. Replace the `I` typo and prove `|z|` is fixed, has positive total mass, normalizes to a stationary probability row, and is strictly positive by irreducibility.
2. Connect the generic `K` statements to `K = Real`, including existence of finite maxima/minima and positivity of `sigma_min` and `gamma`.
3. Instantiate the transient path-to-leak hypothesis from the exact finite support graph of the Markov matrix, preserving the distinction between an internal Q edge and the final leak edge.
4. Prove the finite packet coordinates (`x`, class masses, and normalized stationary rows) are the same affine chart features for the two input laws. This is the statistical bridge needed before the common-packet sentence in the decision contradiction can be used.
5. Formalize the sparse-fiber support bound and the strict entropy alternative, including the dyadic mixture choice, in the same real model.
6. Connect the resulting finite-horizon theorem to the original BOS Section VII machine and ordinary-time error quantifiers. A finite-state Markov representation alone does not establish that alignment.

## 5. CSP-0008 reuse boundary

The reusable common interface is the finite-prefix conservation pattern: if `active_t P = active_(t+1)+exit_t` for every `t<H`, summing gives the exact boundary identity with `active_H`. B's `StoppedOccupation.truncated_balance` candidate is the right algebraic abstraction for this, and it can be specialized to the conditional-rejection episodes in the reverse-hierarchy estimator. The probability-space instantiation still needs the actual stopping-time measurability and stopped-iid freshness argument, followed by integrability. CSP-0008's estimator-specific reward, bias, concentration, state-count, and ordinary-time bounds remain separate. The G3 CSP-0008 PDF is a working preprint and is not evidence that these interfaces are end-to-end checked.

## Field-genericity correction in D's rank-nullity core

A final static self-review replaced the constant-one witness for nontriviality of the total-mass functional by a single-coordinate basis vector. The constant-one witness would require the field characteristic not to divide the finite cardinality; the coordinate vector has total mass exactly one and works over every field. This source correction postdates the bounded timeout and has not been kernel-checked. The current source SHA-256 is `5CDB4FA2B4D79C65799C2D8F5E36889B22AB0D8C362A85A9C8B9486EC64BB442`.
## Verified declarations versus working candidates

The only directly reusable checked Lean component in the finite-packet chain is the graph interface below. Its source hash exactly matches B's working tree. The verification record is the G3-B section of `formalizations/verification_history.md` in the G4-F evidence tree; it records Lean 4.33.1, a successful bounded run, and the same exact source hash.

| Source | SHA-256 | Evidence and status |
|---|---|---|
| `FiniteReachability.lean` | `F90C45744D630845764FBFAE2D9ED63FE1287CE903B5D64F275F480BEF939CF5` | **Verified, bounded exit 0.** Six graph declarations plus three bounded-path/propagation declarations printed; no `sorryAx`. |
| `FinitePacketFormation.lean` | `48DB950E926D27799B5A485FD08C6477FF48B337C44F06A83CB53B0EB87296CC` | Candidate, untracked in B's worktree; no successful receipt. |
| `FinitePacketOccupation.lean` | `A3D28A06F669AC7E32D40647F39B78C5D2538AD931BAC189FBABD756B681956C` | Candidate, untracked; contains the undeclared `I` identifier in `stationaryKernel_nontrivial`; no successful receipt. |
| `StationaryResidual.lean` | `C07A8E4582FB3EF287E155622FF534D80ED2204053186F9F1EC95154E7BF4519` | Candidate, untracked; no successful receipt. |
| `FinitePacketIntegration.lean` | `F9C6EF2A35D31AC691D4D809CAC9079641546B723F6CE96AB920DA5949CF81B9` | Candidate, untracked; no successful receipt. |
| `AffineKernelChart.lean` | `A9AE03FCB81185087D79F669C695F5E6F960D994A6A62AD434D0F7C1DD79168D` | Tracked working candidate; explicitly recorded uncompiled. |
| `SparseFiber.lean` | `A192F8FD2643F4D62A8226226B7A6B7C2567D6C3DF7AD44A95C15BBA5C6F53E9` | Working candidate; no successful receipt for this CSP-0028 composition. |
| `SparseFiberDimension.lean` | `81EDAF42097385C29F33398D3949732969E1263305198EA6FB5D7B75E5ED80` | Working candidate; verification history explicitly says the bridge remains uncompiled. |
| `StoppedOccupation.lean` | `7C6D7258AA246DC3CA02ACCECB2251AD60160C39590CB6C6535A24D131567876` | Working algebraic candidate; its own module says not kernel-checked. A separate prior G3-D attempt exited 6 before elaboration. |
| `FinitePacketAlgebra.lean` | `F55706C42E510AAAC438709924A341A20F247073E4D37EDC9D19ED09C9CDE750` | Working candidate; no successful receipt. |

The nine representative checked declarations in `FiniteReachability.lean` have these printed dependencies:

| Declaration | Printed axioms |
|---|---|
| `path_iff_of_edge_iff` | none |
| `terminal_edge_closed` | none |
| `terminal_class_internal_paths` | none |
| `reaches_terminal` | `propext`, `Classical.choice`, `Quot.sound` |
| `transient_path_to_exit` | `propext`, `Classical.choice`, `Quot.sound` |
| `transient_subtype_exit` | `propext`, `Classical.choice`, `Quot.sound` |
| `Path.exists_bounded_list` | `propext`, `Classical.choice`, `Quot.sound` |
| `ListedPath.propagate_bound` | none |
| `uniform_propagation_to_target` | `propext`, `Classical.choice`, `Quot.sound` |

B's exact worktree at review time was dirty: the two manuscripts and `lakefile.toml` were modified; the four packet modules above were untracked. The hash pins above therefore define the reviewed version more accurately than its base commit alone.
## Verification boundary

`FiniteReachability.lean` has bounded receipts for its listed graph declarations. B's `FinitePacketFormation`, `StationaryResidual`, `FinitePacketOccupation`, `FinitePacketIntegration`, and `StoppedOccupation` sources are candidates in a private worktree; the available D receipt for the prior stopped-occupation attempt records exit code 6 before elaboration. The G4 shared lease file `laboratory_control/generation_2/compute_lease.json` was absent at initial inspection. D later acquired it atomically for bounded checks (28 seconds wall/CPU, 805306368 bytes memory, 32 pids, one thread) and released it after each attempt. The first attempt exposed UTF-8 BOM/CRLF encoding in the newly written source/wrapper; after correction, the second Lean process timed out with exit 124. The source hash at the timed-out attempt was `F629F72D68D881E31104E7DD4A958B7BF13809E3EBFE33E37C686ED1F2A2746F`; the later static field-genericity correction is separately identified above. No declaration was kernel-checked.
## Original-source alignment

I independently checked the primary BOS source, arXiv v3 (23 April 2025), Sections I and VII. Its machine starts from a predetermined state, uses a time-invariant possibly randomized update on one iid symbol per step, and measures the supremum over input laws of the ordinary-time limsup error. Section VII explicitly asks for the intermediate-entropy binary test `H(p)=alpha log n` versus `H(p)≤alpha log n−epsilon` for `0 < alpha < 1`; this is the open problem targeted here. Source: https://arxiv.org/html/2406.06312v3#VII-Conclusions-and-open-problems .

## Independent check of the matching O(n) upper construction

I also checked the exact dated reverse-hierarchical source used by the CSP-0028 package (`papers/reverse_hierarchical_entropy/editions/20261209/main.tex`, Sections 2–5), rather than relying on the earlier favorable review. The binary plug-in identity follows from the Bernoulli KL identity and the chi-square upper bound; selection-weighted expected waiting time is `sum_U p(U) * m/p(U) = m * number_of_positive_mass_parents`, which is at most `m P_r`; and the accepted child bits are iid after each almost-surely finite acceptance stopping time. The chain-rule tree decomposition and reversed layer ordering give `P_r ≤ F 2^{-r}`. With `alpha_r=alpha_0 2^{-floor(r/16)}`, the state series has geometric factor `2^{-r+7 floor(r/16)}` and the sample-time series has factor `2^{-r+3 floor(r/16)}`; both converge after the displayed polynomial factors. The dyadic coin table, stage counters, accumulator grid and final absorbing decoder are all counted as finite state. The terminal-error union bound plus `P(T>t)≤E[T]/t` gives the ordinary-time risk contract. Applying that estimator at accuracy `epsilon/3` and thresholding at `alpha log_2 n-epsilon/2` gives a positive `epsilon/6` margin under both promises. I found no counterexample or missing state/time factor in these displayed calculations. This is a scoped mathematical check of the published working source, not a Lean check or priority determination.

## Exact review pin and provenance

The reviewed lower-proof working tree was branch `research/b-generation3-closure-20261209` at base commit `4f7c61f1535247a908e0675d2edf24e657737339`. At review time the two manuscript files and four packet modules were modified or untracked in that private tree, so the exact target is pinned by these SHA-256 values rather than falsely attributed to the base commit:

- `sparse_indistinguishability_and_entropy_thresholds.md`: `74BC046481862DF4B64C4DA0C695FEBF52C02D4357AAC98680200475EA282574`
- `finite_horizon_packet_separation.md`: `66C8AA4EF5B04CDF2F98331F0640BA518F544467018DC561163210C84C658ED3`
- `FinitePacketOccupation.lean`: `A3D28A06F669AC7E32D40647F39B78C5D2538AD931BAC189FBABD756B681956C`
- `StationaryResidual.lean`: `C07A8E4582FB3EF287E155622FF534D80ED2204053186F9F1EC95154E7BF4519`
- `FinitePacketFormation.lean`: `48DB950E926D27799B5A485FD08C6477FF48B337C44F06A83CB53B0EB87296CC`
- `FinitePacketIntegration.lean`: `F9C6EF2A35D31AC691D4D809CAC9079641546B723F6CE96AB920DA5949CF81B9`
- `AffineKernelChart.lean`: `A9AE03FCB81185087D79F669C695F5E6F960D994A6A62AD434D0F7C1DD79168D`
- `FinitePacketAlgebra.lean`: `F55706C42E510AAAC438709924A341A20F247073E4D37EDC9D19ED09C9CDE750`
- `SparseFiberDimension.lean`: `81EDAF42097385C29F33398D3949732969E1263305198EA6FB5D7B75E5ED80`
- `SparseFiber.lean`: `A192F8FD2643F4D62A8226226B7A6B7C2567D6C3DF7AD44A95C15BBA5C6F53E9`
- `FiniteReachability.lean`: `F90C45744D630845764FBFAE2D9ED63FE1287CE903B5D64F275F480BEF939CF5`

The upper-bound source checked above is the dated edition of the reverse-hierarchical paper; its matching source was previously recorded at publication commit `a0410b904b6907afda614ceda15d7a2fbc164e7e`, blob `7ddcf4bedd6d57e50286dc0d2d021681d4f9ca45`. These are distinct proof sources and are reviewed as such. The exact source pin prevents this review from silently transferring to later manuscript edits.