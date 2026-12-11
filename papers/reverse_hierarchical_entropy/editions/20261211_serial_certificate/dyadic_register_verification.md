# Exact dyadic register — bounded verification receipt

11 December 2026. Supplement to verification_scope.md; the earlier receipt remains intact.

The previously unresolved dyadic register candidate (attempt 0022, timeout) was narrowed to the actual parity-block compiler import. Attempt 9001 exited 1: a rewrite unfolded the register count without retaining the dependent positivity witness of the stage. The repair keeps the stage projections intact until boundedIndex_value is applied, then unfolds the advance map. Attempt 9002 exited 0 under the existing single shared reservation, 805306368 bytes, zero swap, CPU quota 100%, one Lean thread, bounded 25-second job with termination grace. The observed job output confirms its own reservation was released after observed exit. No dependency or toolchain change. Earlier attempts preserved.

Lean 4.33.1, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6.

Exact source SHA-256: 7838abdf16a82c45d623fe6f3ba6e48d152c6eea916630d4ab0853fab90f3ef7
Exact olean SHA-256: 60ea49ccd7bf2ab0e6b1225aa7abbae3f128c5c8beed692db25c7ce44e29e308

Observed named axiom audit (transcription, not a verbatim transcript):

| Declaration in FiniteDyadicRegister | Axioms |
|---|---|
| advanceWord_append | propext, Classical.choice, Quot.sound |
| blockTrials_dvd | propext |
| layer_advance_exact | propext, Classical.choice, Quot.sound |
| layer_rescale_common | propext, Quot.sound |

These are four additional checked declarations, for 61 cumulatively in the active/serial C7 receipts. The checked source proves the actual ordered layer's bounded register evaluation, including the final output scaling, and exact change of denominator between divisible layers. The full word-to-moment/decoder composition, scalar entropy bias, real ordered instance and analytic/limiting shell remain to be integrated or checked. No full CSP-0008 closure is claimed.

Reproduction uses the inherited finite-law artifacts and the successful perturbation/block/compiler artifacts, with exact manifest validation in the bounded C7 checker. The successful source and olean are preserved in math_attempt_9002. Do not infer success for attempt 9001 or for the earlier failed PDF preflight. PDF_PENDING remains.

The binary decision-risk supplement is a separate written theorem with explicit scope, classical antecedents and intermediate state accounting. No Lean certificate or independent review of it is asserted here.
