# Formalization scope — G5-C5 trace-semantics edition

The source edition now has two successful bounded `Init`-only kernel receipts. The formal code is intentionally split from the analytic probability imports that failed in G4.

| Written link | Kernel declaration | Effective status |
|---|---|---|
| Rejection self-loops, accepted observations, terminal private bit, exact ordinary trace length | `FiniteTraceKernel.trialRunSelectedSegments_complete`, `completeTraceDuration_eq` | kernel checked |
| Finite parent/accepted-word/terminal-bit law after the geometric first-hit marginal has been supplied | `FiniteTraceKernel.completeTrialLaw_normalized` | kernel checked, abstract weight algebra |
| Product law under a remaining-trial schedule | `FiniteTraceKernel.pathMass_eq_scheduled` | kernel checked |
| Same-layer and layer-boundary decrement of the finite remaining rank | `remainingTrials_same_layer`, `remainingTrials_layer_boundary` | kernel checked |
| Triangular counter size `m(m+1)/2` | `LiteralStateBOS.triangularSize_closed` | kernel checked |
| Exact allocated heterogeneous hierarchy slots and explicit `Fin S` carrier | `codeCard_layerCode`, `codeCard_hierarchyCode`, `codeDecode_encode` | kernel checked |
| Transition simulation on the compiled finite carrier | `liftBinaryStep_simulation`, `compileBinaryBOS_next` | kernel checked |
| Terminal-bad plus unfinished-event arithmetic and eventual deterministic-time bound | `ordinaryRisk_scaled`, `eventuallyAtMost_of_terminal_and_tail` | kernel checked in scaled natural-number form |
| Concrete layer list and literal hierarchy cardinality for the published schedule | `ConcreteScheduleRisk.scheduleFrom_length`, `activeSlotCount_scheduleFrom`, `concreteHierarchyCardinality` | kernel checked |
| Same-layer, next-layer and final-output finish transition with reachable register invariant | `finishTrial_same_layer`, `finishTrial_next_layer`, `finishTrial_output`, `finishTrial_preserves_valid` | kernel checked |
| Exact no-wrap divisibility and next-register representation | `gridDenominator_dvd_nextTrialCount`, `nextRegister_eq_scale_mul`, `nextRegisterRepresents` | kernel checked |
| Complete remaining-trial budget on same-layer, boundary and final-layer cases | `concreteRemainingBudget_same_layer`, `concreteRemainingBudget_layer_boundary`, `concreteRemainingBudget_final_layer` | kernel checked |
| Finite first-hit geometric normalization with explicit rejection tail | `geometricPrefix_with_tail`, `firstHitPrefix_with_rejection_tail` | kernel checked; analytic tail limit remains |
| Uniform all-laws terminal-plus-tail threshold with BOS quantifier order | `uniformEventuallyAtMost_of_terminal_and_tail`, `uniformBOS_scaled_threshold` | kernel checked in scaled natural-number form |

The following links remain written proofs rather than kernel-certified results:

1. proving that the explicit real rejection tail tends to zero for every positive selected-parent mass, which converts the checked finite prefix identity into the countable conditional child law;
2. instantiating the abstract weight algebra with nonnegative real probabilities and the exact fixed coin `h(k/m)`;
3. the binary plug-in bias, Hoeffding and Markov probability inequalities;
4. connecting the padded symbol-to-parent and child maps to the checked concrete schedule and finish operation in one full machine object; and
5. converting the checked uniform eventual bound to the topological `sup_p limsup_t` expression over real probabilities.

These are certification debts, not hidden assumptions in the written source. The direct transition table and analytic derivations remain in `finite_trace_semantics_and_bos_bridge.md`. The receipts are `../../verification_receipts/G5_C5/formalization_check_0001_finite_trace_bos_success.json` and `../../verification_receipts/G5_C5/formalization_check_0002_concrete_schedule_risk_success.json`.
