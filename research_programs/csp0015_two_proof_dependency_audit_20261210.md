# CSP-0015 — dependency audit of the two external exact-asymptotic proofs

**Evidence cut:** 10 December 2026 UTC. This note audits proof architecture and transfer conditions. It does not certify either preprint, decide priority, change the canonical card or increment a resolution count.

## 1. Common contract and result

Both primary sources study the same scalar channel

`Y=X+Z`, `Z~N(0,1)`, `|X|<=A`,

and count the positive-mass atoms of the unique exact capacity-achieving input. Both state an all-amplitude asymptotic

`K(A) ~ C A^(4/3)`

with

`C=(3/2)(3/(16 pi^2))^(1/3)=(3/(4 pi))(3 pi/2)^(1/3)`.

The theorem statements therefore match the registered problem. What remains is proof audit, not model reconciliation.

## 2. Fan–Zou–Gao–Wang: transition and quadrature route

The proof has two logically distinct halves.

### 2.1 Support-transition theorem

The contact/KKT function is converted into a zero-counting problem. The paper proves that support changes occur one atom at a time and identifies the two possible central events. A negative-Hessian argument and a kernel interpolation formula control the direction of a crossing. Near a transition, the capacity has a one-sided quadratic branch of the form

`C(A)=C_old(A)+h(A) max(g(A),0)^2`,

which gives the asserted second-derivative jump.

This supplies thresholds `a_n` with the convention

`N(A)=n  iff  a_(n-1)<A<=a_n`.

The high-amplitude counting theorem later uses this staircase to pass between the two parities of the support count and to include threshold amplitudes.

### 2.2 High-amplitude counting law

The proof localizes the contact equations at depth `s=A-x` from an amplitude boundary. It obtains compatible relations among local point density, gap and atom mass. A touching/phase condition at a lower support point, followed by a localized Fourier/contour argument, determines the only admissible derivative of the limiting phase. This yields the positive-side density

`p(d)=c_F d^(1/3)`,

where `d=s/A` and `c_F=(3/(16 pi^2))^(1/3`. Integrating the two symmetric sides gives the global coefficient. The direct asymptotic is first obtained on one parity; the support staircase transfers it to the other parity and to threshold sequences.

### 2.3 Audit gates

The following are the load-bearing checks for an independent review:

1. the variation-diminishing and interpolation steps used to control contact zeros and crossing direction;
2. exclusion of simultaneous or accumulating branches in the global staircase;
3. uniformity of the localization and contour displacement on compact interior depth ranges;
4. the parity-transfer argument, which depends on the full staircase theorem rather than only on a subsequential counting limit;
5. the precise boundary and midpoint exclusions in the local gap and mass statements.

These are review obligations, not identified counterexamples.

## 3. Li: heat-flow and phase-frequency route

Li separates a local theorem on saturated amplitudes from a comparison argument that recovers arbitrary amplitudes.

### 3.1 Saturated amplitudes

Two Gaussian heat evolutions encode the contact function and its phase. Saturation gives the full simple-zero pattern needed to define a local reciprocal-gap frequency

`q_A=2 pi/g`.

Compactness and a nonvanishing theorem permit a holomorphic logarithm. The limiting phase comparison yields the local increment law

`q_A(x_0+q s)^2-q^2 -> -pi s`.

After integration this becomes the cubic profile

`q_A(x)^3=(3 pi/2)(A-|x|)+o(A)`

on interior scales. Consequently

`A^(-1/3) q_A(Au) -> q_*(u)=((3 pi/2)(1-|u|))^(1/3)`.

The exact count-frequency identity

`(n(A)-1)/A^(4/3)=(1/(2 pi)) integral q_tilde_A`

then gives the global constant along saturated amplitudes.

### 3.2 Extension to arbitrary amplitudes

The source uses a local support-transition theorem to show that a limit point approached by amplitudes with one additional atom is saturated. It then constructs lower and upper saturated brackets around an arbitrary amplitude and sandwiches the integer support count. This avoids assuming global monotonicity as an independent premise.

### 3.3 Audit gates

The critical checks are:

1. the exact hypotheses imported from the local transition theorem and their use in producing saturated limits;
2. the equality between the source's saturation condition and the required simple-zero/sign-change count;
3. the compactness, nonvanishing and logarithm-selection steps in the two heat flows;
4. uniform integrability at the origin and near the amplitude endpoints when converting the local cubic law into the count integral;
5. the final saturated-bracket argument for arbitrary amplitudes.

Li's local density, gap and mass profiles retain their saturated-amplitude qualification. The all-amplitude statement is the cardinality asymptotic.

## 4. Exact cross-proof dictionary

The reciprocal-gap frequency is a `2 pi`-normalized counting frequency. Therefore

`q_*(u)/(2 pi)=c_F(1-|u|)^(1/3)`.

For `u>0`, Fan's boundary depth is `d=1-u`, giving

`q_*(u)/(2 pi)=p(d)`.

The same substitution sends Li's gap law to Fan's gap law and Li's atom-mass law to Fan's atom-mass law. This identity is a useful proof-audit checksum: it compares the two analyses before their distinct analytic cores are reviewed.

## 5. Canonical saturated brackets from the staircase

The two papers together give a sharper description of Li's comparison bracket.

Assume the support staircase and Li's statement that a positive point approached from amplitudes carrying one additional atom is saturated. For every sufficiently large `n`, take amplitudes decreasing to the positive Fan threshold `a_n` from above. Their support count is `n+1`, while `N(a_n)=n`; hence `a_n` is saturated in Li's sense.

For every sufficiently large `A` with `N(A)=n`, both consecutive thresholds are positive and satisfy

`N(a_(n-1))+1=n=N(A)=N(a_n)`.

Thus `a_(n-1)` and `a_n` provide canonical saturated lower and upper brackets. The abstract infimum construction in the heat-flow proof can be aligned exactly with the transition sequence in the quadrature proof.

This is a conditional corollary of the two external theorem chains. It does not replace auditing either chain.

## 6. What the bracket does not transfer

The integer sandwich transfers the global support count. It does not by itself transfer individual support locations, gaps or masses from saturated amplitudes to every amplitude. Such a transfer would require an interlacing or quantitative continuity theorem controlling all atoms between consecutive saturated thresholds.

This identifies a genuine successor problem:

> Prove a uniform interlacing/continuity theorem between consecutive support transitions strong enough to extend the saturated local profile to arbitrary amplitudes, including a quantified boundary layer.

A cardinality sandwich alone is a falsifier of any argument that silently promotes the local profile to all amplitudes.

## 7. Priority evidence and limits

Fan–Zou–Gao–Wang v1 was publicly submitted on 5 December 2026. Li v1 was publicly submitted on 7 December 2026. Fan et al. v3, revised 9 December, describes Li's work as concurrent and independent and records agreement of the prefactor and local profiles in the common saturated regime.

This establishes public-document chronology. It does not determine private conception dates, communication history, peer-review priority or correctness.

## 8. Disposition

The exact registered statement is externally claimed resolved twice. The appropriate noncanonical classification remains

`EXTERNAL_RESOLUTION_CLAIMED_BY_TWO_PRIMARY_PREPRINTS_PENDING_PROOF_AUDIT`.

The next review should follow the dependency gates above and use the normalization identity plus the canonical threshold brackets as cross-proof invariants.

## Primary sources

- Luyao Fan, Jiayang Zou, Jiayang Gao and Jia Wang, *Support Transitions and the High-Amplitude Counting Law for the Peak-Constrained Scalar Gaussian Channel*, arXiv:2612.08808v3.
- Longguang Li, *Support Asymptotics of the Capacity-Achieving Input Distribution for the Amplitude-Constrained Gaussian Channel via Heat Flow*, arXiv:2612.10235v1.
- I Made Tristan Hope Firdaus, Luca Barletta and Alex Dytso, *An A^(4/3) Lower Bound on the Support Cardinality of the Amplitude-Constrained AWGN Channel*, arXiv:2612.01667v1.
