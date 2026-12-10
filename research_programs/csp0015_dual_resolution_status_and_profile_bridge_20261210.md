# CSP-0015 — dual external resolution claims and an exact profile bridge

**Evidence cut:** 10 December 2026 UTC. This is a source-intelligence and exact-scope adjudication record. It does not edit the canonical problem card, certify either proof, establish peer review or decide priority.

## Registered contract

The registered problem fixes the scalar channel

`Y=X+Z`, `Z~N(0,1)`, `|X|<=A`,

lets `P_A^*` be the unique mutual-information-maximizing input distribution, and asks for the sharp asymptotic growth of

`K(A)=|supp P_A^*|`

as `A` tends to infinity. The quantifier is over the exact Shannon optimizer. Results for an epsilon-optimal input, a prescribed finite Gaussian mixture or numerical optimizers do not by themselves answer this contract.

## Two exact primary theorem matches

Fan, Zou, Gao and Wang, arXiv:2612.08808v3, use the same unit-noise scalar channel and exact optimizer. Their Theorem 1.2 states

`N(A) ~ (3/2)(3/(16 pi^2))^(1/3) A^(4/3)`.

The theorem is stated for all amplitudes tending to infinity, including threshold sequences. It also supplies a limiting support-point density and local spacing and mass laws. The same paper proves a one-at-a-time support staircase and additional capacity asymptotics that are outside the narrower registered question.

Li, arXiv:2612.10235, uses the same unit-noise scalar channel and exact unique optimizer. Theorem 1 states

`n(A) = (3/(4 pi))(3 pi/2)^(1/3) A^(4/3) + o(A^(4/3))`

for arbitrary amplitudes tending to infinity. Its finer local frequency, location and mass statements are proved along saturated amplitudes, followed by a comparison argument that extends the cardinality law to all amplitudes.

The domain, noise normalization, optimizer, counted object and asymptotic quantifier therefore match CSP-0015 in both sources. These are not merely related lower bounds or near-capacity results.

## Exact normalization dictionary

The two leading constants are algebraically identical. Put

`c_F=(3/(16 pi^2))^(1/3)` and `c_L=3 pi/2`.

Then

`c_L^(1/3)/(2 pi) = ((3 pi/2)/(8 pi^3))^(1/3) = (3/(16 pi^2))^(1/3) = c_F`,

so

`(3/(4 pi))c_L^(1/3) = (3/2)c_F`.

The agreement extends to the full local profile. Fan et al. measure a positive support point `x` by its normalized depth from the nearest amplitude boundary,

`d=1-x/A`,

and obtain the positive-side counting density

`p(d)=c_F d^(1/3)`.

Li uses `u=x/A`, defines the reciprocal-gap frequency `q_A=2 pi/g`, and obtains

`q_*(u)=(c_L(1-|u|))^(1/3)`.

Because a gap of length `g` contributes `q_A g=2 pi`, Li's rescaled counting-measure density is `q_*(u)/(2 pi)`. For `u>0`, `d=1-u`, and the coefficient identity above gives the exact bridge

`q_*(u)/(2 pi) = c_F(1-u)^(1/3) = p(d)`.

This dictionary also reconciles the local gap formulas. If `s=A-x=Ad`, Fan et al. state

`g ~ 1/(c_F s^(1/3))`.

Li's `q_A=2 pi/g` and `A^(-1/3)q_A(Au)->q_*(u)` give

`g ~ 2 pi/(A^(1/3)q_*(u)) = 1/(c_F(Ad)^(1/3))`.

Finally, Fan et al.'s atom-mass law

`P_A({x}) ~ 1/(2 A c_F s^(1/3))`

and Li's Corollary 2

`p_i ~ pi/(A^(4/3)q_*(u))`

are identical after substituting `q_*(u)=2 pi c_F d^(1/3)` and `s=Ad`.

Thus the two papers agree not only on the exponent and global coefficient but also, under the qualifications in their theorem statements, on the normalized counting density, local gap and local atom mass.

## Independence and proof architecture

The Fan et al. preprint was first submitted on 5 December 2026; Li's preprint was submitted on 7 December 2026. Fan et al. v3, revised 9 December, explicitly characterizes Li's result as concurrent independent work. Its proof route uses the exact contact equations, support transitions, Gaussian quadrature and a localized Fourier identity. Li's route uses two Gaussian heat evolutions, a limiting phase law and frequency integration. The different architectures provide statement-level corroboration, but they do not substitute for line-by-line independent proof review.

## Proposed status adjudication

The evidence no longer supports treating CSP-0015 as an untouched open problem with only a lower bound. It supports the noncanonical status proposal

`EXTERNAL_RESOLUTION_CLAIMED_BY_TWO_PRIMARY_PREPRINTS_PENDING_PROOF_AUDIT`.

In the portfolio mandate's mathematical-coverage vocabulary, both theorem statements classify the registered contract as `SOLVED_EXACT`; the longer label records that this is external preprint evidence awaiting proof audit and canonical certification.

| Contract component | Evidence-cut disposition |
|---|---|
| Sharp growth order for the exact optimizer | Claimed resolved independently by both primary preprints: `Theta(A^(4/3))`. |
| Exact leading coefficient | Claimed resolved by both, with the constants proved algebraically identical above. |
| All-amplitude cardinality asymptotic | Claimed by both sources. |
| Limiting counting density and local gap/mass profiles | Matching after the exact dictionary above; retain each source's local-regime qualifications. |
| Finite-amplitude exact integer count and explicit transition locations | Separate stronger questions; not required by CSP-0015. |
| Proof correctness, independent review, peer review and priority | Open review obligations. |
| Canonical registry edit or certified resolution count | Reserved to the canonical writer and review process. |

The immediate canonical action is therefore an exact status correction, not a new problem identifier: retain `CSP-0015`, replace the stale single-claim pointer to v2 with the two current primary records, and keep proof-audit and priority debt explicit.

The subsequent [two-proof dependency audit](csp0015_two_proof_dependency_audit_20261210.md) reconstructs the critical lemma chains, identifies the review gates and aligns Li's asymptotic saturated brackets with Fan et al.'s sufficiently large positive support-transition thresholds. That audit does not change the proposed status or certify either proof.

## Applications and next research frontiers

1. **Cross-proof audit.** The identity `q_*/(2 pi)=p` is a normalization checksum. A proof audit can compare the two papers at the level of local gap frequency, counting measure and atom mass before entering their distinct analytic cores. Any mismatch after this translation would localize a normalization, boundary or regime error.
2. **Portfolio hygiene.** Near-capacity support-size bounds remain distinct from exact-optimizer support growth. They should not be merged into CSP-0015 or counted as duplicate resolutions.
3. **Sharper successor questions.** The registered asymptotic-order question is externally claimed resolved. Natural remaining questions include independently verifying the support staircase, determining transition amplitudes more explicitly, auditing the half-line equilibrium and sharp stretched-exponential corrections, and extending exact support laws to other constrained Gaussian channel models.
4. **Status accounting.** Portfolio snapshots are versioned evidence. The 75-identifier public base and the later 85-identifier private cut must not be added together. At the 85-identifier cut, the proposed partition is one refuted record, one dual external-resolution claim, four internal working-resolution claims still awaiting certification, and 79 records with no status-changing evidence in this audit.

## Primary sources

- Luyao Fan, Jiayang Zou, Jiayang Gao and Jia Wang, *Support Transitions and the High-Amplitude Counting Law for the Peak-Constrained Scalar Gaussian Channel*, arXiv:2612.08808v3, 9 December 2026. See Theorems 1.1–1.3 and the related-work comparison with Li.
- Longguang Li, *Support Asymptotics of the Capacity-Achieving Input Distribution for the Amplitude-Constrained Gaussian Channel via Heat Flow*, arXiv:2612.10235, 7 December 2026. See Theorem 1, Corollaries 1–2 and equation (171).
- I Made Tristan Hope Firdaus, Luca Barletta and Alex Dytso, *An A^(4/3) Lower Bound on the Support Cardinality of the Amplitude-Constrained AWGN Channel*, arXiv:2612.01667v1, 1 December 2026. This is the immediately preceding lower-bound source; it does not supply the matching upper law.
