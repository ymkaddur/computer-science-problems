# CSP-0008 formal dependency closure — G4 C4

This file records the evidence chain for the G4-C1 Shannon plug-in candidate. `CHECKED` means an exact local kernel receipt exists for the listed source hash; `SOURCE ONLY` means a proof term or mathematical derivation is present but has no local receipt; `BLOCKED` means a named dependency or proposition prevents composition. The full exact blocker and next proposition are in `G4_CSP0008_principal_blocker.md`.

| Link | Source/evidence | Status | What is still required |
|---|---|---|---|
| Homogeneous one-step transition | `EntropyTrialMachine.trialTransition_eq_fixedCoinStep`; receipt 0005 | CHECKED (generic `Pure`/`Functor`) | PMF-specific support instantiation and concrete hierarchy embedding replay |
| Rejection and accepted updates | `trialStepWithCoin_reject_self_loop`, `trialStepWithCoin_accept_before_last`, `trialStepWithCoin_accept_last`, `trialRunWithCoin_rejections` | CHECKED (receipt 0005) | Joint finite stopped history with private coin |
| Terminal coin and absorption | `trialTransition_eq_fixedCoinStep`, `trialRunWithCoin_done` | CHECKED (generic transition decomposition; receipt 0005) | Show the concrete `exactEntropyCoinTable` threshold on the augmented path and map to `finishHierarchyTrial` |
| Triangular/rectangular counters | `ReverseHierarchyCounterBridge.lean`; receipt 0001 | CHECKED | Recheck only if these source hashes change |
| Accepted/one invariant | `EntropyTrialCounterInvariant`; receipt 0002 and receipt 0005 fixed-coin strengthening | CHECKED (generic arithmetic) | PMF support proof still not checked |
| First-hit accepted-child word | `FirstHitProtocol`, `ReverseHierarchyTrialSemantics`, `MarkedRestartWordLaw.trace_measure` | SOURCE ONLY locally | Local replay and whole-trial marked-kernel instantiation |
| Parent selection partition and layer target | `PaddedLayerTrial.padded_rootMass_eq_one`; `PaddedEntropyLaw.reverseLayerTargets_sum_eq_shannon` | SOURCE ONLY | Kernel-check the geometry/measure imports and identify this partition with the actual first-observation selection branch |
| Full trial output law | `EntropyTrialMean.parentTrialMean`; exact formula `theta_r(p)` in blocker | SOURCE ONLY / BLOCKED | Augmented marked kernel over input × private uniform seed, with disjoint measurable parent/gap/word/coin labels and mass `theta_r(p)` |
| Finite layer restart composition | `MarkedRestartWordLaw.trace_measure_finite` | SOURCE ONLY | Kernel-check the finite-horizon theorem and instantiate validity by remaining layer trials |
| Shared register arithmetic | D's `SharedRegisterInvariant` and `ReverseHierarchyRegisterArithmetic`; receipt 0003 | CHECKED (natural-number schedule) | Instantiate on all concrete reachable states through `finishHierarchyTrial` and `reverseHierarchyTransition` |
| Concrete reachability invariant | `ReverseHierarchyEstimator.finishHierarchyTrial_preserves_registerInvariant` | SOURCE ONLY | Kernel check plus induction from `hierarchyInitialState` using PMF support preservation |
| Exact state cardinality | `ReverseHierarchyStateCount`, `EntropyTrialCardinality` | SOURCE ONLY | Kernel-check exact `Fintype.card` and connect it to the checked per-layer envelope |
| Bias and terminal risk | `BinaryEntropyPluginBias`, `EntropyTrialMean`, `EntropyLayerConcentration` | SOURCE ONLY | Kernel-check under a compatible local dependency closure and instantiate on the actual trial kernel |
| Expected ordinary duration | `FirstHitDuration` and the weighted sum `1 + m P_+(p)` | SOURCE ONLY | Prove the m-hit sum and instantiate on the marked whole-trial kernel |
| Ordinary-time/BOS minimax | `BOSOrdinaryTimeBridge`, `BOSMachineCompiler` | BLOCKED | Formal Papers v4.36 modules `Papers.arxiv_2406_06312` and `Papers.arxiv_2411_01420` are absent from local Lean 4.33.1/Mathlib; no cache/toolchain rebuild is authorized |
| Principal theorem | `ReverseHierarchyPrincipalTheorem.lean` | NOT CREATED | Do not package assumptions; create only after the augmented marked kernel, concrete invariant/cardinality, risk/duration, and BOS bridge are proved |

## Exact whole-trial success mass

For layer `r`, parent `U`, conditional child probability `q_U=p(U_1)/p(U)`, and `m=m_r`, the whole-trial success mark mass is

\[
\theta_r(p)=\sum_U p(U)\sum_{k=0}^{m}
  \binom{m}{k}q_U^k(1-q_U)^{m-k}h(k/m),
\]

with zero-mass parents contributing zero. `FirstHit.oneStepMass_bernoulli` is only `q_U` or `1-q_U` for one accepted child bit; it is not `theta_r(p)`. The terminal coin must be included in the marked label. The actual ordinary duration is the initial parent-selection sample plus all rejection gaps and accepted child samples, with expectation `1 + m P_+(p) ≤ 1 + m P_r`.

## Resource and publication boundary

Successful G4 receipts use one thread, the shared atomic lease, `MemoryMax=805306368`, swap zero, 27-second CPU and 28-second wall ceilings. Receipt 0004 records two PMF import failures (exit 134); no limit was increased. Lean 4.36.0 is installed, but matching Mathlib 4.36/Formal Papers `.olean` dependencies are not locally available, and no dependency cache was rebuilt. The G4-C1 TeX has no matching PDF/build receipt; the historical public edition's G4-BUILD-0001 is version-specific and must not be reused.
