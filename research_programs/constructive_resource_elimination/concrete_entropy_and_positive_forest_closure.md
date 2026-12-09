# Concrete entropy acquisition, quantitative Cesàro closure, and positive forest normal forms

9 December 2026.

Status: **WORKING_PROOF_AND_INTERFACE_RECONCILIATION**.  This note advances the
published D package at commit `dfb957957a26a2d34e3d23ddb0b9223f7c4d9683`
after reconciling B's later complete written CSP-0028 proof and C's later
isolated reverse-hierarchy interfaces.  It does not change a canonical problem
status and does not transfer B's canonical integration authority.

The new mathematical content is:

1. an explicit end-to-end derivation from first-hit histories to the binomial
   plug-in trial, conditional concentration, the homogeneous finite-state
   inventory, and the ordinary-time BOS contract;
2. finite formation of the transient/recurrent packet, a sharper
   path-certificate stationary-residual theorem, and an explicit finite-horizon
   class-shape bound, removing compactness, inverse, spectral-gap,
   aperiodicity and candidate-input convergence from the lower route; and
3. an unrestricted positive-forest normal form for finite observers, yielding
   a structural `Omega(1/epsilon)` obstruction for CSP-0033 and proving that
   polynomial degree alone cannot yield the stronger serial-class lower bound.

## 1. Exact source reconciliation

The lower proof reviewed here is Section 9 of
`sparse_indistinguishability_and_entropy_thresholds.md` at commit
`a4ad15f78661c62fecb5d63e26e5026d58ab3267`, Git blob
`d0b0f5f78e41ff9e0349952b5cdae96b87d4c3f6`, canonical Git-blob SHA-256
`A6380A0C88A6DAD2DD1BCE12DE8EC1969803455BC518517978BA3B2D30760CB0`.
The corresponding Windows CRLF checkout at the review cut hashed
`6519671C1DFDC4C241A5DF36635CD0CA1FCEDD8ADC479C2AD853BAC60EFB6437`.
That source remains B's canonical written CSP-0028 argument.  The companion
finite graph source is kernel-checked at its recorded scope; the ordered-field
chart remains a source candidate.

C's isolated branch head remains
`b2440dd7f07dfc59755724841416f3a0921d41a3`.  The branch also contains an
active uncommitted source family; the table below freezes the relevant files at
the observed cut through `2026-12-09T17:48:12Z`.  None was copied into this
branch.

| C-owned source | SHA-256 | Observed status |
|---|---|---|
| live `papers/reverse_hierarchical_entropy/main.tex` | `68704D29151D890B2D76B6C339CFA3E773734AE87CDBA3A3E01F0083C1F0D503` | Uncommitted C revision using exact entropy coins and one shared layer register; not covered by the pinned reviews of the earlier manuscript. |
| `StoppedIID.lean` | `C5B86595D318748B1B0975033955AF820AD27FBD7277538C50EA1ED3D86FAF90` | Modified local extraction and marked-kernel interface; current local revision unchecked. |
| `AcceptedBitFreshness.lean` | `5CC289F4C9EEE7C7FEB52087C8F72C246427B68CD27DE7C90D74D29AFA8B7E50` | Modified stopped-bit specialization; current local revision unchecked. |
| `FirstHitProtocol.lean` | `03DAD84A7A21F0862929DA02220D574D69DD407C4577BEEEF912B84A39315BDC` | Current source candidate; earlier bounded receipts concern a different hash and did not reach its declarations. |
| `FirstHitDuration.lean` | `4AA8A98BBC2E96C90E9A197E8A94A8C4447FC8DB580D775CDF5E6A9D2A7FC0DF` | Source candidate for the actual extended duration, its geometric expectation and almost-sure finiteness. |
| `EntropyTrialMachine.lean` | `29F227CBE0A766BD0F5094D65B6107FF40151FD832A23ABF44647319927CE442` | Init-only operational core; `trialTransition_done` and `allocatedStateCount_formula` passed the recorded bounded kernel check with no axioms. |
| `EntropyTrialCardinality.lean` | `D2B679FF4B588FBC88F8408647F5F463985217E962997F74064013F5C3DAE5D6` | Unchecked Mathlib cardinality bridge. |
| `EntropyTrialPMF.lean` | `6830FADD4E20E482514A5192B8536F8E5F12207382690D3E050D7091B71ED6C3` | Unchecked PMF instantiation. |
| `BinaryEntropyPluginBias.lean` | `F827DB352487B279E5DB2707EEBD3D20D617F73F8840EFD8AD9FBADE1D0A447A` | Source candidate proving the endpoint-safe `1/(m log 2)` plug-in bound from the BOS binomial mean/MSE; unchecked locally. |
| `ExactEntropyCoin.lean` | `A39D2E237D35E2BCD43B6165A322D8A7C3AED2043733B0E761A5ECA998206FC5` | Source candidate for exact fixed entropy coins and their `[0,1]` range; unchecked locally. |
| `EntropyTrialMean.lean` | `9CE631BC7098950D7FA1D2099AF8E56273DDCFFCD6DA1A6A5C3D78279528A92A` | Source candidate summing the selected-parent bias without a rare-cell factor and deriving the `m>=4/alpha` schedule. |
| `EntropyLayerConcentration.lean` | `2F54EE671B6037727F236D645E074F6F88A816EE57B2AA83B3DDA4EDEA3FDDD6` | Source candidate wrapping Formal Papers Hoeffding around a biased layer target; unchecked locally. |
| `MarkedRestartWordLaw.lean` | `D912D9D51DD9C74A15450D29C85CDDCEEAABFDEA49214157AED8CCE539D198FF` | Source candidate transporting every finite marked-word law; unchecked locally. |
| `StoppedBernoulliConcentration.lean` | `1DE5E61A23907AD0C66BB43C5131C6044D16449873F61B2C1B876A4D55F8C28B` | Source candidate transporting Hoeffding from the finite Bernoulli product to stopped traces; unchecked locally. |
| `SharedLayerRegister.lean` | `1BA110077F3A7BCEC886CC57B98EDE350CA0009FAED79B6C33BD4B50C3033EF5` | Clean bounded kernel receipt `0016`: `registerAfter_eq` depends on `propext`; `sharedLayerStateCount_formula` is axiom-free. This does not verify its use inside the hierarchy. |
| `CompleteReverseHierarchy.lean` | `3318B334B266F0220E104C9DDB009BB9F2516A7B0DB0C6B086D7F62FD4909C82` | Source candidate for complete binary trees, reverse-layer target vectors and their exact entropy sum. |
| `PaddedEntropyLaw.lean` | `D4E6CB06A2AE77D931A330CF3A79D339BFA87010BADF765F401A6B58C0568A70` | Source candidate identifying the padded target sum with the BOS Shannon functional. |
| `PaddedHierarchyGeometry.lean` | `AAE9FA0D514957FA91DA14AB3C3F40D0F9C181C8AD59C1413CF7E3B1742E5D45` | Complete proof source for the parent-count geometry; bounded run stopped during the Mathlib import. |
| `ReverseLayerBlocks.lean` | `6C7542DB33B89277DB25844FD8D525EA34E47C5ABCB2B90BD3DF2A3128AF0FB4` | Source candidate enumerating the actual reverse-layer blocks and recovering the abstract target vector. |
| `PaddedLayerTrial.lean` | `F7D3FBE35B24CBFAFFDCE182218C4F3B494B005EE3B251A8CBD786EAFBD7C90C` | Source candidate for the actual padded parents, child probabilities, trial spec and first-hit protocol. |
| `BOSMachineCompiler.lean` | `E791CD7B108F9A0FC69D56773D177CC9156466991A8F46048E48F9379B005451` | Source candidate for the upstream Lean 4.36 BOS structures. |
| `BOSOrdinaryTimeBridge.lean` | `B28E39B982EF37099F9EDD006D466915B10E76C5ABA4871AE07F1E1E8F3E4417` | Source candidate for eventual deterministic-time risk to the BOS limsup/minimax contract. |
| `ReverseHierarchyEstimator.lean` | `6C0601F16D99CE92A9D215E1D2A5E7DF6EC79F1A11AD9931FF7AB84F7C8EC4F0` | Source candidate defining the concrete dependent state type, one-symbol transition, clipped decoder and compiled BOS estimator. |
| `ReverseHierarchyStateCount.lean` | `7921171F82F0E45989E48C63D7264FC793FD7DF7882BC91A41B3B8B4AA5F5EB8` | Source candidate proving the exact Fintype cardinality of the concrete estimator. |

These observations are dependency reconciliation, not publication or review of
C's active files, and the table is a cut of the currently relevant interface
family rather than a transfer of C's worktree.  The two clean bounded receipts
cover only the generic one-trial operational declarations and the two
shared-register identities at their exact hashes.  They do not verify the PMF
law, the padded hierarchy, the concrete estimator, its cardinality theorem, or
the BOS compiler.

F's post-cut transfers `F-XFER-0039`, `F-XFER-0040/0041`, and `F-XFER-0046`
confirm the dependency order used here.  For CSP-0008, the first missing
principal theorem is now the concrete transition-to-risk composition, not
stopped freshness, hierarchy geometry, or generic register arithmetic.  For
CSP-0028, the finite packet replaces analytic limit debt.  The unrestricted
positive-forest `Omega(1/epsilon)` obstruction and the stronger serial
`Omega(sqrt(n)/epsilon)` theorem retain distinct hypotheses.

F's carrier transfer also supplies the correct semantic boundary.  A stopped record
may be used as a finite episode state when its next-record law depends only on
that record.  This does not by itself give one-symbol closure.  A one-symbol
BOS machine still requires an explicit transition compiler.  For a recurrent
episode reader, ordinary-time output additionally requires occupation rewards
and duration normalization; the absorbing entropy estimator instead needs a
uniform expected absorption bound and the terminal-event/Markov bridge.  The
constructions below discharge the latter route for the written reverse
hierarchy rather than treating stopped independence as a black-box
state-compression theorem.

## 2. Concrete first-hit sampling

Let one active binary parent be

\[
                         U=U_0\sqcup U_1,
 \qquad a=p(U)>0,\qquad q=\frac{p(U_1)}{p(U)}.          \tag{1}
\]

Expose each ordinary input and all fixed program coins as one iid coordinate.
For `b in {0,1}` and `g>=0`, let `H_{b,g}` be the finite prefix event

\[
 X_1,\ldots,X_g\notin U,\qquad X_{g+1}\in U_b.         \tag{2}
\]

The events are measurable finite cylinders.  Histories with different `g`
are disjoint because the earlier one has already hit `U`; the two output
families are disjoint because `U_0` and `U_1` are disjoint.  Product measure
gives

\[
                         \Pr(H_{b,g})=(1-a)^g p(U_b).   \tag{3}
\]

Consequently

\[
 \sum_{g\ge0}\Pr(H_{1,g})=\frac{p(U_1)}a=q,
 \qquad
 \sum_{g\ge0}\Pr(H_{0,g})=1-q.                       \tag{4}
\]

The two sums add to one, so the first-hit protocol terminates almost surely.
Its duration `D` has tail `Pr(D>g)=(1-a)^g`, and therefore

\[
                              \mathbb E D=\frac1a.      \tag{5}
\]

Repeated application of the stopped-product factorization to the disjoint
history labels gives, for every finite bit word `b_1...b_m`,

\[
 \Pr\{B_1=b_1,\ldots,B_m=b_m\}
   =q^{\#\{j:b_j=1\}}(1-q)^{\#\{j:b_j=0\}}.           \tag{6}
\]

Thus the accepted bits are exactly iid Bernoulli(`q`), not merely identically
distributed or pairwise independent.  If `K=sum_j B_j`, then

\[
                              K\sim\operatorname{Bin}(m,q).           \tag{7}
\]

This is the concrete instance of C's abstract stopped-bit protocol.  The
history label is only the rejection gap `g`; retained parent, trial, accepted,
and child-one counters belong to the surrounding finite transducer and need
not be duplicated in the measurable history index.

### Selection-weighted ordinary duration

At a reverse layer, the allocated parents are pairwise disjoint.  One fresh
selection observation chooses parent `U` with probability `p(U)`.  Conditional
on that choice, collecting `m` accepted observations costs mean `m/p(U)`.
Hence

\[
 \sum_{U:p(U)>0}p(U)\frac m{p(U)}
       =m\,\#\{U:p(U)>0\}
       \le mP_r.                                        \tag{8}
\]

Zero-mass parents are never selected.  Including the selecting observation,
one trial costs at most `1+mP_r` ordinary observations in expectation.  This
calculation uses no independence between duration and terminal output.

## 3. Binary plug-in bias and conditional concentration

Write `h_2` for binary entropy in bits and put `Z=K/m`.  For `0<q<1`, direct
expansion and `E Z=q` give

\[
 (\ln2)\left(h_2(q)-\mathbb E h_2(Z)\right)
  =\mathbb E D(\operatorname{Bern}(Z)\Vert
                    \operatorname{Bern}(q)).            \tag{9}
\]

The elementary inequality `ln x <= x-1` yields

\[
 D(\operatorname{Bern}(z)\Vert\operatorname{Bern}(q))
   \le \frac{(z-q)^2}{q(1-q)}.                          \tag{10}
\]

Since `K` is a sum of `m` independent Bernoulli bits,
`Var(Z)=q(1-q)/m`.  Therefore

\[
 0\le h_2(q)-\mathbb E h_2(K/m)
       \le\frac1{m\ln2}.                               \tag{11}
\]

At `q=0` or `q=1`, `K/m=q` almost surely, so (11) remains true without a
division convention.  This proves the uniform bias bound at the boundary as
well as in the interior.

The BOS machine model permits an arbitrary fixed probability mass function at
each transition.  For fixed `m`, the finitely many values `h_2(k/m)` are
therefore legitimate program constants; concavity and the endpoint values give
`0<=h_2(k/m)<=1`.  Use the exact terminal coin with
success probability `h_2(K/m)`.  If `e_U` is its mean conditional on selecting
parent `U`, then for

\[
                              m\ge4/\alpha                              \tag{12}
\]

equation (11) and `ln 2>1/2` give

\[
                              |e_U-h_2(q_U)|\le\alpha/2.                 \tag{13}
\]

Now restore the full disjoint parent collection.  If the selecting sample lies
outside every active parent, output zero immediately.  Zero-mass parents are
never selected and their entropy contribution is zero.  Put

\[
 z=\sum_{U:p(U)>0} p(U)h_2(q_U),\qquad
 e=\sum_{U:p(U)>0} p(U)e_U.                              \tag{14}
\]

Since the parents are disjoint, `sum_U p(U)<=1`, and hence

\[
                              |e-z|\le\alpha/2.           \tag{15}
\]

For a signed layer, first choose the supplied partition pair with probability
`|c_j|/C` and complement the terminal bit when `c_j<0`, including an immediate
zero produced outside all active parents.  If `e_j` and `E_j` are the trial
mean and binary-entropy target for pair `j`, the resulting mean and target are

\[
 e_r=\frac{\sum_{c_j>0}c_je_j+
                 \sum_{c_j<0}|c_j|(1-e_j)}C,
 \qquad
 z_r=\frac{\sum_{c_j>0}c_jE_j+
                 \sum_{c_j<0}|c_j|(1-E_j)}C.             \tag{16}
\]

The second expression is exactly `(G_r+C_-)/C`.  The mixture weights sum to
one, so `|e_r-z_r|<=alpha/2`.

Each complete trial begins at the same finite selection state after a finite
stopping time.  Equation (6), the fresh selecting sample, and the fresh exact
terminal coin therefore make the complete trial bits iid with common mean
`e_r`, conditional on every completed earlier layer.  Hoeffding gives

\[
 \Pr\left\{\left|\frac1N\sum_{i=1}^N Y_i-e_r\right|>\alpha/2
          \ \middle|\ \text{completed past}\right\}
       \le 2\exp(-N\alpha^2/2).                        \tag{17}
\]

Combining the mixture estimate with (17), the layer target is missed by more
than `alpha` with
the same upper bound.  It is enough to take

\[
                         N\ge2\alpha^{-2}\ln(2/\beta)   \tag{18}
\]

for layer failure at most `beta`.  No independence between different layer
failure events is needed; their conditional bounds are summed by the union
bound.  A finite-bit implementation may replace the exact terminal coin by a
fixed table approximation and restore the earlier `m>=8/alpha` allowance;
that optional implementation is not used in the state-cardinality theorem.

### The concrete trial has exactly the reverse-layer target

Let `R=clog_2 n`, pad the input law by zero to `2^R` leaves, and fix
`r<R`.  For parent index `p<P_r=2^(R-r-1)`, put

\[
 b=p2^{r+1},\qquad
 L_p=\sum_{j<2^r}\widetilde p_{b+j},\qquad
 R_p=\sum_{j<2^r}\widetilde p_{b+2^r+j}.
\]

Euclidean division by the block size shows that the concrete set selected by
`hierarchyParent` is exactly the interval beginning at `b` of length
`2^(r+1)`, and `hierarchyChildOne` selects its upper half.  Consequently

\[
 \operatorname{layerParentMass}(p)=L_p+R_p,
 \qquad
 \operatorname{layerChildOneMass}(p)=R_p.
\]

If the parent mass is positive, its concrete child probability is
`R_p/(L_p+R_p)`.  If it is zero, nonnegativity forces `L_p=R_p=0`; both the
concrete probability and the totalized mass-tree contribution are zero.  In
all cases the selected-parent target is therefore

\[
 (L_p+R_p)h_2\!\left(\frac{R_p}{L_p+R_p}\right)
 =\operatorname{splitContribution}
    (T_{r,b},T_{r,b+2^r}),
\]

where `T_{r,s}` is the complete height-`r` subtree starting at `s`.

Induction on the total height shows that reverse layer `r` of
`reverseLayerBlocks R 0` is precisely the list of the `P_r` consecutive
height-`r+1` blocks with starts `p2^(r+1)`.  Hence

\[
 \sum_{p<P_r}\operatorname{layerParentMass}(p)
       h_2(\operatorname{layerChildProbability}(p))
   =\bigl(\operatorname{reverseLayerTargets}
            (\widetilde p,R,0)\bigr)_r.
\]

This is the missing concrete-to-abstract layer identity.  Summing it over
`r<R` and using the padded chain rule gives the BOS Shannon target.  For a
signed linear combination of partition pairs, the pair-selection and bit
complement in (16) apply the same identity termwise and add the fixed negative
coefficient shift.  The remaining Lean work is the interval/division proof and
the explicit list-index theorem; no further probabilistic or entropy limit is
required.

## 4. Homogeneous one-symbol machine and exact inventory

For one trial inside the full layer, the persistent states are:

1. one selection state;
2. a collection state `(U,v,k)`, where `U` is the retained parent,
   `0<=v<m` is the number accepted so far, and `0<=k<=v` is the child-one
   count.

The selection update consumes one ordinary symbol and stores at most one
parent.  A collection update consumes one ordinary symbol, self-loops outside
the retained parent, and increments `(v,k)` on an accepted symbol.  On the
`m`-th accepted symbol, the same homogeneous update applies the fixed terminal
coin and routes directly to the next trial counter.  The coin branch is not a
persistent layer state.  Thus every transition is a fixed
function of the current allocated state, one fresh input symbol, and fixed
private randomness.  There is no external clock, word buffer, or uncharged
parent register.

C's checked Init-only operational core uses the harmless Cartesian superset

\[
                 1+P_r m(m+1)+2                             \tag{19}
\]

for one standalone trial: its two extra states are the absorbing Boolean
outputs used by that reusable component.  The integrated layer routes those
outputs immediately and need not allocate them for every trial index.  If only
valid counter pairs are allocated, the collection block has the smaller exact
cardinality `P_r m(m+1)/2`; either convention gives the same transition law.
The checked declaration concerns the generic standalone transition and literal
formula, not its PMF or whole-layer law.

The latest observed C-owned refinement does not store the rounded incoming
accumulator and the number of successes as separate coordinates.  During
layer `r`, after `i` completed trials and `s` successes, retain the single
integer

\[
                              A=N_r a_r+s.                \tag{20}
\]

A completed trial increments `A` by its output bit.  On the last trial, round
`A/N_r` to the next accumulator grid and initialize the next layer.  Since
`0<=a_r<=r` and `0<=s<=N_r`, there are at most `(r+1)N_r+1` register values.
The selection states are indexed by `(i,A)` and the collection states by
`(i,A,U,v,k)`.  Hence the literal allocated count is

\[
 S_r\le N_r\bigl((r+1)N_r+1\bigr)
       \left(1+P_r\frac{m_r(m_r+1)}2\right).             \tag{21}
\]

Choose a power-of-two integer base `B=2^b>=1`, set `alpha_0=1/B`, and put
`alpha_r^{-1}=B 2^{floor(r/16)}`.  Thus every tolerance reciprocal and every
grid refinement factor is integral, exactly as in the live C manuscript.  Let
`ell=ceil(log_2(1/delta))`, an integer fixed at formation.  Then the exact
entropy coin permits the integer schedule

\[
 m_r=4/\alpha_r,\qquad
 N_r=2\alpha_r^{-2}(\ell+r+3),                           \tag{22}
\]

equation (21) gives the explicit observed-source bound

\[
 S_r\le88P_r(r+1)\alpha_r^{-6}(\ell+r+3)^2.             \tag{23}
\]

The earlier reviewed construction stored the accumulator and success counter
separately and gave the valid coarser `O(P_r(r+1)alpha_r^{-7}(ell+r+3)^2)`
bound.  The shared-register improvement is not covered by that earlier review
or by the checked one-trial transducer; it is recorded here as a mathematically
verified allocation identity and an unchecked C formal-source interface.  The
layer label is encoded by the disjoint set of its states, so either allocation
is one time-invariant machine.

### Reachability and absence of finite-index wrap

The dependent state type is intentionally a Cartesian allocation, but every
transition must still be shown to remain in the intended, non-wrapping part of
its `Fin` coordinates.  This is elementary once the mathematical invariants
are stated explicitly.

At the start of layer `r`, induction on completed layers gives

\[
                       0\le a_r\le r.
\]

After `i<N_r` completed trials, the number of successes satisfies `s<=i`, so

\[
 A=N_ra_r+s\le rN_r+i<(r+1)N_r+1.
\]

Adding the bit of the current trial still gives `s+bit<=N_r`, and therefore

\[
                       N_ra_r+s+bit<(r+1)N_r+1.
\]

These are exactly `SharedRegisterInvariant.register_lt_bound` and
`register_after_bit_lt_bound`, now kernel-checked over `Nat`.

Put `d_r=alpha_r^{-1}`.  On the last trial the new grid index is

\[
 j_{r+1}=\left\lfloor\frac{d_rA}{N_r}\right\rfloor,
 \qquad 0\le j_{r+1}\le(r+1)d_r.
\]

Because `d_r` and `d_{r+1}` are powers of two with `d_r|d_{r+1}`, the next
trial count

\[
 N_{r+1}=2d_{r+1}^2(\ell+r+4)
\]

is a multiple `d_r q_r`.  Hence the concrete initialization

\[
 \frac{N_{r+1}j_{r+1}}{d_r}=q_rj_{r+1}
\]

is exact, not a truncated division, and is at most `(r+1)N_{r+1}`.  It lies
strictly below the next allocation `(r+2)N_{r+1}+1`; this is the checked
`next_register_eq` and `next_register_lt_bound` interface.  The final output
conversion is identical: `j_R<=Rd_{R-1}` and the fixed base denominator divides
`d_{R-1}`, so the output index is at most `R*base` and cannot wrap its
`R*base+1` allocation.

Thus the `Fin.ofNat` occurrences in the source are harmless on every reachable
state.  Formal integration needs only the induction `a_r<=r`, the power-of-two
divisibility facts for the concrete schedule, and rewriting the transition
expressions to the checked generic lemmas.

For the padded single-alphabet hierarchy of height `R=clog_2 n`, reverse layer
`r<R` has

\[
 P_r2^r=2^{R-1}<n.                                      \tag{24}
\]

More generally `P_r<=F2^{-r}`.  The schedule
`alpha_r=alpha_0 2^{-floor(r/16)}` turns (23) into

\[
 88F\alpha_0^{-6}(\ell+3)^2
   \sum_{r\ge0}(r+1)^3 2^{-r+6\lfloor r/16\rfloor}.     \tag{25}
\]

Writing `r=16k+j`, the series in (25) is below
`2*16^3 sum_{k>=0}2^{-7k}<16384`.  Thus the shared-register source improves
the tolerance exponent while preserving the same linear order in `F`.  The
older reviewed proof-source fold with exponent seven remains a valid coarser
envelope; its local Lean candidate was not kernel-completed.  Equations (8),
(22), and the same parent decay give the
corresponding expected ordinary-time envelope.
The layer sum in (25) excludes the final absorbing decoder grid.  That grid has
exactly `RB+1=R/alpha_0+1` allocated states.  Since `R<=F` and
`alpha_0<=1`, this is `O(F alpha_0^{-1})` and is dominated by the displayed
layer envelope; it is nevertheless part of the literal total machine count.
The rounded scalar is the only persistent summary of completed layers, and
the accumulated estimation and grid error is bounded by the existing scalar
composition theorem.

Let `T` be absorption time and `B` the terminal bad-estimate event.  Every
pre-absorption state uses its fixed placeholder decoder, so at deterministic
time `t`

\[
 \{\text{bad estimate at }t\}\subseteq B\cup\{T>t\}.     \tag{26}
\]

If `Pr(B)<=delta/2` and `E T<=T_*`, Markov's inequality gives

\[
             \Pr\{\text{bad at }t\}\le\delta/2+T_*/t.   \tag{27}
\]

Thus every `t>=2T_*/delta` has risk at most `delta`.  Relabelling the finite
state type by `Fin S` and mapping its fixed decoder into the BOS range changes
neither transition probabilities nor state count.  The eventual deterministic
bound implies the BOS supremum-of-limsups contract.  This completes the
ordinary mathematical concrete-to-abstract chain; replay in the upstream
Lean 4.36 structures remains a formal port.

## 5. Finite packets and a sharper pathwise stationary-residual theorem

The class-shape estimate can be stated without irreducibility as a named
hypothesis, a spectral gap, or compactness.  B's subsequent finite packet
refinement then uses this estimate at one finite averaging horizon, so a
candidate-input limit is no longer needed by the lower proof.

Let `W` be a nonnegative kernel on a finite set, let `d>=0`, and suppose

\[
                   \sum_i W_{ji}d_i\le d_j+\eta          \tag{28}
\]

for every `j`, where `eta>=0`.  Fix a root `z` with `d_z=0`.  Along a path

\[
 i=i_0\longrightarrow i_1\longrightarrow\cdots
      \longrightarrow i_L=z,
 \qquad W_{i_{t+1},i_t}>0,                              \tag{29}
\]

define backwards

\[
 A_L=0,\qquad
 A_t=\frac{A_{t+1}+1}{W_{i_{t+1},i_t}}.                 \tag{30}
\]

**Path residual theorem.** Under (28)--(30),

\[
                              d_i\le A_0\eta.            \tag{31}
\]

Indeed, nonnegativity makes the selected path term no larger than the sum in
(28), so

\[
 W_{i_{t+1},i_t}d_{i_t}\le d_{i_{t+1}}+\eta.
\]

Backward induction proves (31).  If every selected weight is at least
`gamma` with `0<gamma<=1`, then

\[
 A_0\le\sum_{k=1}^{L}\gamma^{-k}\le L\gamma^{-L}.       \tag{32}
\]

The first inequality is the sharp common-`gamma` upper bound, attained when
every selected reverse weight equals `gamma`; the second is the coarser
envelope used in the existing manuscript.  The candidate
`StationaryResidual.deviation_le_of_listedPath` specializes B's checked
`ListedPath.propagate_bound` theorem to the common-`gamma` scalar recurrence in
(32), leaving the sharper variable-weight recurrence (30), the formation of
`W`, and the ordered-field application to the caller.

### Stationary-row specialization

Let `M` be a stochastic kernel with a strictly positive stationary probability
row `sigma`.  For an arbitrary signed row `v`, put

\[
 r=v-vM,\quad f_i=v_i/\sigma_i,\quad A=\max_i f_i,\quad d_i=A-f_i,
\]

and define the reverse kernel

\[
                         W_{ji}=\frac{\sigma_iM_{ij}}{\sigma_j}.       \tag{33}
\]

Stationarity makes every row of `W` sum to one, and direct cancellation gives

\[
                    \sum_iW_{ji}d_i=d_j+\frac{r_j}{\sigma_j}.        \tag{34}
\]

Taking

\[
                         \eta=\max_j\frac{|r_j|}{\sigma_j}
\]

puts (34) in the form (28).  Choose a maximum-ratio root, so `d_z=0`.  It is
enough that every state has a positive `M`-path to that root; full
irreducibility is stronger than needed.  If `kappa_i` is the factor (30) along
one such path and `kappa=max_i kappa_i`, then

\[
                   \|v-(v\mathbf1)\sigma\|_1\le\kappa\eta.          \tag{35}
\]

To see this, `v1=sum_i sigma_i f_i` is a convex combination of the `f_i`.
The range of the ratios is at most `kappa eta`, so every ratio differs from
their `sigma`-mean by at most that amount; multiplying by `sigma_i` and
summing proves (35).

### Quantitative classwise finite-packet bridge

Use the direct-chart notation.  Form by finite linear algebra the unique
nonnegative row `x` satisfying

\[
                              x=\xi_T+xQ.
\]

No infinite series or compactness is used in this formation.  Put `X=x1`, let
`beta_j=xi(C_j)+xR_j1`, and let `sigma_j` be the strictly positive normalized
stationary class rows, likewise formed from the finite class systems.  For

\[
 \bar\mu_H=\frac1H\sum_{t=0}^{H-1}\xi P^t,
 \qquad \mu_H=\xi P^H,
 \qquad v_{j,H}=\bar\mu_H|_{C_j},                        \tag{36}
\]

the finite telescoping identity gives

\[
 v_{j,H}-v_{j,H}M_j
   =\bar\mu_H|_T R_j+\frac{\xi|_{C_j}-\mu_H|_{C_j}}H.    \tag{37}
\]

The exact finite identity

\[
       \sum_{t=0}^{H-1}\xi_TQ^t+xQ^H=x
\]

shows directly that the sum of the first `H` transient masses is at most `X`.
Hence

\[
 \bar\mu_H(T)\le X/H,\qquad
 \max_k|(v_{j,H}-v_{j,H}M_j)_k|\le(X+1)/H.              \tag{38}
\]

Let `sigma_{j,min}=min_k sigma_{j,k}` and let `kappa_j` be any common upper
bound for the path factors (30) inside class `j`.  Equations (35)--(38), the
class-mass deficit, and the transient mass give the explicit bound

\[
 \left\|\bar\mu_H-
      (0,\beta_1\sigma_1,\ldots,\beta_c\sigma_c)\right\|_1
 \le\frac{2X+(X+1)\sum_j\kappa_j/\sigma_{j,\min}}H.      \tag{39}
\]

Every constant is finite for the particular positive candidate.  No uniform
mixing estimate near the boundary is asserted or needed.  Equation (39) is a
finite-horizon packet estimate; over the reals it also implies Cesàro
convergence, but the lower proof does not need to take that limit.  Its selected
path factor is sharper than the previous `L gamma^{-L}` form whenever the
reverse weights are nonuniform.

### Contradiction at one finite horizon

Let `p^0,p^1` be two positive chart points with the same packet
`pi=(0,beta_1 sigma_1,...,beta_c sigma_c)`, and let `A` be a fixed decision
set.  Suppose the ordinary-time limsup errors at the two laws are at most
`delta<1/2`.  Put `zeta=(1-2 delta)/4`.  There are finite times `T_0,T_1` after
which the respective error probabilities are at most `delta+zeta`.  Therefore
their finite averages obey

\[
 \bar\mu_H^0(A)-\bar\mu_H^1(A)
 \ge 1-2\delta-2\zeta-\frac{T_0+T_1}{H}.                \tag{39a}
\]

If the constants in (39) are `D_0,D_1`, the common packet gives

\[
 |\bar\mu_H^0(A)-\bar\mu_H^1(A)|
 \le\frac{D_0+D_1}{H}.                                 \tag{39b}
\]

Choose an integer `H` larger than

\[
 \frac{T_0+T_1+D_0+D_1}{1-2\delta-2\zeta}.
\]

Then (39a) and (39b) contradict each other.  This uses the pointwise limsup
promise only to obtain finite `T_0,T_1`; it invokes no Markov convergence
theorem and no uniform sample bound.

## 6. Support and positive-mixture entropy closure

For a probability row `rho` supported on `m` points, Jensen's inequality for
the logarithm gives

\[
 H(\rho)=\sum_{i:\rho_i>0}\rho_i\log_2(1/\rho_i)
       \le\log_2m.                                      \tag{40}
\]

Equivalently, (40) is nonnegativity of the relative entropy from `rho` to the
uniform law on its support.  Zero coordinates are omitted and introduce no
limit convention.

Let `rho_*` be a sparse tail law on `m` of the `N=n-1` tail symbols and set

\[
 \rho_\lambda=(1-\lambda)\rho_*+\lambda u_N,
 \qquad0<\lambda<1.                                    \tag{41}
\]

Introduce only for the proof a Bernoulli selector `Z`, and sample `Y` from
`rho_*` or `u_N` according to `Z`.  Since conditioning is nonnegative,

\[
 H(\rho_\lambda)=H(Y)\le H(Y,Z)
  =h_2(\lambda)+(1-\lambda)H(\rho_*)+\lambda\log_2N.     \tag{42}
\]

For `lambda=2^{-k}`,

\[
 h_2(\lambda)\le(k+2)2^{-k}.                            \tag{43}
\]

The first entropy term is exactly `k lambda`; the inequality
`-(1-lambda)ln(1-lambda)<=lambda` and `1/ln2<2` bound the second by
`2 lambda`.

At the CSP-0028 null, keep the first mass `1-w` fixed and use tail mass `w`.
If the chart has at most `s-1` features, the feature-count theorem gives
`m<=s<=S`.  Put `D=log_2(N/S)`.  Equations (40)--(43) yield

\[
 H(p^0)-H(p_\lambda)
 \ge w\bigl((1-2^{-k})D-(k+2)2^{-k}\bigr).              \tag{44}
\]

Whenever `D>epsilon/w`, exponential decay permits an integer `k` satisfying

\[
             2^{-k}(D+k+2)<D-\epsilon/w.                \tag{45}
\]

Then `p_lambda` is strictly positive, lies in the same chart, and has entropy
below the alternative threshold.  Thus the lower proof needs neither a state
law at the sparse boundary nor entropy continuity there.  The null and this
alternative have the same finite packet, so (39a)--(39b) contradict
`delta<1/2` at one sufficiently large finite horizon, giving

\[
                         S\ge(n-1)2^{-\epsilon/w}.        \tag{46}
\]

The defining identity
`h_2(w)+w log_2(n-1)=alpha log_2 n` implies `w->alpha`, so (46) is linear at
every fixed parameter triple.  The same chart at the uniform law and (40)
give the CSP-0008 lower bound `S>=n2^{-2epsilon}`.  The upper construction of
Sections 2--4 gives the matching fixed-parameter linear order.

## 7. Positive maximum-forest normal form for CSP-0033

There is a useful unrestricted structural theorem for every finite observer,
not only the serial architecture.

Let a fixed-initial randomized homogeneous observer have `s` reachable states.
For each input symbol `a`, let `P_a` be its stochastic transition matrix and

\[
                              P(p)=\sum_a p_aP_a.         \tag{47}
\]

For strictly positive `p`, the support graph and its number `c` of terminal
classes are fixed.  The normalized maximum-in-forest matrix of `I-P(p)` is the
Cesàro projection.  Every maximum forest has exactly

\[
                              d=s-c\le s-1                \tag{48}
\]

arcs.  Each arc weight is a linear form in `p` with nonnegative coefficients.
After expansion, every forest weight is therefore a homogeneous degree-`d`
polynomial with nonnegative coefficients.

**Positive forest normal form.** For every fixed decision set `A`, its limiting
Cesàro probability from the fixed initial state has the form

\[
                              q_A(p)=\frac{N_A(p)}{D(p)}, \tag{49}
\]

where `N_A` and `D-N_A` are homogeneous degree-`d` polynomials with
nonnegative coefficients, and `D(p)>0` for every strictly positive input.
More explicitly, `D` is the total weight of all maximum in-forests.  With the
predetermined initial state denoted by `i_0`, `N_A` sums exactly those maximum
in-forests for which the tree containing `i_0` is rooted at a state in `A`.
Every maximum forest contributes to exactly one of `N_A` and `D-N_A`, which
proves coefficientwise nonnegativity of the complement rather than only its
pointwise nonnegativity.  This is the row of the normalized
maximum-in-forest matrix selected by `i_0`.  The statement applies equally to
deterministic and randomized symbol-conditioned transitions.

### Architecture-free log-odds obstruction

Let `F` be any nonzero degree-`d` polynomial with nonnegative coefficients.
Along a multiplicative simplex line

\[
 p_i(t)=\frac{1+t h_i}{n},\qquad |h_i|\le1,\quad\sum_i h_i=0,\quad |t|<1,
                                                                  \tag{50}
\]

every monomial logarithmic derivative is bounded by
`d/(1-|t|)`.  The logarithmic derivative of `F` is a convex combination of
the monomial derivatives, hence

\[
                    \left|\frac d{dt}\log F(p(t))\right|
                       \le\frac d{1-|t|}.               \tag{51}
\]

If `q_A` is nonconstant, both polynomials in its odds

\[
                    \frac{q_A(p)}{1-q_A(p)}
                         =\frac{N_A(p)}{D(p)-N_A(p)}      \tag{52}
\]

are nonzero.  Equations (51)--(52) imply

\[
 \left|\frac d{dt}\log\frac{q_A(p(t))}{1-q_A(p(t))}\right|
       \le\frac{2d}{1-|t|}.                             \tag{53}
\]

For even `n` and `0<epsilon<1/2`, choose half the `h_i` equal to `1` and half equal to `-1`.
Then `TV(p(t),u_n)=|t|/2`.  A tester with null rejection probability at most
`delta` and alternative rejection probability at least `1-delta` must change
its log odds by at least `2 log((1-delta)/delta)`.  Integrating (53) and taking
`t` down to `2epsilon` gives

\[
 d\ge
 \frac{\log((1-\delta)/\delta)}{-\log(1-2\epsilon)}
 =\Omega_\delta(1/\epsilon).                            \tag{54}
\]

The odd-`n` version uses one zero coordinate in `h` and changes only the
factor `2epsilon` to `2n epsilon/(n-1)`, in the corresponding small-accuracy
range where this is below one.  Combining (48) and (54) gives an
unrestricted finite-state `Omega_delta(1/epsilon)` obstruction directly from
the positive forest representation.  For fixed `0<delta<1/2`, `n>=2`, and the
applicable small-accuracy regime in which this positive line and the existing
sparse linear lower bound both apply, their maximum is
`Omega_delta(n+1/epsilon)` up to a factor two.  No serial or star normal form is
used for that combined bound.

This route cannot by itself prove the serial-class
`Omega(sqrt(n)/epsilon)` term.  In fact the full positive-polynomial quotient
class already contains an `O_delta(1/epsilon)`-degree separator for the entire
TV alternative.  For an integer `d>=2` and fixed `0<delta<1/2`, put

\[
 F_d(p)=n^{d-1}\sum_{i=1}^n p_i^d,
 \qquad G_d(p)=\left(\sum_{i=1}^n p_i\right)^d,
 \qquad C=\frac{1-\delta}{\delta},                       \tag{55}
\]

and define

\[
                         q_d(p)=\frac{F_d(p)}{F_d(p)+C G_d(p)}.       \tag{56}
\]

Both the numerator and its denominator complement are homogeneous
degree-`d` polynomials with nonnegative coefficients.  At uniformity,
`F_d=G_d=1`, so `q_d=delta`.

For `u_i=np_i`, the identity `n^{-1}sum_i u_i=1` and the elementary inequality

\[
 u^d-1-d(u-1)\ge {d\choose2}(u-1)_+^2                 \tag{57}
\]

give

\[
 F_d(p)\ge1+{d\choose2}\operatorname{TV}(p,u_n)^2.      \tag{58}
\]

Indeed, (57) is convexity on `0<=u<=1` and the binomial expansion on
`u>=1`; averaging cancels the linear term, and Cauchy--Schwarz bounds the
mean squared positive deviation below by the square of its mean, which is the
TV distance.  If

\[
                    1+{d\choose2}\epsilon^2\ge C^2,      \tag{59}
\]

then every `TV(p,u_n)>=epsilon` has `F_d(p)>=C^2`, and hence
`q_d(p)>=1-delta`.  Thus degree `d=O_delta(1/epsilon)` already suffices inside
the abstract positive quotient class, uniformly in `n` and over the full
simplex promise.

No claim is made that (56) has a `d+1`-state realization.  Its role is sharper:
any stronger unrestricted lower bound must use additional maximum-forest
support, locality, or realization constraints, not merely positivity and
polynomial degree.  This is a structural advance for CSP-0033: it supplies the
requested positive-generator normal form and rules out the degree-only route
to the stronger serial obstruction.

## 8. Priority comparison

The exact finite-state entropy model and the previously published
`n(log n)^4` upper and linear lower are those of Berg, Ordentlich, and
Shayevitz.  Constant-word streaming entropy estimators are adjacent but use a
different resource: a memory word can encode a growing counter or index, so a
constant number of words is not a constant finite state set.  Finite-memory
bias estimation treats the Bernoulli primitive, not the full alphabet entropy
hierarchy.  Classical maximum-forest and Markov-chain tree theorems supply
(49), not the reverse-hierarchy estimator or the sparse entropy adversary.

Targeted searches through the exact title, author publication lists,
finite-state entropy terminology, and later streaming entropy work found no
independent theorem matching the linear-state reverse hierarchy or the
intermediate-level `Theta(n)` result in the protected model.  This is a
substantive conflict search, not an exhaustive priority certification.  The
working claims still require external literature review tied to the exact
revision.

Primary and adjacent sources used for this comparison are:

- T. Berg, O. Ordentlich and O. Shayevitz,
  [*Memory Complexity of Estimating Entropy and Mutual Information*](https://arxiv.org/abs/2406.06312),
  IEEE Transactions on Information Theory 71(5), 2025;
- J. Acharya, S. Bhadane, P. Indyk and Z. Sun,
  [*Estimating Entropy of Distributions in Constant Space*](https://proceedings.neurips.cc/paper/2019/hash/8e987cf1b2f1f6ffa6a43066798b4b7f-Abstract.html),
  NeurIPS 2019;
- M. Aliakbarpour et al.,
  [*Estimation of Entropy in Constant Space with Improved Sample Complexity*](https://arxiv.org/abs/2205.09804),
  2022; and
- P. Chebotarev and R. Agaev,
  [*Forest matrices around the Laplacian matrix*](https://arxiv.org/abs/math/0508178),
  whose maximum-forest eigenprojection theorem supplies the classical
  representation used in (49).

## 9. Formal boundary after this extension

Mathematically established in the written package:

- exact first-hit history masses, iid accepted words, binomial counts, and
  expected rejection duration;
- uniform binary plug-in bias and conditional Hoeffding composition;
- a homogeneous one-symbol machine inventory and geometric state/time fold;
- the deterministic-time-to-BOS implication;
- finite packet formation, the pathwise stationary-residual theorem and the
  quantitative finite-horizon class-shape bound;
- zero-safe support and mixture entropy inequalities; and
- the positive maximum-forest normal form and unrestricted log-odds lower
  obstruction.

Kernel-checked locally after the previous package:

- B's finite support-graph declarations and three later bounded-path / abstract
  propagation declarations at their recorded hashes;
- C's exact Init-only one-trial operational declarations and two
  shared-register declarations at their recorded hashes; and
- D's `SharedRegisterInvariant.lean`, SHA-256
  `A06E551634CA005BA4F1147156108AF2D9A6DBC22812ADD34AB450A97A15052A`,
  whose four generic no-wrap and exact denominator-change declarations passed
  the bounded warning-as-error check.  The B/C checks remain attributed to
  their owners, and none of these receipts verifies the whole estimator.

Unchecked local candidates:

- `StationaryResidual.lean`;
- the ordered-field affine chart, finite packet and entropy instantiation;
- C's current modified stopped-IID/accepted-bit sources and its first-hit,
  PMF, exact-coin, bias, marked-word, stopped-concentration, concrete estimator,
  exact cardinality, padded-geometry, and BOS bridges;
- the hierarchy-specific premises needed to apply the checked generic register
  invariant: the accumulator bound, exact schedule factorization and reachable
  no-wrap invariant;
- the actual layer-target identity, whole-layer probability/risk composition
  and principal theorem;
  and
- a formal maximum-forest normal form.

The Init-only execution condition materially improved and was used for the
bounded register check.  The local Mathlib import condition has not improved
since the recorded one-thread, one-GiB diagnostic, so no repeated heavy
invocation is justified.  The next Mathlib/BOS replay should use a compliant
prebuilt stopped-product artifact or the upstream BOS 4.36 environment, then
check the exact committed C source selected by B.
