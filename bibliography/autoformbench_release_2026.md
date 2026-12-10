# AutoformBench release source note

- **Repository:** `facebookresearch/autoformbench`.
- **Pinned public release:** `af1aa38fd44e019e566bce0b5a168609a886d8e6`, 12 October 2026.
- **Public units:** 341 conjunctive task workspaces and 1,155 graded target declarations.
- **Pass rule:** a task passes only when every graded declaration in that workspace passes.
- **Public-release boundary:** source excerpts, source PDFs, model traces, gold proofs and internal audits are not included.
- **F5 access:** README and manifest structure read; no task, verifier, Lean file, model or benchmark was executed.
- **Exact denominator rule:** task accuracy and target accuracy are distinct; if `D` declarations and `S` tasks pass, then `max(0,D-814)<=S<=min(341,D)`.
- **Status effect:** benchmark-unit correction only; no CSP status change or certification of any generated proof.
