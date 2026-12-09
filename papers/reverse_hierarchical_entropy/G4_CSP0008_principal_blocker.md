# G4 C — CSP-0008 principal theorem: exact blocker

Recorded: 2026-12-09 UTC. Branch: `research/c4-csp0008-principal-20261209`.

## Status

`BLOCKED_AT_AUGMENTED_WHOLE_TRIAL_KERNEL`. The plug-in Shannon specialization is the current CSP-0008 theorem candidate. C4 has refactored `reverseHierarchyTransition` to be a `PMF.map` of the generic plug-in transducer through an explicit triangular-to-rectangular embedding. G4 receipts 0001–0003 check the counter embedding, generic accepted/one arithmetic, and the natural-number shared-register schedule/state-count envelope; new receipt 0005 checks the generic deterministic one-step/private-coin decomposition and counter-invariant preservation. The PMF-specific support proof and the augmented whole-trial stopped-history kernel remain unchecked. No `ReverseHierarchyPrincipalTheorem` or verified G4 publication is claimed.

## Protected BOS contract

The target is the fixed-initial-state, time-homogeneous randomized machine

`M_0 = s_init`, `M_t = f(M_(t-1), X_t)`,

with a fixed decoder on every state and criterion

`sup_p limsup_(t→∞) Pr_p(|decode(M_t) - H(p)| > ε) ≤ δ`.

This is the model in Berg–Ordentlich–Shayevitz, arXiv:2406.06312v3, equations (1)–(3), not a stopping-time-only estimator. Their Theorems 1–2 and Section VII are the source problem and original gap. The absorbing construction is admissible only after its deterministic-time estimate has been derived for the fixed decoder at every state. See https://arxiv.org/html/2406.06312v3.

## What is already available

1. `FirstHitProtocol.lean` contains measurable, disjoint first-hit histories for rejection sampling in a positive parent and proofs of geometric normalization and expected waiting time. The upstream `WalkRestart` dependency has a kernel check in its original project, but G3's local extraction replay did not complete; treat these as existing proof sources, not locally reproduced receipts.
2. `AcceptedBitFreshness.lean` contains the abstract stopped-iid-to-finite-Bernoulli-word factorization. `MarkedRestartWordLaw.lean` contains the marked-word version. These results encode fresh future input after each completed stopped history; they must be instantiated, not reproved. Their complete local dependency chain has not been kernel-checked in this worktree.
3. `PaddedLayerTrial.lean` constructs the actual padded parent/child partition, the plug-in `paddedLayerTrialSpec`, and `paddedLayerFirstHitProtocol`; it proves almost-sure first-hit termination. Its `padded_rootMass_eq_one` lemma records that the selected parent partition covers the padded root. `PaddedEntropyLaw.reverseLayerTargets_sum_eq_shannon` records that the layer targets sum to Shannon entropy. `ReverseHierarchyTrialSemantics.lean` states the finite-PMF-to-`toMeasure` adapters, the concrete Bernoulli parameter, and the accepted-word measure identity. These declarations are source candidates only: their Mathlib/first-hit dependency chain has not been kernel-checked in this episode.
4. `ReverseHierarchicalArithmetic.lean` contains scalar error accumulation, geometric block bounds, selection-weighted waiting algebra and the Markov ordinary-time inequality.
5. `SharedLayerRegister.lean` proves the unbounded natural-number identity `registerAfter base bits = base + successCount bits` and a literal product cardinality formula. D's separate `SharedRegisterInvariant.lean` proves the generic strict bounds described below.
6. `BOSOrdinaryTimeBridge.lean` contains the conditional ordinary-time-to-limsup/minimax interface. Its `Papers.arxiv_2406_06312` dependency targets Formal Papers v4.36.0 and is absent from the local Lean 4.33.1 `LEAN_PATH`; this bridge is therefore not locally kernel-checkable in the present environment.

The exact G3 receipts establish only narrow components. Receipt 0012 checks `trialTransition_done` and `allocatedStateCount_formula` in the `Init`-only generic transducer, with no axioms. Receipt 0016 checks `registerAfter_eq` (axiom dependency `propext`) and `sharedLayerStateCount_formula` (no axioms). D's receipt `formalization_check_0002_shared_register_invariant_success.json` checks the four generic register bounds at its exact source hash. The G3 source record and receipts remain historical evidence only. G4 receipts 0001–0003 verify the triangular/rectangular counter bridge, generic accepted/one arithmetic, and D's exact grid/register/output-index/per-layer state-envelope arithmetic. Receipt 0004 records two PMF import attempts exiting 134 with Lean's excessive-memory exception under the existing 805306368-byte cgroup; no PMF declaration was checked. Receipt 0005 checks the generic one-step/private-coin decomposition and fixed-coin counter invariant; it lists `propext` and `Quot.sound` but no `sorryAx`. None of these receipts proves the augmented whole-trial PMF law, actual reachability invariant, or principal theorem.

## Original scope and version comparison

The G4 `PROMPT_INTEGRAL_C.md` explicitly requires comparison with the exact G3 C source, the original BOS paper, the historical TeX/PDF pair, the harmonic supplement, F3-SRC-0008, the F-XFER-0039 transfer, D's proof audit and every Lean receipt. These sources were read; no acknowledgement from G3, F or D is required for this work.

The protected BOS contract is the fixed-initial-state, time-homogeneous randomized machine and ordinary-time error criterion in arXiv:2406.06312v3, equations (1)–(3). The BOS lower bound and open intermediate-entropy problem remain separate from the upper construction. The TeX argument for the ordinary-time conversion is `Pr(error at t) ≤ Pr(terminal bad) + Pr(T>t) ≤ δ/2 + E[T]/t`; a checked connection to the original `EntropyEstimator`/minimax declarations is still absent.

The versions must be distinguished precisely:

1. **Historical public edition.** The immutable pair is at repository root `papers/reverse_hierarchical_entropy/main.tex` and `main.pdf` in commit `a0410b904b6907afda614ceda15d7a2fbc164e7e`. B preserves an exact copy under `papers/reverse_hierarchical_entropy/editions/20261209/`. TeX Git blob `7ddcf4bedd6d57e50286dc0d2d021681d4f9ca45`, published TeX SHA-256 `23c2a36d00a9787114c6a1b135da2dc796e846a514706d25560162fa4298bb15`, PDF Git blob `58ed1f155594bf7840a73c1c397738495c394f92`, and PDF SHA-256 `fdd739b56bee75a9b5980717440bffd89398ef92088f83ffa8b6205ef21fe00d` are recorded by B. The B receipt `G4-BUILD-0001` (`build_receipt_g4_0001.json`, SHA-256 `892c9018c6031387caa33cfeec0c6f9b14f53cf42f4c746e260239bed9ecde31`) records two successful MiKTeX runs, eleven A4 pages, all 17 fonts embedded, zero unresolved references, normalized text identity and pixel-identical rendered pages at 120 dpi. The reproduction PDF differs only in PDF object/metadata bytes; the historical PDF is preserved. The local TeX SHA is the CRLF checkout hash; LF normalization yields the published TeX SHA above. This receipt is valid for the historical public edition, **not** for the G4 C source.
2. **G3 C working source.** The preserved G3 C `publication_worktree/papers/reverse_hierarchical_entropy/main.tex` contains the broader signed partition-family formulation and its sharpened plug-in schedule `(6,3)`. It has no matching PDF/build receipt. It is not the public `(7,3)` edition.
3. **Historical public theorem.** The public TeX states the broad signed-family theorem with state exponent seven and expected-time exponent three, as recorded by B's canonical PAP-0030 entry. Its old scoped review is pinned to commit `a0410b9`; it does not review the later G4 source or its Lean candidate.
4. **Harmonic supplement.** `harmonic_disagreement_supplement.md` proposes a distinct first-bit/hazard machine with state exponent five and expected-time polynomial exponent two plus an additional logarithmic factor in inverse accuracy. It is not implemented by `ReverseHierarchyEstimator.lean`; neither its mechanism nor its budget can be used for the plug-in construction.
5. **G4 C candidate.** The current G4 `main.tex` states the single-tree Shannon entropy theorem with the plug-in `(6,3)` schedule. It now includes an explicit paragraph recording the earlier signed-family formulation as a separate, unproved extension. The current theorem does not claim a signed-family upper bound. Its PDF/build receipt is still absent.

This is an explicit version/scope delta, not a correction attributed to the user: the single-tree theorem matches CSP-0008's Shannon-estimation contract, while the broader signed-family statement in the prior working manuscript is not derivable from the current machine. If retained as a theorem, it requires a separate family-indexed transducer and independent formal result. The current edition keeps the broader objective visible as an open extension instead of silently treating it as proved or silently merging it with the harmonic supplement.

## Exact G4 implementation and validation delta

`ReverseHierarchyEstimator.lean` defines the concrete `reverseHierarchyTransition` by `PMF.map` of the generic plug-in transition through `hierarchyTrialEmbedding`. Its source states selection and collection simulation equations. `ReverseHierarchyCounterBridge.lean` embeds the triangular counter into the rectangular accepted/one counters and proves the inverse identity under `ones ≤ accepted`.

**New G4 receipt 0005** checks the generic transition core under the shared lease. `trialTransition_eq_fixedCoinStep` proves, for every `Pure`/`Functor` distribution constructor, that every nonterminal update is the deterministic `trialStepWithCoin` update and that the terminal distribution is mapped through the actual done-state constructor. The same checked core proves rejection self-loops, accepted-count/one-count updates, terminal completion, absorbing output, finite rejected-prefix semantics, and preservation of the accepted/one invariant for every fixed terminal-coin outcome. Receipt `formalization_check_0005_trial_core_semantics_success.json` records Lean 4.33.1, one thread, `MemoryMax=805306368`, swap zero, 27-second CPU and 28-second wall ceilings, exit code zero, and no `sorryAx`; the listed foundational axioms are `propext` and `Quot.sound`. This is a generic one-step transition result; it is **not** a PMF-support or whole-trial stopped-history result.

Receipts 0001–0003 remain valid for their exact source hashes: triangular/rectangular counter arithmetic, generic accepted/one invariant, and D's concrete natural-number grid/register/output-index/per-layer state envelope. Receipt 0004 records two PMF import attempts exiting 134 under the unchanged cgroup and CPU limits. No dependency cache was regenerated and no memory/time limit was raised.

`finishHierarchyTrial_preserves_registerInvariant` is still an unchecked candidate. The induction proving that every state reachable from `hierarchyInitialState` satisfies the concrete shared-register invariant is open. The exact `Fintype.card` theorem for the triangular concrete state and its composition with the layer bound also remain unchecked. D's arithmetic receipt proves the polynomial layer envelope, not the actual complete machine cardinality by itself.

`ReverseHierarchyTrialSemantics.lean` proves/records the accepted-child first-hit parameter and accepted-word law conditional on a positive selected parent. That law is only for the accepted child bits: `FirstHit.oneStepMass_bernoulli` has masses `q_U` and `1-q_U`. It is not the success mass of the full plug-in trial.

For the full trial, write `q_U = p(U_1)/p(U)` for a positive-mass parent `U`, and let `m=m_r`. The success mass that the whole-trial marked kernel must produce is

`theta_r(p) = Σ_U p(U) Σ_{k=0}^m binom(m,k) q_U^k (1-q_U)^(m-k) h(k/m)`,

with zero-mass parents contributing zero. The marked label must include the selected parent, the `m` rejection-gap lengths, the accepted child word, and the terminal coin outcome. The selecting sample contributes `p(U)`; each gap contributes its rejection probability; the accepted word contributes its iid Bernoulli mass; the terminal coin contributes `h(k/m)` or `1-h(k/m)`. Summing the gap lengths gives the first-hit law, summing words of weight `k` gives the binomial coefficient, and summing parents gives `theta_r(p)` and its complement. The expected ordinary duration is `1 + m P_+(p) ≤ 1 + m P_r`, not `m` accepted steps alone.

A sample-only `MarkedRestart.Kernel` cannot distinguish the two terminal coin outcomes on the same sample path. The exact construction must augment each ordinary input with an independent private uniform seed (for example `Fin n × [0,1]` with input law times uniform measure), use the final accepted sample's seed to realize `h(k/m)`, and define disjoint measurable cylinders for parent/gap/word/coin labels. Its next state must be the actual `finishHierarchyTrial` result. `MarkedRestartWordLaw.lean` now contains a finite-horizon `trace_measure_finite` source theorem with validity indexed by remaining trials; this is needed so the final trial can advance to the next layer without inventing an absorbing layer state. That theorem is not yet kernel-checked or instantiated.

The remaining stochastic blocker is therefore the **augmented whole-trial marked kernel with mass `theta_r(p)`**, not the one-bit first-hit formula. Once its measurability, disjointness, mass, duration and actual next-state fields are proved, the finite-horizon marked-word theorem can supply the iid trial-output word for each layer. Then `EntropyTrialMean`, concentration, the checked register arithmetic, the concrete reachability invariant, state cardinality, and the ordinary-time/BOS interface can be composed. The actual risk and duration chain has not yet been kernel-checked end-to-end.

## Dependency and publication environment

The local Mathlib project is Lean 4.33.1 / revision `0df444a...`. Lean 4.36.0 is installed, but no matching Mathlib 4.36 dependency tree or Formal Papers v4.36.0 source/compiled `.olean` for `Papers.arxiv_2406_06312` or `Papers.arxiv_2411_01420` is available in the approved local environment. `BOSMachineCompiler.lean` and `EntropyLayerConcentration.lean` import those Formal Papers modules. Rebuilding dependency caches or changing toolchains is disallowed by the publication standard; the BOS minimax and concentration dependencies therefore remain a concrete compatibility blocker.

Windows MiKTeX-pdfTeX 4.23 is installed, but WSL has no `pdflatex`; the Windows executable is not controlled by the required `systemd-user-cgroup-v2` lease. No G4 TeX build was run outside that mechanism. The historical public edition's G4-BUILD-0001 receipt remains valid for the old `(7,3)` source/PDF pair only. The new G4 `(6,3)` source has no matching PDF or build receipt.

## Minimum next mathematical proposition

Prove and instantiate one **whole-trial marked kernel** for the actual homogeneous plug-in machine, on the augmented iid input/private-coin space. For each layer and each valid boundary state with a specified number of trials remaining, it must:

1. use the first ordinary observation to select the actual parent;
2. record every rejected observation as an elapsed ordinary step and a self-loop;
3. record exactly `m_r` accepted child observations and their bits;
4. use the private uniform seed at the final accepted step to realize `exactEntropyCoinTable`;
5. have success/failure mark masses `theta_r(p)` and `1-theta_r(p)` as displayed above;
6. return the actual state produced by `finishHierarchyTrial`, preserving the concrete register invariant;
7. have duration equal to `1 + Σ_i(g_i+1)` for the recorded gaps and expectation `1+m_r P_+(p)`;
8. satisfy the finite-horizon validity condition for `trace_measure_finite`, so the last trial of a layer may enter the next layer.

This proposition is the minimum stochastic bridge. It is not enough to assume an abstract Bernoulli word or to equate `FirstHit.oneStepMass_bernoulli` with `theta_r(p)`. After it is checked, prove the actual reachable-state register invariant and exact concrete cardinality, then compose the existing risk/duration arithmetic and BOS ordinary-time threshold. No `ReverseHierarchyPrincipalTheorem.lean` is currently claimed; writing one before these obligations are proved would package assumptions rather than close CSP-0008.
## Publication/version decision

The G4 C candidate is `G4-C1`, single-tree Shannon entropy, plug-in exponents `(6,3)`. Its TeX now explicitly identifies the earlier signed-partition family as an unproved separate extension; it does not transfer the public `(7,3)` broad-family claim or the supplement `(5,2)` hazard claim into the Shannon theorem. The G4 candidate currently has no matching PDF or `build_receipt.json`.

The historical public `(7,3)` TeX/PDF pair is already preserved and has B's G4-BUILD-0001 reproducibility receipt. That receipt must remain attached to the historical edition only. It cannot certify the new G4-C1 source. The G4 candidate was not built because the available TeX engine is Windows MiKTeX and WSL has no `pdflatex`; running the Windows process would bypass the required systemd cgroup lease. No out-of-lease compilation was attempted.

B remains the sole canonical CSP/PAP registry writer. B's `integration_pr21_worktree` currently contains a concurrent `papers/registry.json` edit; C4 has kept its own main-based worktree isolated and has not read-modify-written that file. C4's handoff supplies the exact proposed PAP-0030 metadata diff, current G4-C1 TeX hash, formal receipt paths/hashes, and the explicit `PDF_PENDING`/`LEAN_PARTIAL` limitations. The historical public review and receipt remain scoped to their exact old commit and are not transferred to G4-C1.

PR #12 remains Draft and targets `main`; the active branch contains only the two G4 C commits plus subsequent G4 C updates. No merge or resolution claim is made. A `ReverseHierarchyPrincipalTheorem.lean` has deliberately not been created as a package of assumptions. CSP-0008 remains open until the augmented whole-trial marked kernel, concrete reachable-state invariant, exact state cardinality, risk/duration composition, and BOS ordinary-time/minimax bridge are kernel-checked, and until the G4-C1 PDF is built from its exact TeX source with a matching receipt.
