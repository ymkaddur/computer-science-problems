# CSP-0028 finite-tree bridge: formal coverage record

Status: **WRITTEN MATHEMATICS WITH VERIFIED FINITE AUXILIARIES AND FAVORABLE SCOPED INDEPENDENT REVIEW**.

This record accompanies
[`finite_tree_realization_for_csp0028.md`](../../../research_programs/constructive_resource_elimination/finite_tree_realization_for_csp0028.md).
It separates the exact kernel-checked inputs from the newly written
ordered-field and real-matrix argument. The directed tree and real adapter
remain written mathematics. The later rational Poisson/Doeblin interface has
its own exact successful receipt and is described separately below.

The subsequent integrated proof
[`lazy_minorized_csp0028_completion.md`](../../../research_programs/constructive_resource_elimination/lazy_minorized_csp0028_completion.md)
uses lazification and a protected-segment Doeblin minorization to make the
directed cofactor optional for the principal real theorem. It retains this
tree bridge as the finite ordered-field certificate and uses the new
Mathlib-free rational Poisson/Doeblin interface
[`FinitePacketRatPoissonDoeblin.lean`](FinitePacketRatPoissonDoeblin.lean).

The exact finite-tree manuscript at commit
`a148a752c7ba778e2267fa9a57c09544627a647d`, SHA-256
`6c771c9db0f39d36611b0609e25fada43478585e9abf7d04898e1c3ac76ab907`,
received a favorable independent B review within its finite-packet scope:
[`csp0028_g5_finite_tree_bridge_review_b_20261210.md`](../../../peer_review/csp0028_g5_finite_tree_bridge_review_b_20261210.md).
That review does not certify the directed cofactor formally, the entropy and
sparse-fibre layers, the complete theorem, novelty, or priority.

## Exact inherited kernel evidence

The following source, receipt, and log triples were copied from their
preserved verification worktree. The Git blob bytes and the binary log bytes
match the hashes embedded in the receipts. A Windows CRLF checkout initially
changed the working-tree SHA-256 of the four Lean sources without changing
their Git blobs; `.gitattributes` now pins those exact source paths to LF.
Generation-5 blob audit 0001 records both the detected normalization mismatch
and the corrected exact-byte checkout. This was a provenance issue, not a
kernel or mathematical failure.

| Module | Source SHA-256 | Log SHA-256 | Receipt SHA-256 | Checked scope |
|---|---|---|---|---|
| `FinitePacketListSumCore` | `f6aa7770233a4258d2d9971c6391eb589373e5cdeb6f8dd09f2aef85e7605bfb` | `822322edd6572361ade80deccc06a8157c280eb6414579107889381153d87e0d` | `573a4651d7b45cd959a099c5b59a81fbc99c5be99e9233eb5a6eda0ea064691f` | Explicit finite-list distributivity and double-sum interchange. |
| `FinitePacketRatCore` | `562a33cb3e8f61b27b3ea33780005a191e4bacdd65ce943a1e1bd8a249323211` | `d20462608f76f0c50c243325195a58eed7aa69db4bd8d1b41ac60ababb26ef33` | `65788124350c0b093a39c5d03b20f2d838d9ccd621cb70461ed04d61b3bcc90f` | Rational instance of the finite-list sum interface. |
| `FinitePacketRatAbsCore` | `c2cbd9a2881d27d294859f0ab20cc3cda248b752725291981b812e4655ac7590` | `c4d0b72f354614f702932e18f84fc936f65bbdabec54b526b6d0bde04bca0ebd` | `a2ae1b3bd8257e04acf3d55caa094fd9e20923d380b2a2ef4d01c1a48716d5c1` | Rational order, absolute-value, and finite-list bounds. |
| `FinitePacketOccupationRatCore` | `99a2c27cc38eb6012dc328f7ce8c9e510206b846e0be30b46163264ede95d489` | `c413e183d80335ad5911740b09dcd0c1eb369f072729c936ea36a8cd2af7e49c` | `bc860fe0e6bef1876f5d64b5387bf6b95cb24581f9dd023ce40bd5d9110778b7` | Rational subinvariance, positive-path propagation, and positive-leak obstruction. |
| `FinitePacketRatPoissonDoeblin` | `2bb8bd059a2737869b9b92eaee72a02fc92eb32bcb6212db2527b21ac9724e0c` | `54cd6c23761f22a9c62ae9661901643f04220d618ab4d26b5641453bb1b2db3b` (public normalized; raw `698321bd2173d9ea237c8867fe02a6691456555c32188c3755ce7893321353c7`) | `e41ba6d345f5dec7e33a528b87f9e6b38a124ef3b0237f72dc6c7d9c1c188a69` | Exact Poisson pairing, scaled global harmonic boundary, rational stochastic `L¹` nonexpansiveness, zero-mass Doeblin cancellation, and contraction. |

The receipts pin Lean `4.33.1`, Mathlib revision
`0df444a360eaa60ab8c11dca51a86af692955474`, the bounded resource policy,
the checked declarations, and the reported axiom sets. The copied logs are
retained with the branch even though `*.log` is ignored by default.

The already public
[`FiniteReachability.lean`](FiniteReachability.lean) receipt separately covers
the finite support-graph decomposition, simple-path bound, and abstract path
propagation used by the residual theorem.

`FinitePacketRatAbsCore` is retained because it is an exact transitive import
of the checked rational occupation module. It is not a logical dependency of
the new ordered-field existence or uniqueness proof: those steps use positive
parts and one-sided subinvariance instead of vector absolute values. A future
generic implementation can therefore bypass that import.

The new Poisson/Doeblin module was checked against the exact preserved B
dependency oleans rather than rebuilding or rechecking those four sources. Its
six printed declarations have no `sorryAx`; their listed dependencies are
only `propext`, `Classical.choice`, and `Quot.sound`. Three preceding
changed-source elaboration failures and the preceding verified five-declaration
revision are retained in the adjacent attempts record and are not receipts for
the final source.

## New mathematical layer

The new note proves the following statements in writing.

| Statement | Main finite certificate | Local kernel status |
|---|---|---|
| Strictly positive normalized stationary row on a finite irreducible stochastic block | Directed spanning-tree root weights | Not yet formalized locally. |
| Invertibility of `I - Q` for a transient substochastic block | Positive cemetery-root cofactor | Not yet formalized locally. |
| Nonnegative unique occupation solution | Positive-part reduction to the verified subinvariance obstruction | Rational specialization checked; ordered-field theorem written. |
| Quantitative recurrent residual estimate | Time reversal, bounded simple paths, and exact scalar recurrence | Graph core checked; ordered-field scalar composition written. |
| Common real affine packet and `D(P) / H` bound | The preceding finite certificates plus conservation | Written composition, not a checked Lean theorem. |

The directed matrix--tree theorem is used as a classical polynomial identity.
Because its cofactor formula has integer coefficients, the proof applies over
any commutative ring; positivity and normalization are then specialized to a
linearly ordered field. The actual machine theorem is obtained directly by
setting that field to `Real`. No theorem transfers from `Rat` to `Real` by
density or approximation.

## Reduced formal dependency graph

The intended bounded formalization can be split into three narrow modules.

The principal real proof can now be split into two routes.

1. `FinitePacketLazyMinorization`: construct the finite path minorization and
   transient escape bound for the actual symbol-mixture matrices, then use
   real completeness for the stationary, occupation, and Poisson series. The
   exact finite Poisson/Doeblin algebra is already checked rationally.
2. `FinitePacketRealChart`: adapt those rows to the concrete affine feature
   list, sparse fixed-atom fibre, real entropy separation, and temporal reader
   contradiction.

The complementary algebraic route remains:

3. `FiniteDirectedTreeCofactor`: explicit finite directed trees and the
   cofactor identity over a supplied commutative semiring law.
4. `FinitePacketOrderedTree`: positivity of tree weights, cemetery determinant,
   positive-part nonnegativity, and uniqueness over a supplied ordered-field
   law. This layer can reuse the explicit-list sum interface and does not need
   Mathlib matrices, `Finset`, compactness, topology, or an absolute-value
   import.

The lazy route removes the cofactor and rank--nullity layers from the principal
real theorem. The tree route removes the need for real completeness when an
ordered-field certificate is preferred. Together they remove the logical need
for the earlier Mathlib-dependent stationary-kernel candidate, the ordered
absolute-value import probe, and a general Markov-chain limit theorem. They do
not turn the existing import failures into successful checks, and they do not
kernel-certify the complete CSP-0028 lower bound.

## Unchecked obligations retained

The following remain outside the checked scope:

* the directed tree cofactor theorem and its ordered-field implementation;
* the complete real chart adapter and input-law semantics;
* the dimension-controlled sparse endpoint in the exact final composition;
* the real entropy mixture inequality and dyadic strict-gap selection;
* the final theorem joining the lower packet argument to the separately
  attributed upper construction;
* independent review of the complete lower composition and priority
  assessment. The finite-tree packet layer alone has a favorable scoped
  independent review.

Accordingly, the original problem statement and status remain unchanged.
