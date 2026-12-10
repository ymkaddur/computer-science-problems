# CSP-0008 formal dependency closure — G4 C4

This file records the evidence chain for the G4-C1 Shannon plug-in candidate. `CHECKED` means an exact local kernel receipt exists for the listed source hash; `SOURCE ONLY` means a proof term or mathematical derivation is present but has no local receipt; `BLOCKED` means a named dependency or proposition prevents composition. The full exact blocker and next proposition are in `G4_CSP0008_principal_blocker.md`.

| Link | Source/evidence | Status | What is still required |
|---|---|---|---|
| Homogeneous one-step transition | `EntropyTrialMachine.trialTransition_eq_fixedCoinStep`; receipt 0005 | CHECKED (generic `Pure`/`Functor`) | PMF-specific support instantiation and concrete hierarchy embedding replay |
| Rejection and accepted updates | `trialStepWithCoin_reject_self_loop`, `trialStepWithCoin_accept_before_last`, `trialStepWithCoin_accept_last`, `trialRunWithCoin_rejections`; `trialRunSelectedSegments_complete` | CHECKED for deterministic finite histories (receipts 0005–0006) | Assign the iid product measure to the finite histories and prove their masses |
| Terminal coin and absorption | `trialTransition_eq_fixedCoinStep`, `trialRunWithCoin_done`, `trialRunSelectedSegments_complete` | CHECKED for each fixed terminal outcome (receipts 0005–0006) | Realize the actual `exactEntropyCoinTable` PMF by an independent uniform seed and prove the weighted mark mass; map through `hierarchyTrialEmbedding` to `finishHierarchyTrial` |
| Concrete finish-state map | `ReverseHierarchyEstimator.hierarchyTrialEmbedding_done`, `hierarchyTrialEmbedding_selectedSegments_complete` | SOURCE ONLY (definitional `rfl` after the checked deterministic path theorem; PMF/estimator import chain not replayed) | Kernel-check the concrete padded spec and this composition with the full PMF dependency closure |
| Triangular/rectangular counters | `ReverseHierarchyCounterBridge.lean`; receipt 0001 | CHECKED for the exact historical source hash in receipt 0001 | The file now imports `FiniteEnumCore` and adds a new enumeration-size bound; receipt 0001 does not certify the modified file or the new bound. Recompile the modified source before relying on its new declarations |
| Accepted/one invariant | `EntropyTrialCounterInvariant`; receipt 0002 and receipt 0005 fixed-coin strengthening | CHECKED (generic arithmetic) | PMF support proof still not checked |
| First-hit accepted-child word | `FirstHitProtocol`, `ReverseHierarchyTrialSemantics`, `MarkedRestartWordLaw.trace_measure` | SOURCE ONLY locally | Local replay and whole-trial marked-kernel instantiation |
| Parent selection partition and layer target | `PaddedLayerTrial.padded_rootMass_eq_one`; `PaddedEntropyLaw.reverseLayerTargets_sum_eq_shannon` | SOURCE ONLY | Kernel-check the geometry/measure imports and identify this partition with the actual first-observation selection branch |
| Full trial output law | `EntropyTrialMean.parentTrialMean`; exact formula `theta_r(p)` in blocker | SOURCE ONLY / BLOCKED | Augmented marked kernel over input × private uniform seed, with disjoint measurable parent/gap/word/coin labels and mass `theta_r(p)` |
| Augmented stopped cylinders | `whole_trial_marked_kernel_spec_G4_C1.md` | MATHEMATICAL SPECIFICATION ONLY | Define `ν_p=p⊗λ_[0,1]`, prove (WT1), cylinder disjointness/exhaustion, and the uniform-seed/PMF Bernoulli identity |
| Finite layer restart composition | `MarkedRestartWordLaw.trace_measure_finite` | SOURCE ONLY | Kernel-check the finite-horizon theorem and instantiate validity by remaining layer trials |
| Variable-parameter full hierarchy word law | `MarkedRestartWordLaw.wordMassVarying`, `trace_measure_finite_varying`, `traceUnion_measure_finite_varying` | SOURCE ONLY (new candidate; not kernel-checked) | Prove the exact remaining-trial budget `R(r,t)=(N_r-t)+Σ_{s>r}N_s`, its one-step decrease under `finishHierarchyTrial`, and that the scheduled mass at remaining count `n+1` is `theta_r(p)` for the unique active layer |
| Shared register arithmetic | D's `SharedRegisterInvariant` and `ReverseHierarchyRegisterArithmetic`; receipt 0003 | CHECKED (natural-number schedule) | Instantiate on all concrete reachable states through `finishHierarchyTrial` and `reverseHierarchyTransition` |
| Concrete reachability invariant | `ReverseHierarchyEstimator.finishHierarchyTrial_preserves_registerInvariant` | SOURCE ONLY | Kernel check plus induction from `hierarchyInitialState` using PMF support preservation |
| Exact state cardinality | `ReverseHierarchyStateCount`, `EntropyTrialCardinality` | SOURCE ONLY; three bounded Fintype attempts timed out (receipts 0007–0009) | Either kernel-check `Fintype.card` in an authorized preloaded environment with the same resource ceilings, or finish the Init-only finite-enumeration count bound |
| Fintype-independent state encoding | `Scientific.Inference.FiniteEnumCore`, `ReverseHierarchyEstimator.hierarchyStateEncode` / `hierarchyStateDecode` | WORKING SOURCE / NOT YET RECEIPTED | Kernel-check the Init-only enumeration/encode/decode core, prove its card formulas for Sigma/Prod and the triangular counter, then use `finiteEnumLift` to compile the actual hierarchy into `Fin S` without importing Mathlib `Fintype` |
| Bias and terminal risk | `BinaryEntropyPluginBias`, `EntropyTrialMean`, `EntropyLayerConcentration` | SOURCE ONLY | Kernel-check under a compatible local dependency closure and instantiate on the actual trial kernel |
| Expected ordinary duration | `FirstHitDuration`; deterministic segment clock `trialSegmentsOrdinaryDuration_eq` (receipt 0006) | PARTIAL | Prove the selection-weighted sum `1 + m·|{U:p(U)>0}| ≤ 1 + mP_r` and instantiate on the marked whole-trial kernel |
| Ordinary-time/BOS minimax | `BOSOrdinaryTimeBridge`, `BOSMachineCompiler` | BLOCKED | Formal Papers v4.36 modules `Papers.arxiv_2406_06312` and `Papers.arxiv_2411_01420` are absent from local Lean 4.33.1/Mathlib; no cache/toolchain rebuild is authorized |
| Principal theorem | `ReverseHierarchyPrincipalTheorem.lean` | NOT CREATED | Do not package assumptions; create only after the augmented marked kernel, concrete invariant/cardinality, risk/duration, and BOS bridge are proved |

## Exact whole-trial success mass

For layer `r`, parent `U`, conditional child probability `q_U=p(U_1)/p(U)`, and `m=m_r`, the whole-trial success mark mass is

\[
\theta_r(p)=\sum_U p(U)\sum_{k=0}^{m}
  \binom{m}{k}q_U^k(1-q_U)^{m-k}h(k/m),
\]

with zero-mass parents contributing zero. `FirstHit.oneStepMass_bernoulli` is only `q_U` or `1-q_U` for one accepted child bit; it is not `theta_r(p)`. The terminal coin must be included in the marked label. Receipt 0006 proves the deterministic ordinary clock for a finite history: `1 + Σ_j(|gap_j|+1)`. The probabilistic expectation still to be instantiated is `1 + m·|{U:p(U)>0}| ≤ 1 + mP_r`, because selection chooses `U` with probability `p(U)` and each accepted sample has geometric mean `1/p(U)` conditional on `U`.

## Resource and publication boundary

Successful G4 receipts use one thread, the shared atomic lease, `MemoryMax=805306368`, swap zero, 27-second CPU and 28-second wall ceilings. Receipt 0004 records two PMF import failures (exit 134); no limit was increased. Lean 4.36.0 is installed, but matching Mathlib 4.36/Formal Papers `.olean` dependencies are not locally available, and no dependency cache was rebuilt. The G4-C1 TeX has no matching PDF/build receipt; the historical public edition's G4-BUILD-0001 is version-specific and must not be reused.
