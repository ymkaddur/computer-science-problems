# Finite-trace semantics supplement — 10 December 2026

[Mathematical source](../../finite_trace_semantics_and_bos_bridge.md)

Status: `SOURCE_ONLY`; matching PDF and build receipt are `PDF_PENDING`. The source has not received independent mathematical review or an end-to-end kernel check.

This edition isolates the Shannon single-tree closure of the complete-trial law, finite concatenation, exact allocated state cardinality, reachable no-wrap invariant, deterministic ordinary-time risk, and direct alignment with the Berg--Ordentlich--Shayevitz finite-state model. It deliberately does not restate the broader signed-partition theorem from the earlier working manuscript.

The source uses a nonnegative finite-trace semantics rather than the PMF, measure, finite-cardinality, and external model imports that blocked earlier formal integration. Its primary external dependency is the model and lower bound in Berg, Ordentlich and Shayevitz, arXiv:2406.06312v3, equations (1)--(3) and Theorem 2, equation (7). Hoeffding's bounded-sum inequality is used for the layer risk.

| Source | Git blob | SHA-256 |
|---|---|---|
| `finite_trace_semantics_and_bos_bridge.md` | `cfb4e0cacb96e17c0a1c51d29b9e49378d1d0048` | `11c51e7543ed61e9778e3151b8aa86b8aef9a563617a919cf6b9f95e6b3a6a53` |

The canonical CSP-0008 status remains unchanged pending independent review, formal verification, priority assessment, and canonical integration.
