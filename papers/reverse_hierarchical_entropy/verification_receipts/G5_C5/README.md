# G5-C5 verification receipt for the CSP-0008 trace supplement

`formalization_check_0001_finite_trace_bos_success.json` records one successful bounded Lean 4.33.1 kernel check of the two `Init`-only modules:

- `formalizations/reverse_hierarchical_entropy/FiniteTraceKernel.lean`
- `formalizations/reverse_hierarchical_entropy/LiteralStateBOS.lean`

The checked core covers deterministic complete traces, a generic normalized finite law after first-hit reduction, finite ranked concatenation, exact triangular and heterogeneous state-slot counts, an explicit `Fin S` encoding, a binary-private-coin transition lift, and scaled ordinary-time risk. The receipt contains no `sorryAx`.

The receipt is deliberately narrower than the written Shannon theorem. The countable geometric first-hit sum, Real entropy probabilities, analytic concentration and limsup adapter remain written mathematics rather than kernel-checked declarations. No claim is made for arbitrary signed partition families, a matching PDF, independent review, priority certification or canonical resolution.
