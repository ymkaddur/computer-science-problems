# Finite elimination and bounded drift for CSP-0028

**Written proof candidate · BYLINE_PENDING · PDF_PENDING · Partial kernel verification**

The source presents an alternative proof of the original finite-n state lower bound, including its sparse entropy witness, positive-pivot formation of the real packet and one global grounded Poisson solve, and the final finite ordinary-time contradiction. A sharper scalar upper reduction uses an inclusive threshold and requires only additive order. A variance-based schedule for the separately attributed reverse-hierarchical architecture removes exponential concentration, gives an explicit linear state bound for fixed tolerances and proves finite ordinary-time risk via finite harmonic and work potentials. The exact fixed-parameter Theta(n) statement now has both bounds in this source. The price of the simpler variance route is polynomial rather than logarithmic confidence dependence.

The GTH stationary algorithm and stochastic complementation are established prior art; the claimed contribution is the exact composition with the existing CSP-0028 packet and temporal argument. No novel-priority or resolution claim is made.

The upper construction and threshold reduction also give a CSP-0008 corollary: linear state complexity for every fixed positive additive tolerance and fixed error probability strictly between zero and one half. This is a working mathematical proof, not a canonical status update. The finite entropy-grouping transport observation is attributed to the related interpretation of Tabri (2026); it does not imply equality of symbol-conditioned state laws.

The second revision replaces the full occupation chart by a harmonic reader fibre and proves a stronger class-sensitive state bound. The universal one-state improvement was already established in PR #50; the new proof avoids joint discounted limits, with a constructive one-sided pivot when transients are present. A finite even-moment proof restores logarithmic confidence dependence in the upper schedule and a dyadic-coin variant preserves the original state count.

- [Main LaTeX source](main.tex)
- [Complete upper construction](variance_upper.tex)
- [Class-sensitive lower refinement](harmonic_fibre.tex)
- [Finite moment schedule](moment_upper.tex)
- [References](references.bib)
- [Finite drift and threshold Lean candidate](../../formalizations/Scientific/Inference/CSP0028WindowDriftThreshold.lean)
- [Kernel-checked ordered elimination](../../formalizations/Scientific/Inference/CSP0028OrderedElimination.lean)
- [Kernel-checked grounded certificate formation](../../formalizations/Scientific/Inference/CSP0028GroundedPacket.lean)
- [Scoped kernel receipt](../../formalizations/Scientific/Inference/CSP0028OrderedElimination.receipt.json)
- [Earlier harmonic–Poisson repository proof](../../research_programs/constructive_resource_elimination/harmonic_poisson_reader_certificate.md)

Manual exact checks are included in the paper. Lean verified the two listed generic ordered-field modules with no sorryAx; the earlier rational drift candidate and the full entropy and real-model composition are not certified. LaTeX was not built; no new PDF exists. Independent mathematical review, exact real-model kernel linkage, and priority adjudication are pending. Canonical registration is pending the authorized registry maintainer.
