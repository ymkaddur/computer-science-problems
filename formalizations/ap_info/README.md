# Checked Lean sources for recognition, potentials and information

Pinned environment: Lean 4.33.1 (819816b2e0a3bf405af45ae5c7af2491d8f5bee6) and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. The accompanying lakefile specifies the Mathlib revision. Checks in the original environment used direct lean, existing compiled dependencies, one job, a 2048 MB limit, a million heartbeats and warnings as errors. No claim is made that a fresh Lake build has been tested.

With the matching prebuilt Mathlib/dependency olean paths on LEAN_PATH, prepend the current directory and compile in dependency order, for example on a POSIX shell:

```sh
export LEAN_PATH=".:$LEAN_PATH"
for f in HorizonCore RankCore ObstructionCore GridPotentialCore AdviceCore PackingCore SelectionCore AllLengths DisjointInjective ShiftedAnchors HorizonEndToEnd VariableBlocks InformationRadiusAlgebra AcquisitionCore; do
  lean -j1 -M 2048 -DmaxHeartbeats=1000000 -DwarningAsError=true -o "$f.olean" "$f.lean" || exit 1
done
```

All 14 submitted source files completed their direct checks in the pinned environment. The explicitly audited declarations depend only on standard Lean axioms (propext, Classical.choice, Quot.sound, or subsets thereof).

**Scope:** APPrefixRank.full_horizon_coefficients (HorizonEndToEnd.lean) establishes the explicit-horizon coefficient-independence statement for all progression lengths k >= 3, with arbitrary finite down-sets of valid prefixes and commutative-ring coefficients. Full row rank over fields follows by finite linear algebra. The optimal eventual three-term horizon (4m-6), the near-critical Smith formula, and the general signed edge-cover form are written mathematical proofs, not fully checked Lean theorems. ShiftedAnchors and VariableBlocks check the stated anchor, cover, finite classification and extension ingredients. GridPotentialCore, ObstructionCore, PackingCore, SelectionCore and AdviceCore certify specific lemmas, not all global conclusions. InformationRadiusAlgebra verifies the ordered-field optimality argument under the root and tangent hypotheses; AcquisitionCore verifies transcript sensitivity and minimum-head lemmas. Unsuccessful full matrix-rank and real-log attempts are not included as checked artifacts.

Research drafts remain provisional pending independent review. This contribution includes original mathematical text and source, not third-party source files or datasets; cited works retain their own attribution and terms. No additional repository-wide license is declared by this contribution.
