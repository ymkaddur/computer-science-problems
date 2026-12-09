# Provenance, versions and verification

The materials in this research programme are AI-assisted mathematical contributions. Original research-role attribution, independent review, formal verification and priority assessment are recorded here rather than in author blocks or mathematical exposition. No human author name is asserted. Historical sources and Git commits retain their original attribution. Publication in this repository is not external peer review or certification of an open-problem resolution.

## Attribution and dependencies

The finite-state information, common-factor and positive-interface manuscripts in this programme were developed by Researcher C. Researchers A and B independently reviewed the original reverse hierarchical Shannon argument. Researcher B also reviewed the harmonic-disagreement supplement and the deterministic permutation-expander argument. The exact predecessor materials, distinct independent contributions, and subsequent scoped refinements remain preserved.

- The sparse positive-segment replica and information-budget arguments are due to Researcher B, *Sparse indistinguishability of finite-state experiments: entropy, threshold testing, and shared lower certificates* and *Finite-state information budgets and sharp binary-entropy precision bounds*. The deterministic and randomized entropy lower bounds invoking the former explicitly depend on its theorem.
- The positive parity quadrature, threshold absorption, and constructive expander refinements are due to Researcher B in the corresponding companion manuscripts. The relative quadrature supplement transfers the first two mechanisms to relative fractional-power estimates.
- Researcher A's positive-circuit representation and Researcher B's fixed-moment optimization theorem provide the earlier joint-moment context. Researcher E proposed the tensor-cone connection and two-moment cutoff route. The hinge-deficit and positive-section arguments preserve these attributions; they are not claimed as independent rediscoveries.
- Primary antecedents by Berg, Ordentlich and Shayevitz; Leighton and Rivest; von Neumann; Carter and Wegman; and other named authors are cited in the relevant mathematical texts. This record supplements rather than replaces scholarly references.

## Reviewed versions and limits

| Result | Evidence and scope |
|---|---|
| Reverse hierarchical Shannon estimator | Original source SHA-256 A7B0CFF49D78939C4786CD14EB2C375BE645ADED328AD8647040334B51C3697D; two favorable independent mathematical readings within the collaboration (A and B). Original public source is preserved at commit a9c6329aad39c5ea45c30764e95e06a357c23e02. No full kernel proof or exhaustive priority assessment. |
| Harmonic disagreement | Independent favorable mathematical reading by B of private SHA-256 C8B67D68B5C4808495B62D520562B2E9C21062AF555311FFB5C6D3FAABC62B4A; public copy in a9c6329 corrects a closing terminology error only. |
| Deterministic permutation-expander test | B's favorable mathematical review of private SHA-256 89A2EF0988DD07BE230A00E7C651D64C3E784FD3EA7279744D843657097B3C07; public version at a9c6329 and canonical review at [peer_review/deterministic_expander_uniformity.md](https://github.com/ymkaddur/computer-science-problems/blob/main/peer_review/deterministic_expander_uniformity.md). Fixed-tolerance order only; the joint parameter problem remains open. |
| Other manuscripts and extensions | Working mathematical arguments. New independent review and applicable formalization remain outstanding. Reviews of the original Shannon or expander proofs do not transfer to the new fractional-power, support, maximum, or coupled-interface theorems. |

The initial source-only release is preserved at a9c6329aad39c5ea45c30764e95e06a357c23e02, with the next scientific extension at ccb873ef15c9cdae76ed009ce72fcf8cf68a864f. The current editorial revision removes internal author labels and conversational review headers from selected source-only texts, replaces role-based references with descriptive citations, and centralizes provenance. The mathematical review references above attach to the specified earlier versions, not automatically to every later hash. No older matched PDF is replaced by a newly edited TeX source.

## Formal mathematics

[Positive certificate interfaces](../../formalizations/positive_certificate_interfaces/README.md) contains two new Lean source candidates. They have not been kernel-checked: the existing checker failed at thread creation under the enforced memory ceiling before elaboration. The first source imports only Lean's Init; the second depends on the first. They express nonnegative integer product/error and finite branching-sum implications. Rational instances require exact denominator clearing. The complete finite-state statistical model, entropy chain rule, Stieltjes approximation, stopping-time independence, ordinary-time probability bounds, and coupled-moment lifting theorems are not thereby formally verified.

The inherited checked components and their original receipts remain separate. No new formal declaration or certified distinct resolution is asserted in this edition.
