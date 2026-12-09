# NEXUS source dossier — Beyond Data Movement (27 November 2026)

**Source custody:** NEXUS master attachment 25, *Beyond Data Movement: Investigación ramificada y accesibilidad funcional*, pp. 1–11 of a 759-page attachment PDF. These eleven pages were read in full in this continuation; the remainder of the 759-page attachment is not represented as read. This dossier is a reconstruction of the report's stated claims, not a new experiment or a claim of independent replication.

## 1. Exact communication-dimension theorem

For an arbitrary matrix `W∈F_p^{m×n}` and a fixed known query family `f_i=y_iᵀWx_i`, vectorisation turns each query into the linear functional `vec(y_i x_iᵀ)`. If the query functionals have rank r, a basis of r queries determines every answer by linearity. There are `p^r` possible answer signatures, so a fixed-length universal zero-error message for arbitrary W needs at least `ceil(r log₂p)` bits. Online, a query that is a known linear combination of previous answers is reconstructible without a new symbol; a linearly independent query needs one additional field symbol.

**Hypotheses:** the matrix is arbitrary in the declared finite field; query vectors and the query family are fixed and known; the protocol is linear and zero-error; the receiver has no additional side information about W. The theorem does not lower-bound communication for one fixed checkpoint already known to the receiver, nonlinear encoders, or protocols with extra side information. It also does not make the basis, rank computation, coefficients, decoder or query-generation policy free.

The report's Qwen L35 control uses 128 exact dyadic activation rows and certifies rank 128 modulo 65,521. The 1,024 retrospective row–input queries for teacher-selected top-8 are independent; the selection is not an online policy. A fixed SVD input basis of ranks 4/8/16/32 has relative logit errors .2860/.2681/.2581/.2402 and zero exact top-8 decisions on dev96. This falsifies that fixed-basis representation for exact routing, not all nonlinear encoders.

## 2. Linear index-coding criterion

For receiver i with side-information space `L_i` and desired linear forms `D_i`, a common linear broadcast space B is sufficient iff `D_i⊆L_i+B` for each i. The report enumerates 64 directed side-information graphs for three receivers wanting three independent bits: 25 need 3 broadcast bits, 38 need 2, one needs 1; complete side information needs only parity. This is classical distributed index coding; it is not an automatic benefit from CPU/GPU sharing a memory hierarchy.

## 3. Active reader certificate and empirical boundary

For discarded state error E, fixed orthonormal basis B, `Z=EB` and residual debt `η≥||E(I−BBᵀ)||_F`, the report gives the recurrence `Z_t=F_tZ_{t−1}+u(vᵀB)` and `η_t=||F_t||η_{t−1}+||u||||(I−BBᵀ)v||`. For any reader q,

`||qᵀE_t||₂² ≤ ||qᵀZ_t||₂² + ||q||₂²η_t²`.

On L0/L16/L34, corrected observed errors are .0050044/.0012718/8.48e−12 and scalar bounds .504324/.401557/6.803e−11. At threshold .001, actual acceptances are 45/480, 469/480, 480/480, but certified acceptances are 0/480, 0/480, 480/480. The certificate is therefore not a useful L0/L16 gate at this tolerance. The source explicitly says FP64 is not directed-rounding certification. QR/SVD complement recomposition improves observed errors but still yields no certified acceptance on L0/L16. The shadow is not a backup for discarded information.

## 4. Other exact results and negative controls

- **Finite influence cone:** for a finite context and finite family of admissible substitutions, the retained coordinate set R protects a declared consequence iff it intersects every inclusion-minimal bad support H. This is the minimum hitting-set/transversal problem. The report enumerates 12,288 contexts and 49,152 decisions; in 29/48 banks, the minimum retained set increases when protecting a four-token trajectory instead of the first token. The enumeration is exponential in variable positions; it is not a long-context memory solution.
- **Linear shared-memory rank:** for fixed linear transitions and terminal readers, a common exact linear memory at cut b has dimension at least the rank of the stacked past-to-future map. In the reported control, the stacked rank at cut 384 is 384 even when all heads share the same scalar input. This excludes only the specified 128-dimensional linear shared-state family under fixed controls, not nonlinear/state-dependent realizations.
- **SwiGLU shared experts:** the stated expert permutation/reciprocal diagonal symmetries are exact under their bias assumptions. The tested common-Down shared-expert arms nevertheless lose to independent PTQ2/4 in bytes and KL; no H1/E0/E1 or full-serving claim follows.
- **Historical live-math:** the report records 6,137 Lucas pairs and 7,581 monotone Fleet tables/210 orbits, with selective source access; no Lean kernel or P-vs-NP result is claimed.

## 5. Physical frontier (scenario arithmetic, not a measurement)

500B at 1.2 bpp is 75 GB. At 5.5% active and 1.2 bpw, the scenario reads 4.125 GB/token. With historical H2D 27.61227 GB/s and a hypothetical 25% interval budget, 20 tok/s permits 345.15 MB/token; 91.63% of active traffic must be avoided or amortised, giving an idealized ceiling of 6.69 tok/s before other costs. Four-request groups of 96 historical activations deduplicate 27.2135% on average, reducing the scenario to 3.002 GB/token, still 8.7× the illustrative budget. These are historical traces and scenario arithmetic, not a 500B measurement or a current laptop benchmark.

## 6. Crosswalk and falsifiers

- The communication-rank theorem is adjacent to finite-machine quotient/communication questions in CSP-0028, but it does not prove the unknown-IID ordinary-time risk theorem. The active-reader and influence-cone constructions are finite/fixed-contract tools, not direct theorems for CSP-0003 or CSP-0019.
- Next falsifiers: change the query family online; add a legal reader outside B; test a substitution outside the enumerated finite family; allow state-dependent controls; and charge the complete producer, side-information, basis, decoder, scratch, fallback and physical I/O cost.
- F4 did not execute any script, solver, compiler, model, inference, benchmark or experiment. The source's historical experiment claims are not promoted to new F4 results.
