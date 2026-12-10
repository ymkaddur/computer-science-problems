# Finite-trace semantics supplement — 10 December 2026

[Mathematical source](../../finite_trace_semantics_and_bos_bridge.md) ·
[Formalization scope](formalization_scope.md) ·
[Priority and provenance](priority_and_provenance.md) ·
[Kernel receipt](../../verification_receipts/G5_C5/formalization_check_0001_finite_trace_bos_success.json) ·
[Schedule/risk kernel receipt](../../verification_receipts/G5_C5/formalization_check_0002_concrete_schedule_risk_success.json) ·
[Integrated Shannon bridge receipt](../../verification_receipts/G5_C5/formalization_check_0003_integrated_shannon_bridge_success.json) ·
[Actual-machine analytic adapter receipt](../../verification_receipts/G5_C5/formalization_check_0004_actual_machine_analytic_adapter_success.json) ·
[Publication manifest](publication_manifest.json)

Status: `WORKING_PROOF`, `KERNEL_CHECKED_INTEGRATED_FINITE_MACHINE`, `PDF_PENDING`. The complete Shannon-only argument is written; four `Init`-only modules have successful bounded kernel receipts. The actual padded machine and finite-law bridge are checked. Real-probability analytic adapters, independent review, exhaustive priority assessment and canonical adjudication remain pending.

This edition isolates the Shannon single-tree closure of the complete-trial law, finite concatenation, exact allocated state cardinality, reachable no-wrap invariant, deterministic ordinary-time risk, and direct alignment with the Berg--Ordentlich--Shayevitz finite-state model. It deliberately does not restate the broader signed-partition theorem from the earlier working manuscript.

The source uses a nonnegative finite-trace semantics rather than the PMF, measure, finite-cardinality, and external model imports that blocked earlier formal integration. Its primary external dependency is the model and lower bound in Berg, Ordentlich and Shayevitz, arXiv:2406.06312v3, equations (1)--(3) and Theorem 2, equation (7). Hoeffding's bounded-sum inequality is used for the layer risk.

The checked core consists of:

- `formalizations/reverse_hierarchical_entropy/FiniteTraceKernel.lean`, covering deterministic complete traces, finite normalized laws, ranked concatenation and scaled ordinary-time risk;
- `formalizations/reverse_hierarchical_entropy/LiteralStateBOS.lean`, covering the explicit finite code, triangular cardinality, heterogeneous hierarchy slots and the Fintype-free BOS-shaped transition lift; and
- `formalizations/reverse_hierarchical_entropy/ConcreteScheduleRisk.lean`, covering the actual finite schedule, literal cardinality instantiation, finish/no-wrap invariant, complete remaining budget, finite first-hit prefix with rejection tail, and uniform all-laws ordinary-time risk threshold; and
- `formalizations/reverse_hierarchical_entropy/ShannonIntegratedBridge.lean`, covering the padded parent/child geometry, actual input-law pushforward, normalized complete trial law, full homogeneous semantic machine, exact `Fin S` compilation, and a non-circular ordinary-time analytic interface attached to that exact compiled machine.

Exact Git blobs and SHA-256 values are recorded in the publication manifest. The source-only TeX audit is in `tex_static_check.json`; `build_status.json` records that no PDF build was attempted and no stale PDF was reused.

No PDF was built because a PDF build was not mathematically necessary for the kernel step and no separate bounded build was consumed. The canonical CSP-0008 status remains unchanged pending independent review, completion of the analytic formal adapters, priority assessment, matching PDF provenance and canonical integration.
