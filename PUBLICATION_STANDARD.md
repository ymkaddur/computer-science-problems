# Scientific publication standard

Present mathematical titles, abstracts, statements, proofs and author blocks in ordinary academic form. Use an author-neutral header if conventional authorship has not been established. Do not invent a human author, an affiliation, peer review or priority. Keep source citations and substantive mathematical dependencies in the exposition. Contribution roles, AI-assisted provenance, review identity, exact source versions and historical records belong in the centralized [provenance record](PROVENANCE.md) or linked review and verification records.

The canonical entry for a formalized theorem is its Lean declaration and exact statement. Reuse existing definitions and proofs by import, rather than copying declarations into a new module. Group mathematical interfaces by subject and keep imports as narrow as practical. A new manuscript should explain a significant theorem or unresolved proof, and point to its Lean coverage; a second document is unnecessary when an existing proof can be extended.

## Evidence and status

- **Kernel-checked declaration:** exact source revision and theorem, pinned dependencies, actual successful Lean check, and dependency/axiom evidence. A checked component does not certify the full mathematical claim.
- **Working formalization:** a Lean source candidate awaiting a successful check; no verification claim.
- **Working proof:** a complete written argument at its stated scope, with review, priority or formalization obligations still outstanding.
- **Reviewed result:** a review tied to the exact mathematical statement and source revision; the scope of review is explicit.
- **Certified problem resolution:** original published question matched exactly, complete proof and the required novelty, independent review and formal verification evidence. Publication, a theorem variant, or an admission alone never increments this count.

Keep one stable problem identifier per independently significant question. A source, hypothesis, or reader change can invalidate a previously useful proof interface; check the actual transfer conditions. Record discovery, proof, formation, verification, acquisition, output and publication costs separately when making a resource claim.

## Versioning and reproduction

Edit only relevant paths in a scoped commit. Preserve original sources and exact review pins in Git history. When normalizing old text, record the original public revision and preserve scientific credit. Coordinate author-source revisions with their maintainers. Older matched TeX/PDF snapshots remain historical artifacts until a substantive source revision justifies a new matched build; do not silently substitute a mismatched PDF.

The library uses the historical pinned Lean/Mathlib environment. Prefer a single necessary target and existing compiled dependencies; a package configuration, an axiom-print command in source, or a previous check of a different theorem does not establish a successful build. Do not regenerate dependency caches, install toolchains, trigger bulk builds, or count dependency recompilation as new mathematical verification merely to improve apparent coverage. Current local resource and exclusive-computation constraints remain applicable.

Review and provenance records may retain historical role identifiers and attributed source versions. Scientific exposition should not contain operational or conversational metadata. No repository-wide reuse license is inferred from public visibility.
