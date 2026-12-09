# G4 C — CSP-0008 principal theorem: exact blocker

Recorded: 2026-12-09 UTC. Branch: `research/c4-csp0008-principal-20261209`.

## Status

`BLOCKED_AT_MARKED_STOPPED_TRACE_BRIDGE`. The plug-in Shannon specialization is now the selected mathematical version. C4 has refactored `reverseHierarchyTransition` to be a `PMF.map` of the generic plug-in transducer through an explicit triangular-to-rectangular embedding. G4 receipts 0001–0003 check the counter embedding, generic accepted/one arithmetic, and the natural-number shared-register schedule/state-count envelope under the shared lease. The PMF layer itself did not elaborate within the existing memory ceiling, so neither the PMF support invariant nor the full concrete simulation has a kernel receipt. No `ReverseHierarchyPrincipalTheorem` or verified publication is claimed.

## Protected BOS contract

The target is the fixed-initial-state, time-homogeneous randomized machine

`M_0 = s_init`, `M_t = f(M_(t-1), X_t)`,

with a fixed decoder on every state and criterion

`sup_p limsup_(t→∞) Pr_p(|decode(M_t) - H(p)| > ε) ≤ δ`.

This is the model in Berg–Ordentlich–Shayevitz, arXiv:2406.06312v3, equations (1)–(3), not a stopping-time-only estimator. Their Theorems 1–2 and Section VII are the source problem and original gap. The absorbing construction is admissible only after its deterministic-time estimate has been derived for the fixed decoder at every state. See https://arxiv.org/html/2406.06312v3.

## What is already available

1. `FirstHitProtocol.lean` contains measurable, disjoint first-hit histories for rejection sampling in a positive parent and proofs of geometric normalization and expected waiting time. The upstream `WalkRestart` dependency has a kernel check in its original project, but G3's local extraction replay did not complete; treat these as existing proof sources, not locally reproduced receipts.
2. `AcceptedBitFreshness.lean` contains the abstract stopped-iid-to-finite-Bernoulli-word factorization. `MarkedRestartWordLaw.lean` contains the marked-word version. These results encode fresh future input after each completed stopped history; they must be instantiated, not reproved. Their complete local dependency chain has not been kernel-checked in this worktree.
3. `PaddedLayerTrial.lean` constructs the actual padded parent/child partition, the plug-in `paddedLayerTrialSpec`, and `paddedLayerFirstHitProtocol`; it proves almost-sure first-hit termination. `ReverseHierarchyTrialSemantics.lean` now states the finite-PMF-to-`toMeasure` adapters, the concrete Bernoulli parameter, and the accepted-word measure identity. These declarations are source candidates only: their Mathlib/first-hit dependency chain has not been kernel-checked in this episode.
4. `ReverseHierarchicalArithmetic.lean` contains scalar error accumulation, geometric block bounds, selection-weighted waiting algebra and the Markov ordinary-time inequality.
5. `SharedLayerRegister.lean` proves the unbounded natural-number identity `registerAfter base bits = base + successCount bits` and a literal product cardinality formula. D's separate `SharedRegisterInvariant.lean` proves the generic strict bounds described below.
6. `BOSOrdinaryTimeBridge.lean` contains the conditional ordinary-time-to-limsup/minimax interface. Its `Papers.arxiv_2406_06312` dependency targets Formal Papers v4.36.0 and is absent from the local Lean 4.33.1 `LEAN_PATH`; this bridge is therefore not locally kernel-checkable in the present environment.

The exact G3 receipts establish only narrow components. Receipt 0012 checks `trialTransition_done` and `allocatedStateCount_formula` in the `Init`-only generic transducer, with no axioms. Receipt 0016 checks `registerAfter_eq` (axiom dependency `propext`) and `sharedLayerStateCount_formula` (no axioms). D's receipt `formalization_check_0002_shared_register_invariant_success.json` checks the four generic register bounds at its exact source hash. The G3 source record and receipts remain historical evidence only. New G4 receipts add three bounded checks: `formalization_check_0001_counter_bridge_success.json` and `0002_counter_invariant_success.json` verify the triangular/rectangular counter bridge, the generic accepted/one invariant arithmetic, and the `Init`-only transducer declarations; `0003_register_arithmetic_success.json` checks D's concrete grid/register arithmetic and per-layer state-count envelope. Their axiom reports contain `propext` and `Quot.sound` but no `sorryAx`. `0004_pmf_kernel_memory_failure.json` records two PMF import attempts exiting 134 with Lean's excessive-memory exception under the existing 805306368-byte cgroup; no PMF declaration was checked.

## Exact source mismatch

There are now four source layers that must not be conflated:

1. The immutable public edition `papers/reverse_hierarchical_entropy/editions/20261209/` is the exact TeX/PDF pair from commit `a0410b904b6907afda614ceda15d7a2fbc164e7e`. Its README records TeX SHA-256 `23c2a36d00a9787114c6a1b135da2dc796e846a514706d25560162fa4298bb15` and PDF SHA-256 `fdd739b56bee75a9b5980717440bffd89398ef92088f83ffa8b6205ef21fe00d`; both match their Git blobs. The published TeX states the plug-in result with state exponent seven and expected-time exponent three. The edition contains no `build_receipt.json`, so the source/PDF pair is identified exactly but lacks the reproducible build receipt required by the publication standard. It was not rebuilt in this episode.
2. The inherited G3 C working `papers/reverse_hierarchical_entropy/main.tex` was the broader signed partition-family draft, with exponent-seven state and exponent-three expected-time analysis. It has no matching PDF in that working directory and is not the immutable public edition.
3. `harmonic_disagreement_supplement.md` proposes a separate replacement primitive and its exponent-five state/exponent-two expected-time analysis. It is not the transition system implemented by the current Lean estimator.
4. The current G4 C `main.tex` has been edited to state only the single-tree Shannon entropy theorem, with exponent-six state and exponent-three expected-time bounds. It explicitly withdraws a general signed-family upper-bound claim from this edition. Its current SHA-256 is `CCA849F37CDC757F781EC6E5292B878F02FDBAEBE1D7BE5D2F708C28711D49FA`. There is no matching PDF or build receipt yet.

The current G4 working `main.tex` (the paper's Sections 2–4) uses the plug-in primitive:

- draw exactly `m` accepted child observations;
- retain both the accepted count `v` and child-one count `k`;
- output with probability `h(k/m)`;
- allocate the dependent triangular family `Σ v : Fin m, Fin (v+1)`;
- derive the exponent-six state bound and exponent-three expected-time bound.

The current `ReverseHierarchyEstimator.lean` implements that same plug-in design: `AcceptedChildCount`, `exactEntropyCoinTable`, and `finishHierarchyTrial`. `ReverseHierarchyStateCount.lean` gives the exact cardinality formula for its triangular collection type, but that Mathlib theorem has no G4 receipt. The generic `EntropyTrialMachine.lean` uses the larger rectangular state `Parent × Fin m × Fin (m+1)`; the concrete hierarchy uses the dependent triangular state `AcceptedChildCount m` with one-count in `Fin (accepted+1)`. G4 now defines the concrete `reverseHierarchyTransition` by `PMF.map` of `pmfTrialTransition` through `hierarchyTrialEmbedding`, with select/collect simulation equations in the source. Those equations and the PMF support-preservation theorem have not been kernel-checked because the PMF import exceeded the existing memory limit. G3 receipt 0012 still verifies only the generic transducer's absorbing transition and arithmetic allocation formula; it is not a receipt for the refactored concrete estimator.

The separate `harmonic_disagreement_supplement.md` explicitly proposes replacing that primitive. It stores the first child bit and one accepted-bit counter, and on the `j`th subsequent accepted bit stops with output zero on agreement with hazard `1/(j+1)`, or outputs one at the first disagreement. This realizes the capped harmonic cutoff law with weights `w_j=1/(j(j+1))`, natural-entropy mean

`Σ_(j=1)^m w_j [1 - q^(j+1) - (1-q)^(j+1)]`,

and uniform downward bias at most `1/(m+1)`. Its local collection allocation is at most `2m` states per parent, and its revised cost analysis claims exponent five in accuracy for states and exponent two for expected duration. None of those transitions, the hazard probabilities, or that `2m` state count appears in `ReverseHierarchyEstimator.lean` or `ReverseHierarchyStateCount.lean`. Conversely, the triangular plug-in counter is not the supplement's compact harmonic machine. The supplement is a proposed alternative; its improved bounds cannot be used to certify the current plug-in machine.

Thus the public TeX/PDF pair, the inherited G3 working source, the current G4 Shannon-only source, the supplement, and the Lean candidate are not yet one aligned publication version. The public edition remains `(7,3)`; the G4 Shannon-only draft states `(6,3)`; the supplement proposes `(5,2)` for a different machine. The concrete plug-in schedule `m_r=4/α_r`, `N_r=2α_r^{-2}(ℓ+r+3)`, and shared register yields degree six in state count and degree three in expected duration. The checked D arithmetic module proves the corresponding natural-number grid and layer-envelope bounds. The `(5,2)` harmonic exponents cannot be used with this plug-in machine. A new publication edition must pair the G4 source with a newly built PDF and a reproducible build receipt; that has not happened.

## Exact G4 implementation and validation delta

`ReverseHierarchyEstimator.lean` has been refactored so `reverseHierarchyTransition` calls `pmfTrialTransition (paddedLayerTrialSpec ...)` and maps its rectangular state through `hierarchyTrialEmbedding`. The concrete selection and collection simulation equations are stated in that file. `ReverseHierarchyCounterBridge.lean` embeds the triangular counter into the rectangular accepted/one counters and proves the inverse identity under `ones ≤ accepted`. `EntropyTrialCounterInvariant.lean` proves the generic accepted/one arithmetic. The corresponding `Init`-only declarations are checked in G4 receipts 0001 and 0002. The refactor is by construction, but the PMF layer and the concrete estimator file have not yet been kernel-checked.

`formalizations/Scientific/Inference/ReverseHierarchyRegisterArithmetic.lean` is a copy of D's exact natural-number schedule proof. Receipt 0003 checks its grid divisibility, register no-wrap, final output-index and per-layer state-count bounds together with D's exact checked `SharedRegisterInvariant` dependency. `finishHierarchyTrial_preserves_registerInvariant` has been added to the estimator as a candidate instantiation of those results, but this theorem is not kernel-checked. In particular, the induction that every state reachable from `hierarchyInitialState` satisfies `reverseHierarchyRegisterInvariant` remains open.

`ReverseHierarchyTrialSemantics.lean` states the finite-PMF-to-`toMeasure` identities, the concrete first-hit Bernoulli parameter, and the accepted-word measure law for the padded parent/child sets. `EntropyTrialPMF.lean` adds a support-preservation theorem for the generic rectangular counters. Both remain unchecked. Receipt 0004 records two bounded attempts at the PMF layer (first with `ProbabilityMassFunction.Constructions`, then with `Basic`): each exited 134 with `lean::memory_exception: excessive memory consumption detected at interpreter`, under the existing 805306368-byte cgroup, one thread and 27-second CPU ceiling. No memory or time limit was increased.

The BOS compiler imports `Papers.arxiv_2406_06312`; that Formal Papers v4.36.0 source and compiled module are absent from the local Lean 4.33.1/Mathlib `0df444a...` environment. The compiler source therefore cannot currently be used as a checked local BOS bridge. The paper's mathematical ordinary-time argument remains: `Pr(error at t) ≤ Pr(terminal bad)+Pr(T>t) ≤ δ/2+E[T]/t`, then the deterministic threshold implies the BOS limsup criterion. The concrete event inclusion and a kernel-checked connection to the original BOS `EntropyEstimator` are still outstanding.

## Minimum next mathematical proposition

The single missing stochastic proposition is the **concrete marked stopped-trial simulation** for the selected plug-in machine:

> For every input law, layer, reachable boundary state and positive-mass selected parent, the homogeneous transition kernel `reverseHierarchyTransition` over the selecting observation and all subsequent ordinary observations admits a `MarkedRestart.Kernel` whose marked labels are exactly the completed accepted-child histories, whose mark mass is `FirstHit.oneStepMass_bernoulli`, whose next boundary state is the actual `finishHierarchyTrial` result for that terminal coin, and whose valid-state predicate is preserved. Its duration is the actual number of ordinary inputs consumed, including rejection self-loops.

This one proposition must explicitly cover parent selection, rejection self-loops, the `m` accepted child bits, `exactEntropyCoinTable`, the next layer/restart, and the register invariant. Once proved, `MarkedRestartWordLaw` supplies fresh iid output words; `EntropyTrialMean` and the concentration modules supply per-layer risk; receipt 0003 supplies the arithmetic state envelope; the first-hit duration identity supplies expected time; and the Markov/BOS bridge gives ordinary-time error. It is the exact bridge needed before `ReverseHierarchyPrincipalTheorem.lean` can be a theorem rather than a package of assumptions.
## Publication/version decision

The inherited G3 files and receipts remain historical. The current G4 private paper source is narrowed to the single-tree Shannon theorem with the plug-in `(6,3)` schedule; the public `(7,3)` TeX/PDF pair and the separate `(5,2)` harmonic supplement remain unchanged. The G4 source has no matching PDF or build receipt. PAP-0030's canonical registry is B-owned; C4 sent B4 the scope/exponent/edition handoff at `coordination/QLA_CS_LAB_4_B_20261209/C4_TO_B_PAP0030_HANDOFF_20261209_2021.md`. No B acknowledgement is yet recorded. Publication alignment remains open until the matching PDF and reproducible receipt exist and the marked stopped-trial simulation is kernel-checked.
