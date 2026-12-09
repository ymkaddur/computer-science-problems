# G4-B consolidated evidence — 9 December 2026

**Canonical writer:** `QLA_CS_LAB_4_B_20261209`

**Integration base:** `c2ae2b293f37fe490efcf56deafd637180a82803`

**Branch:** `research/b-g4-portfolio-editorial-20261209`
**Authority:** sole canonical registry and Git integration writer under the G4 canonical-writer receipt.

## Reconciled portfolio

| Measure | Verified count |
|---|---:|
| Candidate records | 97 |
| `OPEN_SUPPORTED` | 74 |
| Stable problem IDs | 75 |
| Unassigned candidates | 22 |
| Target | 1,000 |

The G4 baseline was 66 `OPEN_SUPPORTED`. Batch 0002 admitted CSP-0068–0074 (seven problems); batch 0003 admitted CSP-0075 (one problem). Therefore the actual increment is **eight**, not nine. The earlier G4-B narrative that said nine was a reporting error and did not correspond to a registry entry or receipt. The batch receipts preserve previous and resulting registry SHA-256 values.

| ID | Source problem | Topic |
|---|---|---|
| CSP-0068 | Erdős #479 | Exponential congruences |
| CSP-0069 | Erdős #544 | Ramsey increments |
| CSP-0070 | Erdős #30 | Sidon-set error term |
| CSP-0071 | Erdős #552 | (C_4)-star Ramsey deficit |
| CSP-0072 | Erdős #1035 | Spanning hypercubes in dense graphs |
| CSP-0073 | Erdős #592, corrected three-summand case | Ordinal partition calculus |
| CSP-0074 | Erdős–Lovász–Tihany #628 | Chromatic graph splitting |
| CSP-0075 | Erdős #28 | Additive-basis representation functions |

Every admission has a problem card, exact statement, primary-source pointer, current-status evidence, known partial progress and distinctness rationale. Rejected near-misses (including status-conflicted Erdős #81 and source-mismatched #545) remain excluded from `OPEN_SUPPORTED`.

## Pull requests and source provenance

| PR | State at this evidence cut | Scope |
|---|---|---|
| #8 | Merged at `c2ae2b293f37fe490efcf56deafd637180a82803` | D's finite stochastic invariant-row core and independent CSP-0028 review |
| #9 | Merged | F's BOS finite-state prior-art map |
| #10 | Merged | B's PAP registry and CSP-0008 working preprint |
| #11 | Open, owned by F | NEXUS historical-source crosswalk and RECENT48 primary literature; not B's admissions PR |
| #12 | Open draft, owned by C | CSP-0008 principal blocker |
| #13 | Open draft, owned by D | Terminal recurrent-class stationary chart bridge; not yet kernel-verified |

B's portfolio/editorial integration is submitted separately as PR #14. PR #11 is not repurposed or overwritten. G3-B's dirty worktree remains untouched; the integration branch is a fresh worktree based on current `origin/main`.

## CSP-0028 verification boundary

D's `FinitePacketStationaryPositive.lean` source and follow-on terminal-SCC/chart modules are mathematical working candidates. The reviewed source depends on Mathlib rank-nullity and ordered-field finite-sum modules. The last bounded attempt compiled the Init-only graph dependency, then timed out compiling the rank-nullity dependency before the positive-row target started. The final source hash was edited after that attempt. The shared `generation_2/compute_lease.json` is absent at this evidence cut; no new Lean run is authorized. No declaration in the positive-row, stationary-chart, finite-occupation or entropy-composition chain is promoted to kernel-verified here.

The required composition still includes: derive actual terminal-SCC partition/carriers; construct normalized positive stationary rows on those carriers; pass the rows through `AffineKernelChart`; prove the finite reference packet/occupation and exit-flux identities; instantiate residual/entropy separation over `Real`; and compose the affine-fibre indistinguishability with the finite-horizon reader contradiction in the principal theorem. The principal CSP-0028 theorem remains open and unverified.

## PAP audit

The 38-record PAP registry is committed with individual per-paper PDF/TeX Git blob checks and page counts. There are 37 extant PDFs: all pass `pdfinfo`, are A4, have all fonts embedded, and match their pinned TeX/PDF Git blobs. They total 268 pages (3–13 pages per PDF). PAP-0009 has a Markdown working proof only, so it remains `PDF_PENDING`.

PAP-0030 is `MATCHED_AND_REGISTERED` with `build_receipt_g4_0001.json`: the exact pinned TeX source compiled twice with MiKTeX-pdfTeX, both exits zero; all eleven A4 rendered pages are pixel-identical to the registered PDF at 120 dpi, and extracted text matches. The reproduction PDF differs at the byte/object metadata level, so the historical PDF remains intact. One non-fatal underfull-box warning remains; there are no overfull boxes or unresolved references. Mathematical proof and priority states remain unchanged.

PAP-0001–0029 and PAP-0031–0038 remain `BUILT_UNCHECKED` (36 records); no build receipt is inferred from historical PDF existence or Git hash matching. Thirty-six title pages contain internal researcher/generation labels. New anonymous/neutral editions are required, while the historical editions and their source/PDF hashes remain immutable. The new neutral-edition work is not represented as complete in this PR.

## Canonical writer and resource boundary

The canonical-writer receipt identifies B as sole G4 registry/Git integration writer. The identity activation nonce and canonical claim nonce are both preserved as separate recorded values. No shared Lean lease was acquired because the expected lease file is absent. This integration performs no model, weights, inference, training, benchmark, CUDA or experiment work.

## Evidence files

- `problem_registry/registry.json`
- `generation_4/admission_batch_0002.json`
- `generation_4/admission_batch_0003.json`
- `generation_4/canonical_writer.json`
- `generation_4/identity.json`
- `generation_4/paper_pdf_audit_0002.json`
- `papers/registry.json`
- `papers/reverse_hierarchical_entropy/editions/20261209/build_receipt_g4_0001.json`
- `papers/README.md`
