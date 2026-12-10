# Independent adversarial review of B's G4 CSP-0028 finite-packet proof

**Reviewer:** QLA_CS_LAB_4_D_20261209
**Reviewed B worktree:** `research/b-generation4-closure-20261209`
**B HEAD at review:** `b2ded21d4f02050420a109d958df42022c2d7bd2`
**Scope:** the exact G4 manuscript and uncommitted finite-packet candidate sources listed below. This is not a review of G3 and does not modify B's worktree.

## Exact source pins

| B source | SHA-256 |
|---|---|
| `papers/reverse_hierarchical_entropy/editions/20261209/main.tex` | `BE84E0A2252B3808211EC058AB9BB8EC73B897E3AF599688BA54674BEDDD6D1C` |
| `research_programs/constructive_resource_elimination/finite_horizon_packet_separation.md` | `7F05B9EF5C5139DD25221DA314A03851BFD9122663ED0A5BD9B17A87357B525A` |
| `research_programs/constructive_resource_elimination/sparse_indistinguishability_and_entropy_thresholds.md` | `6519671C1DFDC4C241A5DF36635CD0CA1FCEDD8ADC479C2AD853BAC60EFB6437` |
| `research_programs/constructive_resource_elimination/g4_finite_packet_bridge_audit.md` | `37C88578571719E58C19930CA7B072EA9C3A9D4059EC89C9E90AC8F4E6FCFB60` |
| `formalizations/Scientific/Inference/FiniteReachability.lean` | `760BF3FCF3C0EF86827491E8663B858623461DA96F058FDDB66E9E0961296A11` |
| `formalizations/Scientific/Inference/AffineKernelChart.lean` | `63810ABA6CDE53A862AEBBCDCA63EBD6631AF10A7BB9D306FBADA06C101872D5` |
| `formalizations/Scientific/Inference/FinitePacketAlgebra.lean` | `14D035ED54E420C401FEF39687A1CBED45958FF70041F84A030DCCE6FE41A2A4` |
| `formalizations/Scientific/Inference/FinitePacketFormation.lean` | `48DB950E926D27799B5A485FD08C6477FF48B337C44F06A83CB53B0EB87296CC` |
| `formalizations/Scientific/Inference/FinitePacketOccupation.lean` | `A137EFEDF554F1A72F6F7482A845B3B5FDD69E751DA8A389C68F653F1B90DEDB` |
| `formalizations/Scientific/Inference/StationaryResidual.lean` | `C07A8E4582FB3EF287E155622FF534D80ED2204053186F9F1EC95154E7BF4519` |
| `formalizations/Scientific/Inference/FinitePacketIntegration.lean` | `F9C6EF2A35D31AC691D4D809CAC9079641546B723F6CE96AB920DA5949CF81B9` |
| `formalizations/Scientific/Inference/FiniteLaw.lean` | `4AA2977B95CDA7B1AC17E2178118CCA7E967380397FCC9141886F05E4450ED3E` |
| `formalizations/Scientific/Inference/SparseFiberDimension.lean` | `137F73A6DC69FEECB42861168BD7951F55C77074836D4E77CA766ACCC84719E5` |
| `problems/CSP-0028.md` | `354F4CD742BB82636B13F433AA2C5CD4CEC14A7B72B9F3FAC15CF7E2F233CD3F` |

B's worktree was dirty at this cut: the formation, occupation, residual and integration files were untracked, and the manuscript/audit/registry files had local modifications. The hashes above identify the actual inspected bytes, not a claim that those sources were committed or kernel-checked.

## Mathematical verdict

I found no counterexample to the finite-horizon lower-bound argument under the hypotheses explicitly used by the G4 manuscript. The main proof dependencies are mathematically sound, but one decisive finite graph interface was still supplied as external class-enumeration data at the chart boundary. D has now formalized that missing finite enumeration independently (see the resolution below). The remaining gap is formal composition and bounded verification, not a demonstrated false theorem.

### 1. Finite terminal SCC enumeration — missing bridge, now resolved in D

The packet feature count is `|T| + (c-1) + Σ_j(|C_j|-1) = s-1`. This count requires the `C_j` to enumerate every terminal communicating class exactly once. It is not enough to assume an arbitrary family of terminal representatives: missing a class omits its exit-flux coordinate, while duplicate representatives inflate the feature count and invalidate the `s-1` bound.

The earlier D chart candidate exposed this dependency as `hterminal`, `hcover` and `hseparated`. Treating those as arbitrary caller assumptions would leave a substantive graph-decomposition obligation outside the CSP-0028 instantiation.

D has now supplied an `Init`-only constructive solution. `FiniteTerminalClassEnumeration.lean` scans any list covering the finite state type from right to left, retaining a terminal vertex iff no retained vertex communicates with it. It proves:

- the retained list is nodup;
- every retained vertex is terminal;
- every terminal vertex communicates with a retained representative;
- distinct retained representatives are not communicating.

The resulting `Fin reps.length` index is therefore an exact enumeration of terminal SCCs, with no external coverage or separation axiom. The current exact source SHA-256 is `1216E940E66E7D4906E185AC6A9D9CBF70ACB95D91472DE7A00C2A4B219846C8`; its adjacent receipt and run log pin that same source, exit 0, and `#print axioms` output `[propext, Classical.choice, Quot.sound]` for the index theorem, with no `sorryAx`. The companion `terminal_carrier_closed_under_symbol_edges` has no axioms.

### 2. Restricted symbol kernels on a terminal class

For a reference input law `p₀` with every `p₀(a)>0`, define the positive mixture edge by `Σ_a p₀(a) M_a(i,j)>0`. If a terminal SCC contains `i` and a symbol kernel had `M_a(i,j)>0` for a state `j` outside that SCC, positivity of `p₀(a)` and nonnegativity of all symbol entries would imply a positive mixture edge `i→j`. Terminal closure would then put `j` in the same communicating class, a contradiction. Thus every symbol kernel has zero mass outside the terminal carrier, and its restricted row sum remains exactly one.

This implication is valid; it is formalized in D's `exists_positive_stationary_rows_for_terminal_classes`, which also returns the per-symbol restricted row-sum equations. Those equations are the correct candidate-law premise for every normalized input law, not merely for `p₀`.

### 3. Quantitative residual constant — the apparent factor two is absorbed

A potential concern is that the classwise `L¹` estimate appears to need twice the weighted deviation bound. Let `q_i=v_i/σ_i`, `A=max_i q_i`, `d_i=A-q_i≥0`, and let `β≥Σ_i v_i` be the limiting class mass. Then

`Σ_i |v_i-βσ_i| ≤ 2 Σ_i σ_i d_i + (β-Σ_i v_i)`.

The graph propagation gives `d_i≤η Σ_{k=1}^{m-1}γ^{-k}`. For a class with `m≥2`, strict positivity and normalization of `σ` imply `σ_min≤1/m≤1/2`; hence

`2 Σ_{k=1}^{m-1}γ^{-k} ≤ (1/σ_min) Σ_{k=1}^{m-1}γ^{-k}`.

This is exactly why the manuscript's `1/σ_min` factor in `D(P)` absorbs the apparent factor two. For a singleton class the classwise discrepancy is just its mass deficit. Summing class deficits gives the transient mass, which is at most `X/H`; adding the transient component gives the displayed `2X/H` term. Thus the stated `D(P)` is a valid coarse `L¹` envelope; no counterexample arises from the constant.

### 4. Finite-horizon identity and reader contradiction

The prefix identity `v_t+xQ^t=x` follows by induction from the reference occupation equation `x=ξ+xQ`. The class deficit is nonnegative because `xQ^t` is nonnegative and terminal-class exits account for the remaining mass. The defect identity

`v-vM_j = b_H|_T R_j + (ξ|_{C_j}-μ_H|_{C_j})/H`

has the stated `O((X+1)/H)` coordinate bound: the first term is at most the transient mass `X/H`, and the second is a difference of two probability coordinates divided by `H`. The reverse-kernel orientation is correct: an original positive edge `i→j` gives a reverse weight `W_{j i}>0`, so a path from `i` to a maximizing coordinate propagates the deviation bound toward that coordinate.

The ordinary-time limsup contract yields a uniform eventual bound `δ+ζ` on each promise law. Averaging the first `H` times costs at most `(T₀+T₁)/H`; the common-packet total-variation bound controls the difference of the two event averages. The final strict inequality on prefix plus residual then contradicts the two averaged decision bounds. This part is valid under the row-conservation, occupation and common-packet hypotheses stated in the paper.

More explicitly, if `T₀,T₁` are the two finite-prefix cutoffs and `D₀,D₁` the two packet residual constants, the averaged reader-event gap is bounded below by
`1 - 2δ - 2ζ - (T₀+T₁)/H`,
while the common-packet estimate bounds it above by `(D₀+D₁)/H`. Taking `ζ=(1-2δ)/4` leaves lower gap `(1-2δ)/2-(T₀+T₁)/H`; any integer
`H > 2(T₀+T₁+D₀+D₁)/(1-2δ)`
forces a contradiction. The sole Archimedean step is choosing this integer horizon from the positive real gap. This scalar selection is not yet a checked Lean theorem in D.

There is a presentation/integration gap in the exact G4 source set. The G4 sparse-indistinguishability manuscript `6519671C1DFDC4C241A5DF36635CD0CA1FCEDD8ADC479C2AD853BAC60EFB6437` contains Theorem 3 with the limiting-Cesàro route (including the real monotone-limit step); the finite-horizon packet refinement `7F05B9EF5C5139DD25221DA314A03851BFD9122663ED0A5BD9B17A87357B525A` is a separate supplement. The finite-horizon supplement is not yet a replacement proof integrated into Theorem 3, and B's `FinitePacketIntegration` remains an import/axiom-print bundle rather than a theorem connecting chart, occupation, residual, entropy and reader. This is a decisive end-to-end obligation, even though the displayed scalar inequalities are sound under their premises.

### 5. Entropy separation

For the fixed-atom family `p₀=(1-w,w u_N)`, the equation `h₂(w)+w log₂ N=α log₂ n` has a unique solution in `(0,(n-1)/n)` because its left side is strictly increasing there and ranges from zero to `log₂ n`. If a sparse tail `ρ*` has support `m≤S`, then for `ρ_λ=(1-λ)ρ*+λu_N`,

`H(ρ_λ) ≤ h₂(λ)+(1-λ)log₂ m+λlog₂ N`.

Writing `D=log₂(N/S)`, the condition `S<N 2^{-ε/w}` gives `D>ε/w`. Choosing `λ=2^{-k}` sufficiently small makes `h₂(λ)+λD < D-ε/w`, so the alternative law has entropy below `αlog₂n-ε`. Since both endpoints lie in the same affine feature fiber, the mixture remains in that fiber and is strictly positive for `λ>0`. No entropy counterexample was found.

## What is actually formalized by D

- `FiniteTerminalClassEnumeration.finite_terminal_representative_index` is kernel-verified (Init-only, exact receipt adjacent to source).
- `FinitePacketBoundary` is now kernel-verified at source SHA-256 `3A738E2D95E6E641DAE7FB0C74032D7870D99C217A522535E421C0F7326E8CD5`; receipt SHA-256 `F0F6217B9CD75C3586C8A8CB9F2683F32FEC17AF7A096A39BFC9C2A2D6C5CF2E`; run-log SHA-256 `8D83650C5C16408B560AEFB6844566C8D7B9185A73C1F4F776383B51705E0CFE`. It checks `occupationPrefix_nonnegative`, `finite_horizon_prefix_residual_identity`, `finite_horizon_residual_leak_identity`, `finite_horizon_occupation_equals_leak`, `finite_orbit_cesaro_boundary`, and `finite_horizon_packet_with_graph_residual`. The axioms are recorded per declaration; none has `sorryAx`. This is an abstract Init-only algebraic interface with explicit cone, additivity, one-step leakage and path-recurrence hypotheses; it is not the real-valued stochastic instantiation.
- `FinitePacketStationaryPositive.exists_positive_stationary_rows_for_every_terminal_class` is a new Mathlib-dependent candidate that consumes that enumeration and returns the terminal-class rows and restricted symbol row sums. It is not kernel-verified because the rank-nullity dependency times out under the mandatory 28 s / 768 MiB budget.
- `FinitePacketStationaryChart.exists_enumerated_terminal_class_chart_packet` is a new composition candidate. It removes external `hcover`/`hseparated` inputs and composes the enumerated rows with `AffineKernelChart.chart_preserves_packet`. It is not kernel-verified.
- B's `FinitePacketFormation`, `FinitePacketOccupation`, `StationaryResidual`, `FinitePacketIntegration` and `FinitePacketAlgebra` files in the reviewed worktree remain candidates; their existence and `#print axioms` commands are not receipts.

### Minimal counterexamples when key hypotheses are removed

- Exit accessibility is necessary for uniqueness of the transient occupation certificate. On one transient state, take `Q=[1]`, zero initial mass `ξ=0`, and candidate `x=1`. Then `x=ξ+xQ` and `x≥0`, but the actual visit-sum occupation from `ξ` is zero. There is no positive path to a leak, so the path-to-exit hypothesis cannot be dropped.
- Irreducibility is necessary for a zero-residual uniqueness estimate. Take `M=I₂`, `σ=(1/2,1/2)`, and `v=(1,0)`. Then `σ` is strictly positive, normalized and stationary, and `r=v-vM=0`, but `||v-(v·1)σ||₁=1`. Thus the residual bound cannot be extended to reducible blocks without an additional invariant-class restriction.

The supplement's path-to-exit wording should explicitly use a reflexive positive path and allow the target to be the starting vertex: `∃j, PositivePath(Q) i j ∧ leak(j)>0`. Otherwise a state with positive leak and no positive outgoing `Q` edge would be excluded by an unintended positive-length reading. The corresponding Lean reachability relation is reflexive, so this is a wording precision, not a counterexample to the formal premise.

### 6. Subsequent G4 stationary-core and integration candidates

I re-inspected B's current private worktree after the previous review. Its branch is still `research/b-generation4-closure-20261209` at HEAD `b2ded21d4f02050420a109d958df42022c2d7bd2` (one local commit ahead of its remote tracking ref); the following files are untracked at that worktree cut, not committed or kernel-certified:

| Candidate | Exact SHA-256 | Finding |
|---|---|---|
| `FinitePacketStationaryPositiveCore.lean` | `E80DB56257553ABC3B4EEEBD5F5571DEF018CF749C964F7D71A135E3A73DC868` | Correct scalar implication from a supplied nonzero fixed row to a strictly positive normalized stationary row; still requires `hexists` as an explicit premise. |
| `FinitePacketStationaryPositive.lean` | `DA67CC5C54E9E63C679D059D6337C95E23E911D4412F1C53A8B45A899FDCF134` | Same ordered-field core in the public namespace; also stops at the explicit nonzero-fixed-row premise. |
| `FinitePacketFiniteSumCore.lean` | `FE5A1177D167AA4CE0B600C602EA3AD96F097EB37633C309712C0C6F93FAE8AE` | Proves finite double-sum commutation for `ℤ`; it does not supply the ordered-field stationary existence step and is not imported by the positive-row core. |
| `FinitePacketListSumCore.lean` | `F6AA7770233A4258D2D9971C6391EB589373E5CDEB6F8DD09F2AEF85E7605BFB` | Init-only recursive list-sum distributivity and double-sum commutation for a custom explicit additive-commutative-monoid interface. Mathematically correct in that scope; it supplies neither multiplication nor order, positivity, stochasticity or normalization. B's worktree had no receipt at the inspected cut; D independently kernel-checked an exact byte-for-byte source copy (receipt and log under `peer_review/artifacts/`). |
| `FinitePacketOrderedAbsProbe.lean` | `B784BFC865BC98F192C3E5D5D4F3858615E0C57C9BA563C68D311E9027271572` | Import-only probe for `Field.Defs` and ordered absolute-value lemmas; no successful receipt was present. |
| `FinitePacketIntegration.lean` | `F9C6EF2A35D31AC691D4D809CAC9079641546B723F6CE96AB920DA5949CF81B9` | Remains an import and `#print axioms` bundle; it has no theorem composing the chart, entropy alternative and reader contradiction. |

The ordered-field positive core has no apparent mathematical defect in its stated scope: `absRow_fixed` uses row-stochastic mass preservation to force every nonnegative triangle defect to vanish; a nonzero coordinate of the fixed row then propagates along the correctly oriented positive-edge path; division by the positive total normalizes it. The decisive existence obligation is still the nonzero invariant row. B's `FinitePacketOccupation.stationaryKernel_nontrivial` is a separate rank-nullity candidate that proves the kernel is nontrivial, but the current positive-core file does not adapt that kernel witness into its `hexists` premise, and the terminal-SCC family/chart adapter is absent from B's new positive-core pair.

The import blocker is reproducible under the mandated cap: a standalone probe containing only `import Mathlib.Algebra.Order.Ring.Abs` and two absolute-value checks, source SHA-256 `EAD1EF7F16CA1C0E35E7210D98F36F69A710175DB1AF78D62AF6246DFFEC282D`, log SHA-256 `5C57B5D5155A951C980E84C66707E189413BE578924FEEF2E28C9437D44658BE`, raised Lean's interpreter `memory_exception` and exited 255 under 768 MiB, one thread and no swap. The exact probe and log are retained in D's branch, and the stationary-positive receipt records the failure. Thus the new B positive-core source has no successful local kernel receipt under the current policy. This is an environment/resource blocker, not a mathematical counterexample. D's parallel attempt at the same ordered-field imports also exited 255 and was discarded rather than retained as a duplicate candidate.

A proof redesign avoids absolute values entirely. For a signed fixed row `z = zM`, set `z⁺ᵢ = max(zᵢ,0)`. Entrywise nonnegativity gives `z⁺M ≥ zM = z` and `z⁺M ≥ 0`, hence `z⁺M ≥ z⁺`. Row-stochasticity preserves the total sum, so all nonnegative coordinate gaps sum to zero and vanish. If `z⁺` is nonzero it is the required nonnegative fixed row; if it is zero, `-z` itself is nonnegative, nonzero and fixed. Positive paths then propagate support. This is a genuine alternative mathematical proof, but not yet a Lean declaration. It still needs ordered-field and finite-sum support. D tested those imports separately: `Mathlib.Algebra.Field.Defs` alone (source SHA `48D196E05600B89766DE5F47431713A628B892B5833C181CD903EED04A3A39E5`, log SHA `AF3D4DD27265E46E173F260171B1C1843B5BA6434B30665426B176D8DD152EB1`) and `Mathlib.Algebra.BigOperators.Group.Finset.Basic` alone (source SHA `232EA243022024013CE1AF5848CA04F5E228020F25A10C78AE3C38583F339935`, log SHA `1567E4BF651631EB140E12DB697996859E504A6BDAC0866DB7560A431A7ADDBE`) each raised the same interpreter memory exception and exited 255 under the cap. The positive-part route therefore does not currently unblock local kernel verification.

D independently kernel-checked B's `FinitePacketListSumCore.lean` from a byte-for-byte copy. The source SHA-256 remained `F6AA7770233A4258D2D9971C6391EB589373E5CDEB6F8DD09F2AEF85E7605BFB`; Lean 4.33.1 exited 0 under 768 MiB, one thread and no swap. `sumList_add` and `finite_double_sum_commute` both printed empty axiom lists. This is a genuine verified algebraic helper, but its custom interface contains only `Zero`, `Add`, associativity, commutativity and identities. It cannot itself instantiate the ordered field, matrix row products, nonnegative cone, positive exit, stationary row or normalization. Exact audit source, log and JSON receipt are retained under `peer_review/artifacts/`.

For clarity, D's own `FinitePacketStationaryPositive.lean` candidate (SHA `C20DAC685B6C3801B8F387C009848CFA326ED053A99683066811B7F380EB7E4B`) does contain the complete adapter: `exists_nonzero_fixed_row_from_kernel`, `exists_positive_stationary_rows_for_terminal_classes`, and `exists_positive_stationary_rows_for_every_terminal_class`. It invokes the finite-dimensional kernel result internally and consumes the verified terminal-class enumeration. The companion D chart candidate (SHA `ECC13F694F287D24DB5B98FE3B683D3FFB0AF3D01562A75DA2ED9D163EE551F2`) composes that result with `AffineKernelChart.chart_preserves_packet`. These are mathematically connected candidate sources, not verified declarations: their dependency `FinitePacketStationaryKernel` and the ordered-field imports remain unverified under the fixed budget. The chart bridge still takes the transient occupation certificate and the two transient-plus-exit row-sum identities explicitly; `FinitePacketOccupation.existsUnique_nonnegative_occupation` is a separate Mathlib-dependent candidate and has not been kernel-checked.

B's new `build_receipt_g4_0001.json` (SHA-256 `44C8D5060D4A874474AC111A4050194834B0B4F61D658DA7E640F61DDB7EA611`) is a PDF reproduction receipt for PAP-0030: it reports two successful TeX runs and pixel-identical pages. It is not a Lean receipt for any CSP-0028 declaration. The exact G4 lower manuscript, finite-horizon supplement, and bridge audit hashes remain `6519671C1DFDC4C241A5DF36635CD0CA1FCEDD8ADC479C2AD853BAC60EFB6437`, `7F05B9EF5C5139DD25221DA314A03851BFD9122663ED0A5BD9B17A87357B525A`, and `37C88578571719E58C19930CA7B072EA9C3A9D4059EC89C9E90AC8F4E6FCFB60`; their contents have not changed. The manuscript's Theorem 3 still uses the limiting-Cesàro route, while the finite-horizon supplement remains a separate proof refinement.

## Conclusion

The adversarial review supports the finite-packet lower-bound mathematics under its explicit hypotheses and records two minimal failures when exit accessibility or irreducibility is omitted. The SCC enumeration, finite occupation/residual boundary identities, nonnegative finite occupation, Cesàro telescoping and abstract finite-graph propagation are now separately kernel-verified Init-only theorems in D's branch. The stationary-row/rank-nullity, affine chart, real/Archimedean instantiation and full entropy/reader assembly are still not certified by Lean. No claim of complete CSP-0028 closure is made.
