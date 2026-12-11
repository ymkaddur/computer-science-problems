# Verification scope, 10 December 2026

The original BOS criterion is unchanged. The manuscript is a working mathematical proof, not a fully kernel-certified principal theorem. The C5 finite ordinary-clock source and historical receipts are preserved unchanged.

| Module | SHA-256 | Observed outcome |
|---|---|---|
| FiniteParityFactory.lean | `9e62e4834df9ff88e6c8ed81ad42bdb9d8dbc98e50dd9b92a9d04e5c7d81d7e9` | 0003 exit 0; six axiom reports |
| FiniteMarkedParityBridge.lean | `48a83218ea2ac6e4dc6795d33d2adf3cabe1d0ed06e00b8c8c0310d847a0eac7` | 0003 exit 0; seven axiom reports |
| FiniteDisagreementRace.lean | `32f2511afeac74f49b90a49c67a51401565fea118d40b34d744b703f665891b3` | 0006 exit 0; eight axiom reports |
| RealParityAdapter.lean | `f7a47eb4b4f9f6e9eb4f7051fcdecc7ad31cb8f829a7cad5e66db746ea6ffc9e` | 0004 timeout, child 124; UNVERIFIED |

Lean 4.33.1 (commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6). The successful checks used only the five pinned inherited finite modules and the new finite modules as appropriate. The 21 new named declarations inspected with `#print axioms` have no `sorryAx`; where present, axioms are only `propext`, `Quot.sound`, and `Classical.choice`. The two successful check logs retain the observed source hashes, actual cgroup limits (805306368 bytes memory, zero swap, CPU quota 100000/100000, 32 PIDs), exit status and lease release; they are captured result text, not an independent replication. Prior declarations rechecked in these runs are not counted as new.

## What is proved at the kernel level

- FiniteParityFactory: normalized binary branches and a finite hazard sequence, accepted/ordinary harmonic equations, finite-horizon conservation, unit work under an inverse hit mass, and parity layer allocation. The concrete sequence of rational entropy-series hazards and its analytic bias have not been instantiated.
- FiniteMarkedParityBridge: normalization and nonnegativity of the three marked masses, expectation grouping under explicit factorization premises, actual input-conditioned parity rows and the coded parity machine's cardinality and horizon harmonic equation. A real probability law must still supply the factorization premises via a proved adapter.
- FiniteDisagreementRace: the pair and exit/continue mass normalizations, exact carrier count five, accepted/ordinary harmonic and work laws for normalized weights and explicit inverse conditions. Three of the five carrier slots are active. A scale-specific real instantiation and the compiled parent/scale/register hierarchy are not covered by this check.

## Non-success and pending obligations

The Mathlib-backed real adapter (cached Mathlib pin 0df444a360eaa60ab8c11dca51a86af692955474) reached the import but exceeded the time budget. No inference of acceptance or mathematical failure is made. The runner preserved the lease on initial uncertainty about child-process exit; a later confirmation of an inactive/dead unit, zero main/control PIDs, absent guard and no matching processes allowed release of the owned lease. [Captured timeout and release confirmation](verification_0004.txt).

Earlier attempts 0001, 0002 and 0005 failed during elaboration; their exact logs and superseded source copies remain in the private research record. Corrections concerned Boolean cases, grouped sums, and distributive normalization, not changes to the BOS statement. No prior receipt has been replaced.

Remaining: verified real ordered-weight and inverse adapters; exact parity hazard instantiation; actual marked/compiled disagreement rows; scale selection and full layered register/decoder compilation; real entropy-chain identity and quadrature error; positive rational moment formation; fourth moment, ordinary-time risk and final upper/lower theorem. The manuscript and the stability supplement provide written proofs, not Lean certificates for these outstanding components. No new canonical problem resolution, independent review or priority determination is claimed. PDF_PENDING (no matching permitted PDF build was executed).
