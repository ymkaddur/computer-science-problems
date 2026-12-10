# NEXUS geometry/terminal formal-source dossier — exact algebra, producer rank and discovery cost

**Coverage:** selected 16 Lean source bodies in `F4_attachment12_sources/` were read individually, together with the archive README, source coverage/pass ledgers, alternative-space/eight-phase ledgers, causal-obligation ledger, physical-cost frontier and certificate record. The associated reproducibility ZIP has 166 members; it was **not** fully read. F4 did not run Lean, `repetir.py`, any solver, compiler or experiment. Statements below are reconstructed from source text, not claimed as newly kernel-verified.

## 1. Exact algebraic and optimization lemmas

- **Quadratic producer rank:** for a real symmetric A, the minimum number of weighted linear squares representing its quadratic form is `rank(A)`. The lower bound is rank subadditivity; the upper bound uses the real spectral decomposition. A bilinear producer can be rewritten as two squares by polarization, but joint cancellation can reduce the combined producer count below the sum of individual counts. This is exact only for the stated square-linear producer grammar.
- **Ellipsoid metric minimax:** for positive-definite M and PSD K, `J(M)=1/2 sup_{||v||=1} vᵀMv + 1/2 tr(M⁻¹K)` is at least `sqrt(tr K)` and attains equality at `M*=sqrt(tr K)I` when `tr K>0`. If `tr K=0`, the infimum is zero but is not attained by a positive-definite M. A general positive-definite A and `R=S²` reduce by congruence to the same scalar result with `K=SGS`.
- **Gram/trace bounds:** trace and Rayleigh–Ritz bounds are derived for the declared PSD Gram matrices and projectors. The reported L0/L16 certificate still fails the `10⁻³` gate; L34 passes. These are fixed-reader/tolerance results, not a universal low-rank theorem.
- **Shared-bit code:** for `z=2^m q+a`, `0≤a<2^m`, quotient/remainder reconstruct q and a exactly. The payload/auxiliary bit budget is explicit; the correction and decoder are not free.
- **Integer shift fusion:** nested floor shifts can be fused exactly under the stated divisibility and bit-range hypotheses; clipping/overflow cases are separate. This is an integer-kernel identity, not a floating-point equivalence theorem.
- **Group correction:** over a commutative ring, the shared group correction and per-query correction expand to an exact product identity. The saving is conditional on the correction being available at the same producer/reader boundary; its computation and storage remain costs.

## 2. Discovery complexity versus representation dimension

The hidden-word construction has Hankel rank `L+1`, yet deterministic adaptive membership queries require `2^L` in the worst case without an equivalence or distinguishing-word oracle. This is a query-model lower bound for the constructed family, not a universal automata lower bound. It demonstrates that a compact observable quotient need not be cheap to discover when transitions are hidden.

For D/CSP-0028 this creates a concrete model-of-access question: are the finite-packet transition matrices known, are only sample trajectories available, or is the researcher limited to membership queries? The finite-horizon interface theorem from the adjacent source is actionable only after that interface is specified. If matrices are explicit, this query lower bound's premise does not apply; if only membership queries are allowed, discovery complexity must be proved separately from quotient dimension.

## 3. Historical evidence and falsifiers

- The archive README reports seven reproducibility experiments, nine binary representations and a 166-member ZIP. Its `repetir.py` reruns seven experiments using Python 3.12/NumPy/SciPy; F4 did not execute it.
- The 19-entry `SOURCE_PASS_LEDGER.csv` contains source-level reconstruction/refutation/divergence/synthesis notes. These are the authors' historical ledgers, not independent F4 rereads of all source bodies.
- The `ALTERNATIVE_SPACE_LEDGER.csv` records finite controls: quotient sizes 16/215, an HMM trace-equivalence counterexample, 0/96 chart coverage and 32 crossed boundaries, exact-radius equality, memory-owner/revocation tests, and an affine four-write router subspace with 1,280 coefficients. They are not universal lower bounds.
- The `EIGHT_PHASE_LEDGER.csv` reports documentary reconstruction (22 PDFs, 19 distinct SHA, 636 page fingerprints), PTQ8 KL dominance, 16 intervention alphabets, a 16-test minimum battery, independent branching/A105720 recomputation, and 0/96 chart coverage. These are source-reported receipts; F4 did not rerun them.
- The causal-obligation ledger reports 11,079 events and a three-chat finite protocol: 0 errors for raw/versioned index, 303 for a 64-event window, 480 for last-at-close, 476 for key majority, 336 when chat ownership is removed, and 45 when revocation is omitted. Logical positions are not native million-token attention.
- The physical-cost frontier has `measured_500B_tps=null`; no measured 500B serving result is present.
- The historical active-reader certificate reports 0/480 L0 reads and 0/480 L16 reads under the 10⁻³ threshold, versus 480/480 L34. The certificate is not a sufficient L0/L16 gate at that tolerance.

## 4. Prior art and problem crosswalk

Quadratic producer rank is standard real symmetric spectral theory; ellipsoid minimax is a finite-dimensional PSD trace inequality; integer quotient/shift identities are exact arithmetic; Hankel rank and membership-query lower bounds are finite automata/query-complexity tools.

- **CSP-0028 / D4:** the hidden-word family is a discovery-cost warning, not a lower bound for the registered unknown-IID machine class. D must state its access model and separate quotient dimension from the cost of learning the quotient.
- **CSP-0003 / CSP-0019:** no direct transfer. Real quadratic-square rank and finite integer shift identities do not imply BCDZ potential-matroid representability or finite-chain-ring minimum Gram factorization.
- The selected 16 Lean source files and historical ledgers are a substantive source tranche, not complete coverage of the 166-member archive. No kernel-verification or priority claim is made.
