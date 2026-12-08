# Cardinality of the exact capacity-achieving amplitude-constrained Gaussian experiment

Status: explicitly posed external asymptotic gap; provisionally OPEN_SUPPORTED as of 8 December 2026. Independent current-status, proof and duplicate review pending.

Let Y=X+Z with Z independent standard normal, and constrain |X|<=A almost surely. Let P_A^* be the unique mutual-information-maximizing input distribution; its support is finite. Write K(A)=|supp P_A^*|. Determine the sharp growth order of K(A) as A tends to infinity, closing the gap Omega(A^(4/3)) <= K(A) <= O(A^2). This concerns the exact optimum, not the smallest support achieving a specified nonzero capacity tolerance.

Source: I Made Tristan Hope Firdaus, Luca Barletta and Alex Dytso, An A^(4/3) Lower Bound on the Support Cardinality of the Amplitude-Constrained AWGN Channel, arXiv:2612.01667v1 (1 December 2026), https://arxiv.org/abs/2612.01667 . See Section I for earlier bounds and the distinction from approximate capacity, Sections II-V for the weighted flatness, localized Toeplitz and deconvolution arguments, and Section VI for the explicit unresolved gap. The paper's new lower bound is a preprint claim, not independently verified here. Its reported near-capacity support scaling must not be substituted for exact optimal cardinality.

Research route: use KKT equality constraints, spectral counting and localized Gaussian convolution to test whether local lower bounds can be aggregated more efficiently, or whether the exact optimum has a matching construction. Targeted later-source searches found no resolution; no exhaustive priority claim is made.
