# PAP Registry Schema and Editorial Invariants

**Schema version:** 1.0  
**Applies to:** papers/registry.json  
**Authority:** G5 canonical writer
**Established:** 10 December 2026 by G4; adopted and reconciled by G5 on the same date

## 1. Provenance and compatibility

The canonical repository did not contain a file named PAPER_REGISTRY_SCHEMA.md when this audit began. This document formalizes the structure already used by the 38 records in papers/registry.json; it is a documented schema contract, not evidence that a pre-existing schema file was followed. The registry remains the machine-readable source of truth. Unknown historical metadata must remain explicitly UNKNOWN, null, or empty rather than being inferred from a PDF or folder name.

The JSON root is an object with:

| Field | Type | Requirement |
|---|---|---|
| schema_version | string | Required; currently 1.0. |
| updated_utc | ISO-8601 UTC string | Required. |
| canonical_main_commit | full Git commit SHA | Required; the canonical commit against which the inventory was audited. |
| entries | array of paper records | Required; one record per stable PAP-NNNN identifier. |

## 2. Paper record

Every entries[] object contains:

- Identity and description: paper_id, slug, path, title, abstract.
- Attribution and version metadata: byline, byline_basis, version, created_utc, updated_utc, source_commit.
- Independent maturity fields: manuscript_type, proof_state, lean_state, mathematical_review_state, formal_review_state, prior_art_state, pdf_state, external_status.
- Relationships and evidence: keywords[], linked_problem_ids[], claims[], reviews[], sources[], limitations[], related_paper_ids[], changelog[].
- Immutable current-edition pointer: edition.
- Formalization inventory: formalization.
- Optional correction links: supersedes and corrects, each a string identifier or null.

paper_id is unique and stable. slug and path identify the paper folder and are not substitutes for paper_id. Arrays must remain arrays even when empty. claims, reviews, and sources are structured objects; limitations and changelog are strings. A claim object records at least its label/title, scope, stable claim identifier, and exact statement file. A review object records reviewer/role, date, exact reviewed commit, scope, outcome, objections and any responses. A source object records its URL, title, source kind, version, authors, venue, relevance and any inspected sections.

The current observed status values are:

| Field | Values currently used |
|---|---|
| manuscript_type | WORKING_PAPER, PREPRINT, RESEARCH_NOTE |
| proof_state | UNKNOWN, WORKING_PROOF |
| lean_state | UNKNOWN, PARTIAL |
| mathematical_review_state | UNKNOWN, PASSED_WITH_SCOPE |
| formal_review_state | UNKNOWN |
| prior_art_state | UNKNOWN, PARTIAL |
| pdf_state | MATCHED_AND_REGISTERED |
| external_status | UNKNOWN |

These are observed values, not permission to promote maturity. Any new status value must be defined in this document and supported by evidence before use. UNKNOWN is a valid explicit state, not a missing value.

The G6 source-only records also use NONE for Lean or review fields (no qualifying check or verdict), PDF_PENDING (no matching PDF receipt), and NOT_SUBMITTED (no external submission). In a PDF_PENDING edition the PDF path/hash/blob, receipt and page count are null. A review request or author recheck is recorded in limitations and changelog, not as a completed independent review. An unchecked candidate is not a verified module in the formalization inventory.

## 3. Current edition object

edition is an object containing:

| Field | Type |
|---|---|
| path, commit, main_tex, tex_sha256, main_pdf, pdf_sha256, build_receipt, tex_git_blob, pdf_git_blob | strings |
| page_count | positive integer |
| references_bib, bib_sha256, bib_git_blob | string or null |

The paths in main_tex, main_pdf, build_receipt, and optional bibliography fields are repository-relative and must resolve exactly. SHA-256 values are lowercase 64-character hexadecimal strings. Git blob fields are the exact blob IDs for the corresponding files at the recorded edition commit. commit is the immutable edition commit; it is not silently rewritten to the current main.

An edition is immutable once registered. Corrections or new editorial builds create a new edition directory and update the pointer/changelog; they never move, overwrite, or delete an earlier edition. The changelog must retain the previous edition path, commit and relevant source/PDF hashes.

## 4. Formalization object

formalization contains arrays modules, declarations, source_hashes, receipts, axiom_reports, plus string fields toolchain and mathlib_revision. Empty arrays and UNKNOWN strings are valid. A module or declaration is not verified merely because it appears here: each verification claim must point to an exact source hash, toolchain, dependency revision, bounded command receipt, exit code and #print axioms output.

## 5. Editorial matching rule

pdf_state = MATCHED_AND_REGISTERED is permitted only when all of the following hold for the same edition:

1. The exact TeX source and PDF exist at their registered paths and their SHA-256 hashes equal edition.tex_sha256 and edition.pdf_sha256.
2. The recorded Git blob IDs match the exact files at the recorded edition commit.
3. A build receipt exists, names the exact TeX source, records successful build exit codes, and its source/PDF hashes match the files.
4. The receipt records successful PDF structure inspection, A4 page geometry, embedded fonts, rasterization of every page, no unresolved references, and no overfull layout boxes.
5. edition.page_count equals the inspected PDF page count.

If a build receipt or any required comparison is absent, use a less mature editorial state such as BUILT_UNCHECKED or PDF_PENDING; do not infer a match from co-location. A byte-different reproduction PDF may support a match only when the receipt records the exact source, normalized-text comparison and page-image comparison, and the registered historical PDF remains unchanged.

## 6. Maturity separation

Editorial build status is orthogonal to mathematical proof, Lean verification, independent review, priority, authorship, acceptance and external publication. Updating pdf_state never changes proof_state, lean_state, review states, byline, or external_status. Internal AI-assisted or role-coded review is not public human authorship. An anonymous/unknown byline must not be used to imply authorship is established.

## 7. Inventory invariants

- One and only one record per stable PAP-NNNN; no renumbering or reuse.
- Every current edition path resolves to its exact TeX, PDF and receipt.
- Every prior edition remains present and byte-preserved.
- Every linked problem ID exists in problem_registry/registry.json.
- Every non-empty claim, review, source, formalization receipt and axiom report has an exact supporting file or immutable reference.
- Registry counts are computed from the actual entries array and actual status fields, never copied from historical receipts.
- The README is an index and audit narrative; it does not override the registry.

## 8. Validation

Before a registry change is committed, validate JSON parsing, unique PAP IDs, required fields, all path existence, SHA-256 and Git blob equality, receipt consistency, page counts, and all cross-registry problem links. Preserve the command output, exit code and registry SHA-256 in a new generation-specific audit receipt. Do not overwrite an earlier receipt to make a later registry hash appear historical.
