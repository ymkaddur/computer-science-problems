# CSP-0019 — Prior-art dossier and exact-scope adjudication

**Cut:** 9 December 2026 UTC. **Private F4 adjudication:** `SOLVED_EXACT` for the mathematical minimum-factor problem over finite *commutative* chain rings at written-proof level, confidence medium. The registry's unqualified wording does not explicitly state commutativity, so the exact full-domain adjudication is `SOLVED_CONDITIONAL` under the commutative convention and `STATUS_UNCERTAIN` if noncommutative chain rings are included. Arbitrary-encoding uniform algorithm remains a separate open strengthening. This is not a canonical registry edit, priority clearance, or formal certification.

## Exact registered problem

For a finite chain ring `R` of characteristic `2^s`, `s≥2`, and a nonempty symmetric matrix `A` whose diagonal entries are squares modulo `2R`, determine the minimum column count `ν(A)` in a factorization `A=CCᵀ`. The current registry text does not explicitly say whether `R` is commutative. If `R` is finite commutative, the known range is `r≤ν(A)≤r+3`, where `r` is the total size of the nonzero unimodular blocks in a congruence canonical form.

## Public prior art

An–Kim–Liu–Luo, arXiv:2612.11326v1, submitted 7 December 2026:

- Lemma 2.4 and Remark 1: every finite chain ring is a quotient of a complete DVR by a power of its uniformizer.
- Proposition 4.4: the diagonal-square condition is necessary and sufficient for existence of a factorization.
- Theorem 4.10: for even characteristic greater than two, the exact range is `r` through `r+3`; it is sharp, and does not determine the exact width for every input.
- Their proof shows the lifting DVR has characteristic zero when `char(R)=2^s>2`.

## Existing internal exact theorem and the scope bridge

E4's `research_programs/symmetric_gram_factorization/complete_minimum_factor_theorem.md` proves a deterministic exact decision-and-constructor theorem for `R=O/(π^L)`, with `O` the integer ring of a finite extension of `Q_2`. It searches `m=r,r+1,r+2,r+3`, uses a complete good-BONG signature and Beli's integral representation theorem, and returns a minimum-width factor. Its complexity is `g(q,e) poly(N,L,H,output)`, fixed-parameter in numerical residue size and ramification, not uniform polynomial in their binary encodings.

The public An–Kim–Liu–Luo Lemma 2.4 applies to every finite commutative chain ring. Their proof of Theorem 4.10 shows that, for characteristic `2^s>2`, the lifting DVR must have characteristic zero. The residue field is finite, so its fraction field is a finite extension of `Q_2`. Therefore every ring in the registered CSP-0019 mathematical domain has an `O/(π^L)` presentation of exactly the form required by E4's theorem. Choosing such a presentation, applying E4's exact theorem and reducing the resulting factor through `O→R` proves the registered mathematical statement for every R.

This resolves a material scope ambiguity: the supplied effective-DVR interface is a restriction on the **algorithmic input contract**, not on the **mathematical domain**. It does not follow that an arbitrary finite-ring encoding can be converted efficiently into the effective presentation.

## Adjudication and residual debt

| Contract | F4 status | Reason |
|---|---|---|
| Exact mathematical minimum `ν(A)` for every finite **commutative** chain ring | `SOLVED_EXACT` (written proof, medium confidence) | Universal DVR quotient lemma + E4's exact minimum-factor theorem + reduction of the factor to R. |
| Exact mathematical minimum for the registry's unqualified phrase “finite chain ring” | `SOLVED_CONDITIONAL` / `STATUS_UNCERTAIN` | The current proof covers the commutative class; the canonical statement must confirm that this is the intended domain. Noncommutative rings are not covered by the cited theorem chain. |
| Deterministic constructor when an effective `O/(π^L)` presentation is supplied | `SOLVED_SPECIAL_CASE` / exact theorem in that model | E4 gives a fixed-parameter bit algorithm and explicit factor. |
| Uniform bit algorithm from an arbitrary encoding of R, including effective presentation recovery | `STATUS_UNCERTAIN` / open strengthening | E4 expressly excludes recovering the effective DVR presentation; no uniform complexity claim in `log q,log e`. |
| Full Lean/kernel verification and independent full proof audit | `OPEN` | Many interfaces are checked, but Beli's theorems, local-field classification, good-BONG formation, Smith formation and terminal searches remain unformalized; the latest composite theorem has not received a fresh full independent review. |
| Literature priority and canonical status | `OPEN` | F4 has not completed exhaustive priority search or authority to update the canonical register. |

The earlier status `OPEN_SUPPORTED` should therefore not be interpreted as evidence that the *mathematical* minimum remains open. Conversely, do not claim that the uniform arbitrary-encoding algorithm or full formal verification is solved.

## Proof obligations for canonical adjudication

1. Confirm the registered class is finite **commutative** chain rings; this is the hypothesis of the universal quotient lemma.
2. Check that `O/(π^L)≅R` preserves the diagonal-square condition and the minimum factor width, and that the final factor reduces through the quotient map.
3. Have E and an independent reviewer audit the latest composite theorem, especially arbitrary ramification, `r=0`, `r=1`, `L=1`, and the Beli endpoint conditions.
4. Keep mathematical proof, effective arbitrary-encoding recovery, Lean verification, and priority as four separate gates.

## Strategic next problem

The next substantive frontier is a uniform algorithm that, given only a finite multiplication-table or other standard encoding of a finite commutative chain ring `R` of characteristic `2^s>2`, constructs an effective mixed-characteristic DVR presentation `O/(π^L)≅R` with explicit bit complexity, or bypasses it by computing the Beli/good-BONG invariants directly from `R`. The falsifier is an encoding family for which every such presentation necessarily has superpolynomial size or requires solving a harder representation problem; absent such a lower bound, a constructive presentation-recovery theorem is the natural target.

## References

- An, Kim, Liu, Luo, *Minimal factorization of symmetric matrices over finite chain rings*, arXiv:2612.11326v1, Lemma 2.4, Remark 1, Proposition 4.4, Theorem 4.10, Example 4.2.
- E4, *Complete minimum-factor theorem for mixed-characteristic finite chain rings*, plus `peer_review/csp0019_complete_minimum_factor.md` and `peer_review/finite_chain_gram_representation_criterion.md`.
- Beli, arXiv:0903.3726v1, Theorem 3.1; arXiv:1905.04552v2, Definition 4, Theorem 2.1 and equivalent condition (iii'), as cited and scoped in E4/B4's review records.
