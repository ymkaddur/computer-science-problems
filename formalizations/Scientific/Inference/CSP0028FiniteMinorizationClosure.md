# CSP-0028 finite minorization and semantics closure: formal coverage record

Status: **NEW FINITE KERNEL INTERFACES; REAL END-TO-END THEOREM REMAINS A WORKING PROOF**.

This record accompanies
[`csp0028_finite_minorization_semantics_closure.md`](../../../research_programs/constructive_resource_elimination/csp0028_finite_minorization_semantics_closure.md)
and the canonical theorem source
[`csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md`](../../../research_programs/constructive_resource_elimination/csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md).

It records exactly which formerly explicit finite premises are now proved by
the Lean kernel, which verified rational modules are reused without
recompilation, and which real, entropy, temporal and upper-construction
interfaces remain outside the checked scope.

## 1. New exact-source checks

All five checks used Lean 4.33.1, one Lean thread, warning-as-error, no swap,
805306368 bytes of cgroup memory, 32 process slots and a 28-second process
limit. Exact previously verified dependency objects were copied into the
private build cache; inherited source files were not recompiled or counted as
new verification.

| Module | Source SHA-256 | Public log SHA-256 | Receipt SHA-256 | Printed declarations |
|---|---|---|---|---:|
| `FinitePacketRatMachineSemantics` | `da94d79efd5a59bd759c5ee998fefeca46f55818b37d70ce5424da9ab95000cd` | `58eef3d6ced2aab6c41bd9d480881c4edd6f824490bd41a79eb317bd5a266cf8` | `09282719dc432099509824bd7ede38a1ee614d2014fb3db1e63804406ca266c0` | 4 |
| `FinitePacketRatPathMinorization` | `76cfe538dff8d862ba88c7e66030b7d35f9bda0e2f3e978b31228ead8be17118` | `2493d72098c9cef2ac7665a6f0a9e5a5252c055f21a497d3af9af779b5af3c8f` | `5bf2f49e589ef4a470dcb2a6357fadbbf87fe55f567fa2e6d96711ac747f6bfe` | 5 |
| `FinitePacketRatDoeblinConstruction` | `1514b507d7cf51873ec1fb555b3d385857fca48c688a0ae110421dc6f19a43cc` | `93e5f7d04b67ff46989e72f198f701d3ae502bc6382073ebbdee5bf313673132` | `5ea27f2878b41c2af2b7366228f4f68224c9e6555e4c771f37b8cead1f5b4265` | 2 |
| `FinitePacketRatFiniteReader` | `2062148c5caece94831a7395db2c9fd9d56b80181501c10bb79aa49472f0d536` | `d441a261e38b538c061653739df63c384c20ae205828c3d90c8f087753cd4d46` | `ea7cae3dcefa6aa09e539041d64842e8d51c07b590f5580e38c7f7d9684f3d2f` | 1 |
| `FinitePacketRatTemporalCutoff` | `096be9a60b14a29282cafffc0bb5d21319c9dac679d2f87f02af3bd3afc75599` | `2f59967135f3c20d97a2c937791a0378753e97c39e816c576a7a6b832b91f66d` | `316bc44e02e800c04fe21a3e36580c5a8dd566e18ca547002aa97cfe0ed31e15` | 2 |

Every printed declaration reports only `propext`, `Classical.choice` and
`Quot.sound`; no `sorryAx` occurs.

The public logs omit private absolute build paths. Byte-exact raw successful
logs are retained in the D5 control root and their SHA-256 values are pinned by
the receipts. The path-minorization receipt cites an exact-source replay that
finished in 14.62 seconds; an earlier success with ambiguous orchestration
timestamps is retained only as diagnostic history.

## 2. What the new modules prove

### `FinitePacketRatMachineSemantics`

* finite iid mixture row stochasticity;
* positive support equivalence under a strictly positive input law;
* entrywise domination from coordinatewise input domination; and
* transfer of positive reference paths to lower-bounded lazy candidate paths.

This closes the finite algebra between the actual symbol-conditioned machine
and the averaged transition kernel.

### `FinitePacketRatPathMinorization`

* padding a finite path to the common `states.length - 1` horizon by supplied
  self-loops;
* a product lower bound for one term in an explicit recursively defined matrix
  power;
* stochastic row sums of all finite powers;
* exact finite exit-plus-survival conservation;
* a uniform lower bound on finite exit probability; and
* the resulting survival boundary.

This closes the path and positive-exit premises previously supplied to the
lazy occupation proof.

### `FinitePacketRatDoeblinConstruction`

* nonnegativity and row stochasticity of the residual kernel
  `(K - alpha 1 nu)/(1-alpha)`;
* the exact Doeblin split;
* construction of a supplied split from an entrywise minorant; and
* composition of the path power minorant with that split.

This discharges the abstract split premise consumed by the earlier verified
Poisson/Doeblin contraction module.

### `FinitePacketRatFiniteReader`

* selection of one integer horizon above the rational packet threshold; and
* composition with the scalar reader contradiction under explicit mean lower
  and upper bounds.

The theorem does not hide the `limsup`-to-cutoff implication or the entropy
construction.

### `FinitePacketRatTemporalCutoff`

* exact decomposition of a finite prefix into an early part and a tail;
* lower averaging from an eventual tail lower bound and nonnegative early
  terms; and
* upper averaging from unit-bounded early terms and an eventual tail upper
  bound.

This verifies the finite-prefix arithmetic after the pointwise `limsup`
premise has supplied one cutoff for each fixed input law. The topological
`limsup` implication itself remains separate.

## 3. Exact chart recheck

The preserved historical
`FinitePacketRatChart.receipt.json` has a malformed `source_sha256` field: it
omits the final hexadecimal digit. The historical file was not edited.

The exact unchanged source was checked once under the original limits:

| Source SHA-256 | Recheck log SHA-256 | Recheck receipt SHA-256 | Declarations |
|---|---|---|---:|
| `a996e16a2937d9506c47afec66c5927f375854738ae99330ece2198c8c967ff6` | `c0e5f2d71c4c4a30ca21883cfc244294330f06efcdc7b600dd8538d6e3152b7e` | `57ad649289444f2d68e4f9e1d0528c266e9e2d0d8c11e68ce8d50650c1040338` | 7 |

The recheck covers the one-class rational common-packet chart, feature
affinity, positive segment and omitted-coordinate recovery. It does not
construct the real multi-class packet or the sparse endpoint.

## 4. Inherited verified rational modules

The following source/receipt/log triples are copied byte-for-byte from the
preserved D4 verification worktree. They were not rerun in this continuation.

| Module | Source SHA-256 | Log SHA-256 | Receipt SHA-256 | Scope |
|---|---|---|---|---|
| `FinitePacketRatStationary` | `f5ea318174cf8eaf8999def19e6a7f004d471a50760f3d83d96d6d82bf1ce086` | `328a7f7253a50ccd2e339b2d67c876bfe2f3cfedd525d3675529cb5daef7e020` | `3ef488e94f4bbfd5c0ce8c9584208263a8794f3a006e713f4aa3a66065cf7d3b` | Positive normalized stationary row from a supplied nonzero fixed row and positive paths. |
| `FinitePacketRatOccupation` | `c0da92d0aa09f8c3c313bfa8fa767de1f705af3972c3750497892c6407368384` | `daf2012e4864d5a6552da24d549b1082d6b17328f197042cd8cddf7986ffd8b4` | `71fb2796c60792c682bb6dfde8e2f958cc11d6c6da42a8b23671acb1d32265e4` | Rational occupation conservation, nonnegativity and uniqueness from positive exit paths. |
| `FinitePacketRatResidual` | `1d0f799389796ad17230bf4d940c208de70612de7a51edcf0bee912e28796988` | `4a217efd117e69cf455622c3ccc08d7fe8af79eb34ae8f6f1b708a349f5c985e` | `be2a83ed405b052f1a14c513aae1945fd5b1cfccd652c99b5366dcaa4bdfeeb1` | Local weighted residual estimate and bounded-path amplification over Rat. |
| `FinitePacketRatHorizon` | `3662a441fec48c3dd7af9146ed0bf3795a19efb5fc67f663071115d3614687c7` | `36fe5833060d51ee3b23d6cd5823963ba81494606b00fc4e9ce97b5051c19d53` | `0d3f7f6c21ebcf7a701beb3dcbeca1c710c12eb7f5f617b9ce6cff96a13e8c53` | Exact rational Archimedean horizon selection. |
| `FinitePacketRatEntropy` | `23c88b4a3a5b2918d3053ef0a523fe373fdc79c034309a661f222b44dae652b4` | `6b971cce056743c52dd14ec8854767d371d268aca34e6d5dd6928da365ca9ba8` | `d62ab9b7e31f090ff803f8f694092ddb511e589ba21223d75897a8858cde1ed8` | Strict scalar entropy gap from supplied mixture and binary-entropy inequalities. |
| `FinitePacketRatReader` | `fd8cad5b1cdb183dbe611891303294df4c362f8cd6a20343ce04db44d5a6c3ac` | `4bc8c11c67015469c9989b660ff4165f95722e2fbbfd09bf5790f841cf27ca21` | `65edce39a2c386c5e92156022734866092a0e58dfd8d79a74429fc342617429f` | Scalar finite-horizon reader contradiction. |

`FinitePacketRatChart` is inherited too, with the separate exact recheck in
Section 3.

The four earlier B rational cores and their receipts remain the transitive
finite-list/order foundation. This continuation does not recount them.

## 5. Relation to the real proof

The new checked statements are over `Rat`; the principal machine allows
arbitrary real transition probabilities. No density argument is used.

The path product, finite-power expansion, row conservation, exit/survival
identity and residual-kernel split are finite polynomial/order identities.
Their written proofs specialize directly to `Real`. The genuinely real step is
then small and explicit:

1. Doeblin contraction makes a finite-dimensional probability sequence
   Cauchy, and completeness constructs the stationary row.
2. Uniform finite escape makes the lazy occupation series absolutely
   convergent.
3. Finite-dimensional real linear dependence constructs the sparse endpoint.
4. Real logarithms and Shannon identities produce the entropy gap.
5. A standard topological `limsup` implication supplies two individual finite
   cutoffs.

The first two steps no longer require a matrix library, real rank--nullity,
Perron--Frobenius or a directed cofactor. The tree/cofactor proof remains a
complementary finite ordered-field certificate.

## 6. Canonical end-to-end and upper sources

At canonical merge commit `ee57d31db2176f1d00edccf394a9e57039d1b3c1`,
the corrected mathematical source is commit
`e5b510b5c81a54a4a7652828d7edc840e6e11c49`, SHA-256
`d19a649f76d643a744fa6ce247a8a052847aa141feb047897e2416c9ceb0fb16`,
and Git blob `73ccffeec8fed738df8ee47a75980062c038e312`.

It composes the packet, effective-rank sparse fibre, real entropy separation,
global harmonic--Poisson identity, pointwise ordinary-time `limsup`
contradiction and the matching upper construction. This record supplies new
kernel evidence for its finite minorization premises; it does not recertify the
whole manuscript.

The corrected source uses the full harmonic gauge: with `c` terminal classes,
Poisson solutions differ by the `c`-dimensional kernel of `I-P`. One
representative coordinate per class selects the displayed certificate, and the
exact boundary identity is invariant under every harmonic addition. The
earlier global-constant simplification is not used by this coverage record.

The C5 upper-port exposition has SHA-256
`ec4a1b66fee3f71c88fd5c2adeb61c61613812faf23316831fadce2916dfdce2`.
Its checked finite trace and literal BOS compiler sources cover state coding,
finite trace laws, path masses, simulation and scaled ordinary-time risk. The
real first-hit law, binomial entropy bias, concentration, schedule
instantiation and real probability connection remain outside that receipt.

## 7. Remaining unchecked interfaces

The following are still written mathematics rather than a local end-to-end
kernel theorem:

* generic ordered-field or `Real` instantiation plus finite-dimensional Cauchy
  limits;
* concrete multiple-class chart assembly from terminal representatives;
* real rank-controlled sparse-fibre formation;
* real Shannon support and mixture inequalities and the reference root;
* real harmonic/Poisson existence with the `c`-dimensional harmonic gauge,
  although the finite boundary identity is checked;
* the topological `limsup`-to-eventual-bound lemma at the exact BOS quantifier
  order; and
* analytic instantiation of the C5 upper compiler.

The status boundary is therefore unchanged: CSP-0028 remains
`OPEN_SUPPORTED`, the complete theorem remains a `WORKING_PROOF`, and only the
exact declarations listed in receipts are represented as kernel verified.
