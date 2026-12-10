# G5-C5 verification receipts for the CSP-0008 trace supplement

`formalization_check_0001_finite_trace_bos_success.json` records one successful bounded Lean 4.33.1 kernel check of the two `Init`-only modules:

- `formalizations/reverse_hierarchical_entropy/FiniteTraceKernel.lean`
- `formalizations/reverse_hierarchical_entropy/LiteralStateBOS.lean`

The checked core covers deterministic complete traces, a generic normalized finite law after first-hit reduction, finite ranked concatenation, exact triangular and heterogeneous state-slot counts, an explicit `Fin S` encoding, a binary-private-coin transition lift, and scaled ordinary-time risk. The receipt contains no `sorryAx`.

The receipt is deliberately narrower than the written Shannon theorem. The countable geometric first-hit sum, Real entropy probabilities, analytic concentration and limsup adapter remain written mathematics rather than kernel-checked declarations. No claim is made for arbitrary signed partition families, a matching PDF, independent review, priority certification or canonical resolution.

formalization_check_0002_concrete_schedule_risk_success.json records the additive bounded check of ConcreteScheduleRisk.lean. It checks the actual finite layer schedule, its literal cardinality instantiation, the shared-register finish transition and no-wrap invariant, the full remaining-trial decrement, the finite geometric first-hit identity with an explicit rejection tail, and a uniform deterministic-time risk theorem with the BOS quantifier order. The new receipt also contains no sorryAx.

The second receipt still does not claim the analytic limit of the rejection tail, a Real entropy-probability instance, plug-in bias, Hoeffding or Markov inside a probability library, the full symbol-to-parent transducer as one Lean object, or the topological supremum-limsup expression. It narrows those debts without promoting them to kernel coverage.
