# D independent review: CSP-0028 G4 stationary-row and finite-packet bridge

**Exact target.** B's G4 workspace `research/b-generation4-closure-20261209`, HEAD `b2ded21d4f02050420a109d958df42022c2d7bd2`, inspected 9 December 2026. Its worktree was dirty: `lakefile.toml` modified; `FinitePacketFormation.lean`, `FinitePacketOccupation.lean`, `StationaryResidual.lean`, `FinitePacketIntegration.lean`, and `g4_finite_packet_bridge_audit.md` untracked. This review is pinned to source hashes below and does not certify later changes.

## Exact G4 sources and status

| Source | SHA-256 | D finding |
|---|---|---|
| `FinitePacketFormation.lean` | `48DB950E926D27799B5A485FD08C6477FF48B337C44F06A83CB53B0EB87296CC` | Candidate rank-nullity interfaces. `fixedVector_ne_zero_of_preserves_total` is the appropriate bridge from a mass-preserving finite-dimensional endomorphism to a nonzero fixed row. Not kernel-checked. |
| `FinitePacketOccupation.lean` | `A137EFEDF554F1A72F6F7482A845B3B5FDD69E751DA8A389C68F653F1B90DEDB` | G3's undeclared `I` is corrected to `T`. `stationaryKernel_nontrivial` still proves only a nonzero invariant row. The G4 proof's constant-one witness is valid because the ambient scalar is an ordered field (hence characteristic zero). Not kernel-checked. |
| `StationaryResidual.lean` | `C07A8E4582FB3EF287E155622FF534D80ED2204053186F9F1EC95154E7BF4519` | Reverse-edge orientation `gamma ≤ W b a` is consistent with original edge `a→b`; local bound is correct under stated nonnegative residual hypotheses. Candidate, not checked. |
| `AffineKernelChart.lean` | `63810ABA6CDE53A862AEBBCDCA63EBD6631AF10A7BB9D306FBADA06C101872D5` | `chart_preserves_packet` is the right algebraic bridge, but assumes a reference stationary row `hm₀`; it does not construct one. `mixed_path_iff` correctly preserves positive-edge support across strictly positive input laws. Candidate, not checked. |
| `OccupationChart.lean` | `4BA713E8F8F5C3036FD28E6B10599D559C36045EEDFE2CB36D1E705AB348ACBB` | Finite balance and omitted-coordinate recovery are useful interfaces. `stationary_chart_complete` assumes row stochasticity and all but one stationary equations; it does not establish positivity or existence. Candidate, not checked. |
| `FinitePacketIntegration.lean` | `F9C6EF2A35D31AC691D4D809CAC9079641546B723F6CE96AB920DA5949CF81B9` | Import/`#print axioms` bundle only. It imports neither `AffineKernelChart` nor a positive stationary-row theorem, and contains no integrated theorem constructing the common packet and applying the reader contradiction. |
| G4 lower manuscript | `6519671C1DFDC4C241A5DF36635CD0CA1FCEDD8ADC479C2AD853BAC60EFB6437` | This is not the G3 reviewed file. It uses the earlier infinite-occupation/Cesàro-subsequence construction in Theorem 3, then the limiting Cesàro-risk contradiction. The separate finite-horizon supplement is not incorporated into Theorem 3. |
| G4 finite-horizon supplement | `7F05B9EF5C5139DD25221DA314A03851BFD9122663ED0A5BD9B17A87357B525A` | Written finite reference packet and explicit common finite-horizon contradiction. It is a separate note, not a theorem imported by `FinitePacketIntegration.lean` or cited as the proof path of Theorem 3. |
| G4 bridge audit | `37C88578571719E58C19930CA7B072EA9C3A9D4059EC89C9E90AC8F4E6FCFB60` | Explicitly acknowledges the missing positive normalized row, chart/packet integration, real instantiation and complete entropy/reader theorem. |

`FiniteReachability.lean` remains the one checked graph dependency from the prior review: SHA-256 `F90C45744D630845764FBFAE2D9ED63FE1287CE903B5D64F275F480BEF939CF5`; its nine reviewed declarations have successful bounded receipts and no `sorryAx`.

## Stationary-row theorem: exact hypotheses and proof

Let `T` be finite and nonempty and `K` a linearly ordered field. Let `M : T → T → K` satisfy `M i j ≥ 0` and `sum_j M i j = 1`. Use the row convention `(zM)_j = sum_i z_i M_ij`. Assume the positive-entry digraph is strongly connected: for every `i,j`, there is a finite path from `i` to `j` whose every edge has strictly positive `M` entry. Assume a nonzero fixed row `zM=z`, supplied by the rank-nullity theorem above.

Set `u_i=|z_i|`. For each destination `j`, the triangle inequality and nonnegativity give

`u_j = |sum_i z_i M_ij| ≤ sum_i |z_i| M_ij = (uM)_j`.

Summing over destinations and commuting finite sums gives

`sum_j (uM)_j = sum_i u_i (sum_j M_ij) = sum_i u_i`.

Thus the nonnegative coordinate gaps `(uM)_j-u_j` have total zero. Each gap is zero, so `uM=u`. Since `z≠0`, at least one `u_i` is positive. If `u_i>0` and `M_ij>0`, then `u_j=(uM)_j≥u_i M_ij>0`. Induction along positive paths proves every coordinate positive. The total `s=sum_i u_i` is strictly positive, and `sigma_i=u_i/s` is strictly positive, normalized, and stationary. No compactness, completeness, Archimedean property, aperiodicity, spectral theorem, or mixing-time hypothesis is used. Uniqueness is not needed to construct the row; B's chart can preserve this particular reference row by its stationary-coordinate equations.

The orientation is essential: row stochasticity sums over the second index, and the incoming terms in coordinate `j` are `M_ij`. The positive-path induction therefore follows original edges `i→j` using `M_ij>0`.

## Concrete class-subtype connection

For each recurrent class subtype `R c`, instantiate the theorem with `T := R c` and

`M₀ i j := sum_a p₀ a * M_a c i j`.

The hypotheses are supplied as follows:

- `hM`: nonnegative conditional transition entries and positive reference weights `p₀ a` imply `M₀ i j≥0`.
- `hrows`: the actual closed-class row-stochastic equation at the reference law.
- `hirr`: the recurrent class is a strongly connected component of the positive support graph of the reference mixture. `AffineKernelChart.mixed_path_iff` transfers the positive-edge path relation between any two strictly positive laws.
- `hexists`: `FinitePacketOccupation.stationaryKernel_nontrivial` together with `FinitePacketFormation.fixedVector_ne_zero_of_preserves_total` supplies a nonzero fixed row. The adapter is pointwise equality `∀j, sum_i z_i M₀ i j=z_j`.

The result supplies the `sigma c` required by `AffineKernelChart.chart_preserves_packet`; that theorem then carries the same row through the chart to every other positive input law. The current G4 chart theorem has precisely this use-site but leaves `sigma` and `hm₀` as inputs. Its abstract `R c` parameters do not themselves assert that each subtype is a terminal strongly connected component, so the actual finite graph partition and subtype path transfer remain explicit caller obligations.

## D reusable Lean contribution and verification boundary

D's current source is `formalizations/resource_elimination_certificates/FinitePacketStationaryPositive.lean`, SHA-256 `C90CCCE49D5305EF988F49C64F5EDE1B9BEA184667C92900DDE81E9892490EB4`. It uses the checked `Scientific.Inference.FiniteReachability.Path` interface, the row convention above, and an interoperability signature `hexists : ∃ z, (∀ j, rowStep M z j = z j) ∧ z ≠ 0`. The source contains the absolute-value fixed-row proof, positive-path propagation, normalization, and dependent family adapters `exists_positive_stationary_rows_for_classes` / `exists_positive_stationary_rows_for_classes_from_kernel`, plus `exists_positive_stationary_rows_for_terminal_classes`, which defines each carrier as the actual communicating-class subtype in the mixed support graph and derives its restricted symbol row sums from full row stochasticity and terminal closure. The latter constructs its nonzero fixed rows internally using `FinitePacketStationaryKernel.stationaryKernel_nontrivial`; that dependency is itself still unverified. It is a candidate only; the final source hash postdates the bounded timeout and has not itself been run.

Four earlier revisions of this source failed before elaboration with Lean's `memory_exception` at the interpreter limit, exit 255, under the exclusive lease (28 seconds, 805306368 bytes, one thread, no swap); every lease was released. A subsequent revision timed out while compiling the Mathlib rank-nullity dependency. The immediately preceding source hash `654A9DD40823EBC2768179F4BB258C6F9CFCBEB14F24601D4D3EA175C7CDF3A3` was attempted with the graph and rank-nullity dependencies. The graph source compiled, but the rank-nullity dependency timed out at 28 seconds before the target source started. The final source hash above postdates that attempt and has not been run. Diagnostic imports of the individual Mathlib finite-sum, field-definition and ordered-absolute-value modules also exceeded the same 768 MiB interpreter budget. No declaration in this source is claimed kernel-verified, and no `#print axioms` output exists for it.

The decisive formal integration remains open: supply a finite enumeration of terminal representatives with the covering/separation certificates `hcover` and `hseparated` for the new terminal-class theorem; pass the resulting rows into the chart; prove the actual finite packet/common `pi`; instantiate the residual constants over `Real`; and compose the entropy-separated affine-fiber pair with the finite-horizon reader contradiction. The G4 manuscript's Theorem 3 currently follows the limiting-Cesàro route; the finite-horizon supplement is a separate written derivation. Neither is an integrated kernel-checked CSP-0028 theorem.
