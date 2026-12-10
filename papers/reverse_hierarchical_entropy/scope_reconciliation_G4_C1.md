# Scope reconciliation: PROMPT_INTEGRAL_C, BOS, PAP-0030 and G4-C1

Date: 2026-12-09
Status: editorial scope record; not a theorem-verification receipt.

## 1. Original research target is preserved

The original programme target, as recorded in `PROMPT_INTEGRAL_C` and the earlier PAP-0030 materials, is broader than the formal machine currently implemented. In particular, it includes the Shannon entropy tree construction and a generalization to signed linear combinations of conditional entropies associated with supplied families of partition pairs. The latter is not a corollary of the single-tree Shannon transducer. This G4-C1 edition does not declare that broader objective solved, withdrawn, or mathematically false.

## 2. What the current formal transducer actually represents

The concrete `reverseHierarchyTransition` has one global complete padded binary tree over one alphabet. Its state contains the current tree layer, a selected parent, accepted/one counters, and the shared accumulator register. It has no partition-pair tag, no coarse-cell index, no coefficient magnitude/sign, and no inactive-parent `none` outcome after selecting a pair whose first symbol lies outside its active coarse-cell partition. Consequently, its state type and transition kernel formalize Shannon entropy of one law only.

## 3. Version ledger — do not transfer exponents between mechanisms

| Version | Scientific scope | State/time complexity proposal | Evidence status |
|---|---|---|---|
| Historical public edition `a0410b9` | Broad signed partition-family formulation | `(7,3)` | Matched public TeX/PDF and G4-BUILD-0001 receipt; historical review applies only to that edition |
| G3 C working manuscript | Broad signed-family formulation | `(6,3)` | Working source only; no matching PDF/build receipt |
| G4-C1 current candidate | One complete padded tree; Shannon entropy only | `(6,3)` plug-in schedule | Partial Lean evidence; no principal theorem, PDF, or build receipt |
| Harmonic-disagreement supplement | Separate first-bit/hazard trial, with a proposed signed-family use | State exponent `5`; expected-time polynomial exponent `2` plus an additional logarithmic factor in inverse accuracy | Separate proposal; no matching G4 transducer or independent formal theorem |

The historical public `(7,3)` edition and the G3 broad-family `(6,3)` working source remain preserved. The harmonic `(5,2)` shorthand is incomplete unless the additional logarithmic factor is stated. The plug-in `(6,3)` schedule cannot inherit the harmonic mechanism's bounds.

## 4. What G4-C1 claims, and what it does not

G4-C1 claims only the single-tree Shannon plug-in theorem, with its own state and duration schedule. Its source explicitly records the earlier broader versions and the separate harmonic proposal. It retains conditional-entropy and mutual-information affine-fiber lower bounds as lower-bound-only results; it does not claim matching upper estimators for those functionals.

The signed-family upper-bound target remains open. To pursue it rigorously, a separate family-indexed transducer is required. At minimum, its persistent state must encode the partition-pair tag and active coarse cell, and its selection step must have an explicit inactive-parent outcome. Its transition must account for coefficient magnitudes and signs (including the signed bit-complement rule), prove the correct mixture/selection law, and include its own first-hit/terminal-coin marked kernel, register invariant, state cardinality, risk and expected-duration theorem. It then needs a separate formal result and independent resource accounting. The existing single-tree state count cannot be reused without proof.

## 5. BOS relationship

The BOS original (arXiv:2406.06312v3) is the external finite-state Shannon entropy estimation benchmark and lower-bound source used by the paper. The relevant upper-bound interface is a time-homogeneous finite-state estimator with a fixed initial state/decoder and a deterministic ordinary-time error guarantee; the lower-bound/minimax statement is a separate interface. G4-C1's TeX states the intended ordinary-time reduction, but the local formal compiler still imports Formal Papers v4.36 modules unavailable in the Lean 4.33.1/Mathlib environment. The BOS minimax composition is therefore not kernel-checked in this branch.

## 6. Publication decision

G4-C1 is a versioned working candidate, not a replacement of the public edition and not a resolution of the full PROMPT_INTEGRAL_C target. The current TeX copy, source hash, manifest, static source audit, build script, build blocker, separate supplement copy, and Lean receipts are recorded under `editions/20261209_g4_c1/`, `supplements/`, and `verification_receipts/G4_C4/`.

No G4-C1 PDF or `build_receipt.json` exists. The historical public G4-BUILD-0001 receipt applies only to its exact historical source/PDF pair. PAP-0030 and CSP-0008 canonical updates are proposed to B through separate before/after handoff files; C4 has not modified `main` or any canonical registry.

## 7. Charter, handover, registry and editorial-control alignment

| Governing artifact | Relevant requirement | G4-C1 handling | Remaining item |
|---|---|---|---|
| `quant_local_AI_research_lab_v4_prepared_20261209/PROMPT_INTEGRAL_C.md` and `00_COMMON_CHARTER.md` | Preserve the full research target, role separation, shared lease and evidence provenance | The signed-family objective is explicitly retained as an open separate extension; G4 works only on its main-based branch; B remains canonical writer; resource ceilings are unchanged | Continue the independent family-indexed theorem only after the Shannon line is closed; do not merge G4 into `main` |
| G3 handover evidence `F3-SRC-0008` and `F3-XFER-0039` | A first accepted-bit law does not by itself identify the full PMF trial, terminal coin or actual next state | The new augmented-history specification includes parent selection, every rejection gap, accepted word, independent terminal seed, exact `theta_r(p)` and `finishHierarchyTrial` | Kernel-check the cylinder kernel and its concrete PMF marginal; the G3 handover is evidence, not current operational authority |
| B `PUBLICATION_STANDARD.md` | Exact TeX/PDF correspondence, reproducible build, embedded-font/page/reference checks, authentic receipt and no resource-limit escalation | G4-C1 has a frozen source, manifest, static TeX audit, `-recorder` build script, script syntax check and explicit blocker | Build PDF and receipt only in approved WSL with the listed tools under the existing cgroup; no Windows MiKTeX bypass |
| B `papers/registry.json` schema and PAP-0030 entry | Versioned edition path, source/PDF hashes, receipt, review state and history; B alone writes the canonical registry | The G4 handoff supplies a field-by-field before/after entry and a base-registry SHA-256 guard; it preserves the historical public edition and sets the new review/PDF states pending | B must compare the base hash before applying; regenerate if the registry has changed |
| Repository TeX article template | Author-neutral draft, standard theorem/proof/citation structure, no claims beyond evidence | G4-C1 remains author-neutral and the static checker verifies braces, environments, labels, references, citations and bibliography keys | The exact template file/blob identity has not yet been attached to the manifest; template-level visual/layout review remains pending until the authorized PDF build |

The role/authority and mathematical-scope checks are complete at the source-document level. The exact TeX template identity and final PDF-level editorial checks are not claimed complete.

## 8. Current mathematical blocker

The immediate Shannon-machine blocker is the augmented whole-trial marked kernel. Its success mass is

\[
\theta_r(p)=\sum_{U:p(U)>0}p(U)\sum_{k=0}^{m_r}
  \binom{m_r}{k}q_U^k(1-q_U)^{m_r-k}h(k/m_r),
\qquad q_U=p(U_1)/p(U).
\]

This is not the one-accepted-child first-hit mass `q_U` or `1-q_U`. The marked kernel must include parent selection, rejection gaps, all accepted child bits, the independent terminal coin, the actual `finishHierarchyTrial` next state, and ordinary duration. Only after this is kernel-checked can the finite restart word law, risk, duration, reachable register/cardinality, and BOS ordinary-time/minimax results be composed.
