# Formalization scope — G5-C5 trace-semantics edition

The source edition now has a successful bounded `Init`-only kernel receipt. The formal code is intentionally split from the analytic probability imports that failed in G4.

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

The following links remain written proofs rather than kernel-certified results:

1. summing the countably many rejection gaps to the conditional child law;
2. instantiating the abstract weight algebra with nonnegative real probabilities and the exact fixed coin `h(k/m)`;
3. the binary plug-in bias, Hoeffding and Markov probability inequalities;
4. the complete concrete reverse-hierarchy schedule and register update as one imported-free Lean object; and
5. converting the eventual all-times risk statement to the topological `sup_p limsup_t` expression.

These are certification debts, not hidden assumptions in the written source. The direct transition table and analytic derivations remain in `finite_trace_semantics_and_bos_bridge.md`. The receipt is at `../../verification_receipts/G5_C5/formalization_check_0001_finite_trace_bos_success.json`.
