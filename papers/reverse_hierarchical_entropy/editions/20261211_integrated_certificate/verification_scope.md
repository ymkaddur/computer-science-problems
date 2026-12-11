# Integrated written edition: verification receipt

11 December 2026. Successor to the serial-certificate edition and dyadic register supplement at commit 1a59f8ffc21c98ffeefc223a691351b9a18a1d7d. This is a transcribed summary of observed bounded checks, cross-checked against the preserved source/olean manifests, not a verbatim terminal transcript.

Prior receipts account for 61 named audited C7 declarations: 25 active-certificate, 32 serial-certificate, and four dyadic register declarations. The following three successful checks add eight named declarations, giving 69 in this scoped series. No count is a count of complete problem resolutions.

| Attempt / module | LF source SHA-256 | Olean SHA-256 | Named declarations |
|---|---|---|---:|
| 9103 FiniteFullBlockWord.lean | a28c13634131d105678e373bd4f85a956be13f0daa6704f121c3b62c98ef3a96 | 9c41a0be247b275bddec5258edc96e19ccbaed48dde63d17af3ac60f4bac80e4 | 3 |
| 9111 FiniteSignedBitScores.lean | 972acdac6bec9d7c57511bac09d3c7f1cd284acccb1e653ecc52471a505e6bcb | f43ce7c82e9b78f45db8fb3aa92803744b7a306eddd55412aded77fad5853965 | 4 |
| 9114 FiniteDecoderGap.lean | 4e14b6c1fbdca2dda6758f42b82b3f713c583d9a6566cf600bfa1ba3962d0694 | b1a50e03f26d1a3f746e24233223a515cafaa0954a11a2f75990a14c4fb7ae02 | 1 |

All three used Lean 4.33.1 (819816b2e0a3bf405af45ae5c7af2491d8f5bee6), -j1 -M 768 -DwarningAsError=true, LEAN_NUM_THREADS=1, cgroup memory.max=805306368, memory.swap.max=0, cpu.max=100000/100000, pids.max=32, RuntimeMaxSec=25s with one-second TERM grace. They verified their inherited and preceding artifact manifests, exited 0, and reported release of their own lease after observed exit.

Named axiom reports:
The single trailing blank on line 184 of FiniteFullBlockWord.lean is intentionally preserved: git diff --check identifies it, and changing the accepted LF source bytes solely to normalize whitespace would break the exact source receipt. Staged blob equality was checked for all three Lean sources and main.tex.

- FiniteFullBlockWord.pairPrefix_all, prefix_word_exact, full_word_output: propext, Classical.choice, Quot.sound.
- FiniteSignedBitScores.bit_centered: propext.
- FiniteSignedBitScores.bit_variance: propext, Quot.sound.
- FiniteSignedBitScores.square_ge_gap: no axioms.
- FiniteSignedBitScores.countWeight_mono: propext, Quot.sound.
- FiniteDecoderGap.decoded_gap: propext, Classical.choice, Quot.sound.

No sorryAx in the above successful reports. These results establish the actual unweighted full word's common numerator, exact final quotient and range, generic signed scalar centering and bounded second moment, and the clipped decoder gap. They do not establish the final composed finite-law risk theorem or its concrete Rat/Real instantiation. The new weighted integer-emission parity variant, maximal-moment cap, multilevel decision acquisition, and Ingleton boundary repair are written mathematics only.

Preserved attempts: 9101 and 9102 failed elaboration and were corrected in 9103. 9104–9109 timed out while testing Rat and ordered-algebra score candidates. 9110 failed due to missing direct imports; corrected in 9111. 9112 timed out on the combined finite risk module. 9113 failed a natural-order proof and was corrected in 9114. 9115, 9116 and 9201 timed out on scored-stage composition. These are not credited as successful checks. Exact attempted sources remain in their corresponding researcher-local attempt directories; the current unverified integration candidates are intentionally excluded from the checked publication chain. The last computation reservation was observed released. No identical timeout replay, dependency installation, bulk build, model, or remote computation is credited.

PDF: attempt 9202 on main.tex SHA-256 19ebc96bcd27d354113b25d5b1f2e4e599d5f9581c6fc88c313c3e81a048a486 reached the verified cgroup and returned 65 at the existing-tool preflight. It identified pdflatex, pdfinfo, pdftoppm as absent in the bounded host; no alternate generator from the checked list was reported. Own lease released after observed exit. Windows MiKTeX was located as installed metadata, but executing its native processes would not establish containment by the Linux cgroup/no-swap reservation; no such execution or substitute PDF occurred. PDF_PENDING.

Reproduction: pin this commit's exact LF sources, the inherited sources/artifacts and the earlier active, serial and dyadic receipts. For 9103 use the finite-law and successful perturbation/block/compiler/dyadic artifacts; for 9111 use the narrow finite-law/marked-parity/active-perturbation imports; for 9114 also use the successful 9111 artifact. Check each necessary target individually under the existing bounded reservation and verify the source/artifact manifests. This receipt does not authorize an unrestricted compilation. The principal composed finite-law inequality, Rat signed-operations specialization, Real instance, analytic bias and final quantifier adapter remain to be checked.

D7 review 0004 reconstructs favorable written implications of earlier exact C7 unweighted/parity, fourth-moment and profile material, with a declared shared-contribution conflict. It is not a review of this new weighted theorem, multilevel supplement, Ingleton repair or the current full kernel chain. Independent external review and exhaustive priority assessment remain outstanding. CSP-0008 and CSP-0163 remain open in the canonical registry.
