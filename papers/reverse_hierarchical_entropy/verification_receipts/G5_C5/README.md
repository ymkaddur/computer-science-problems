# G5-C5 verification receipts for the CSP-0008 trace supplement

`formalization_check_0001_finite_trace_bos_success.json` records one successful bounded Lean 4.33.1 kernel check of the two `Init`-only modules:

- `formalizations/reverse_hierarchical_entropy/FiniteTraceKernel.lean`
- `formalizations/reverse_hierarchical_entropy/LiteralStateBOS.lean`

The checked core covers deterministic complete traces, a generic normalized finite law after first-hit reduction, finite ranked concatenation, exact triangular and heterogeneous state-slot counts, an explicit `Fin S` encoding, a binary-private-coin transition lift, and scaled ordinary-time risk. The receipt contains no `sorryAx`.

The receipt is deliberately narrower than the written Shannon theorem. The countable geometric first-hit sum, Real entropy probabilities, analytic concentration and limsup adapter remain written mathematics rather than kernel-checked declarations. No claim is made for arbitrary signed partition families, a matching PDF, independent review, priority certification or canonical resolution.

formalization_check_0002_concrete_schedule_risk_success.json records the additive bounded check of ConcreteScheduleRisk.lean. It checks the actual finite layer schedule, its literal cardinality instantiation, the shared-register finish transition and no-wrap invariant, the full remaining-trial decrement, the finite geometric first-hit identity with an explicit rejection tail, and a uniform deterministic-time risk theorem with the BOS quantifier order. The new receipt also contains no sorryAx.

The second receipt still does not claim the analytic limit of the rejection tail, a Real entropy-probability instance, plug-in bias, Hoeffding or Markov inside a probability library, the full symbol-to-parent transducer as one Lean object, or the topological supremum-limsup expression. It narrows those debts without promoting them to kernel coverage.

`formalization_check_0003_integrated_shannon_bridge_success.json` records the successful bounded check of `ShannonIntegratedBridge.lean`. It connects actual padded input symbols to their unique parent and child, specializes deterministic complete traces to that geometry, pushes any normalized finite input law to padded parents, normalizes the complete parent/word/terminal law, defines the complete homogeneous semantic machine with a supplied fixed entropy-coin table and decoder, compiles it to the literal `Fin S` carrier, and proves exact state-count and transition simulation. It also derives one law-independent ordinary-time threshold from separately stated terminal and unfinished-mass certificates without assuming the final supremum-limsup conclusion. The receipt contains no `sorryAx`.

The third receipt leaves only analytic kernel adapters: a Lean real-probability instance, the real rejection-tail limit, identification of the terminal table with `h(k/m)`, plug-in bias, Hoeffding and Markov in a probability library, and the final topological `sup_p limsup_t` theorem. These links are proved in the written Shannon-only closure. No receipt extends the result to arbitrary signed partition families.

`formalization_check_0004_actual_machine_analytic_adapter_success.json` records the successful bounded check of the final machine-specific interface. It attaches every risk, unfinished-mass and terminal-bad quantity to the exact compiled `directShannonBOS params program` machine, derives that same machine's literal state count, and proves one law-independent ordinary-time threshold from local terminal and time budgets. The final contract is not assumed as a certificate field. This receipt also contains no `sorryAx`.

The fourth receipt does not promote the remaining real analytic lemmas to kernel coverage. It closes the logical attachment between the already checked machine and the abstract analytic inputs; those inputs must still be supplied by the written real-probability proof or a future probability-library formalization.
