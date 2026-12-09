# Harmonic-disagreement supplement — separate working proposal

This file is preserved as a separate proposed mechanism and is **not part of the G4-C1 Shannon plug-in theorem**. It uses a different first-bit/harmonic-hazard transition: the first selecting observation also supplies the first child bit, and later accepted bits are governed by a harmonic hazard. The plug-in `ReverseHierarchyEstimator.lean` does not implement this process.

The supplement's proposed resource bounds have state polynomial exponent five and expected-time polynomial exponent two with an additional logarithmic factor in inverse accuracy. It also sketches a signed family of partition-pair functionals. Those family claims require their own family-indexed transducer and independent formal theorem; they are not proved by the single-tree Shannon machine. No G4 Lean implementation or matching build receipt is claimed for this supplement.

The source was copied unchanged from B's integration worktree for preservation. SHA-256 is recorded in the G4-C1 `publication_manifest.json`.