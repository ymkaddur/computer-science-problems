# Chernikov: proper sample compression for VC classes

- **Primary source:** Artem Chernikov, *Proper sample compression schemes for VC classes*, arXiv:2611.40502v2, 30 November / 1 December 2026.
- **Main theorem:** every nonempty binary concept class of VC dimension at most `d` admits a proper labeled compression scheme of total size `2^{O(d)}`.
- **Unit:** total size is retained labeled examples plus the binary logarithm of the side-information alphabet.
- **Properness:** the reconstruction map always returns a member of the original concept class.
- **Proof architecture read:** candidate/test-point availability; an alternative between proper reconstruction and strict VC-dimension descent; at most `d` descent steps; encoded restriction tree; compactness extension from finite to arbitrary domains.
- **Critical comparison:** Cai et al. give a nearly quadratic bound for ordinary compression. Chernikov adds properness at an exponential size. Neither result proves polynomial proper compression or the linear `O(d)` conjecture.
- **CSP-0052 disposition:** strong orthogonal partial result; no canonical status change.
- **Verification boundary:** primary text and proof outline inspected; no independent proof certification or formal replay by F5.
