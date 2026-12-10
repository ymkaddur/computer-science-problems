# Final effective minimum-factor closure for CSP-0019

**Generation-5 A, 10 December 2026.** This note closes the remaining internal
constructive dependencies in the written CSP-0019 proof. It does not reprove
the external finite-chain or dyadic quadratic-lattice theorems. Instead it
shows that every datum consumed by those theorems is formed effectively from
the declared input models, and that their conclusions compose to an explicit
minimum-width factor with a finite verification trace.

This is an author-side mathematical result, not an independent review, a
kernel-verified end-to-end theorem, a priority clearance or a canonical status
decision.

## 1. Exact theorem

Let `R` be a finite commutative unital chain ring with maximal ideal `(pi)`,
length `L`, residue field `k` of size `q=2^f`, and

\[
\operatorname{char}R=2^s,\qquad s\ge2.
\]

For `A=A^T in M_N(R)` put

\[
r(A)=\mu_R(\operatorname{im}A)
\]

and

\[
\nu_R(A)=\min\{m:A=CC^T\text{ for some }C\in R^{N\times m}\},
\]

with infinity if no factor exists and width zero for the zero matrix.

Assume the external results listed in Section 10. Then:

1. `A` is factorable exactly when every diagonal entry belongs to `R^2+2R`.
2. If `A=0`, then `nu_R(A)=0`.
3. If `A!=0` is factorable, then

   \[
   \nu_R(A)\in\{r,r+1,r+2,r+3\}.
   \]

4. For each of those four widths there is a finite, deterministically formed
   predicate `Accepted(A,m)` such that

   \[
   Accepted(A,m)\iff A\text{ has an }m\text{-column Gram factor}.
   \tag{1.1}
   \]

5. The first accepted width is `nu_R(A)`, and the algorithm constructs an
   actual factor of that width.

The abstract theorem covers every ring in the displayed domain. Effectivity
and complexity use either a supplied valid unramified/Eisenstein presentation
or complete operation tables; an existential presentation is not silently
treated as an algorithmic input.

## 2. Every local invariant is formed, not assumed

Fix a valid Eisenstein presentation and the certified finite jet

\[
S_J=\mathcal O/(\varpi^J),\qquad J=3L+2e,
\]

implemented as the Smith cokernel of multiplication by `Y^J` in the finite
free algebra `A_h`.

The multiplication matrices `M_t` give the following exact algorithms.

* `x in pi^t S_J` iff an ambient lift belongs to `im M_t`.
* A promised quotient is an explicit Smith solution of `M_t y=x_tilde`.
* Truncated valuation is the greatest successful `t` in `0,...,J`.
* Unit inversion is residue inversion followed by the finite geometric series.

At `kappa=2e+1`, enumerate all units and quotient them by the decidable relation

\[
u\sim v\iff uv^{-1}\text{ is a square unit modulo }\varpi^\kappa.
\tag{2.1}
\]

Scanning in a declared order and retaining the first representative of each
new equivalence class constructs the unit squareclass list. Add valuation
parity to obtain the complete field squareclass list. This construction
terminates because `S_kappa` is finite and yields at most `2q^kappa` classes.

For every unit representative `u`, enumerate all unit `z` and compute

\[
\max_z v_\varpi(u-z^2).
\tag{2.2}
\]

If the maximum reaches `kappa`, the one-dimensional stability lemma lifts the
congruence to an actual square and the relative defect is infinity. Otherwise
the finite maximum is the exact defect. Thus both positive and negative defect
statements have exhaustive finite certificates.

For every pair of squareclasses choose normalized representatives `a,b` with
valuation zero or one and enumerate triples modulo `pi^(2e+3)` satisfying

\[
z^2-a x^2-b y^2=0
\tag{2.3}
\]

with at least one unit coordinate. Such a triple lifts by strict Hensel: the
derivative in a unit coordinate has valuation at most `e+1`, while the error
valuation is at least `2e+3>2(e+1)`. Conversely an actual nonzero solution can
be scaled to an integral primitive one. Hence the finite search is equivalent
to Hilbert symbol `+1`; exhaustive failure gives `-1`.

Therefore squareclass multiplication, relative defects and Hilbert symbols are
formed from the jet and are not oracles.

## 3. Complete formation of Beli's transcript

For a retained compatible lift, the finite good-BONG construction supplies
norm records

\[
(S_i,c_i),\qquad S_i=v(b_i),\quad c_i=[b_i].
\]

Every record is computed from jet arithmetic: evaluate the norm, calculate
its valuation, divide by the corresponding uniformizer power and reduce its
unit part to the squareclass list.

All source invariants are then formed by the finite formulas. In doubled
notation,

\[
\begin{aligned}
2\beta_i=\min\{&S_{i+1}-S_i+2e,\\
&2(S_{i+1}-S_j)+2d(-c_jc_{j+1}), &&1\le j\le i,\\
&2(S_{j+1}-S_i)+2d(-c_jc_{j+1}), &&i\le j<r\}.
\end{aligned}
\tag{3.1}
\]

Prefix squareclasses are calculated recursively, and

\[
2D(i,j;\epsilon)
=\min\{2d(\epsilon c_1\cdots c_j),2\alpha_i,2\beta_j\}.
\tag{3.2}
\]

For `I_m`, `2alpha_i=2e` at internal indices and infinity is used only for the
absent endpoints. The doubled threshold is

\[
2T_i=\min\{2e-S_i,
-2S_i+2D(i+1,i-1;-1),
-2S_{i-1}-2S_i+2D(i+2,i-2;1)\},
\tag{3.3}
\]

with the final term omitted exactly at Beli's endpoint cases.

### Rational tests are constructive

For source rank `r` and target rank `m`, enumerate every squareclass tuple of
length `m-r<=3`. For each tuple calculate determinant class and Hasse sign from
the Hilbert table. The first tuple whose orthogonal sum with the source has the
invariants of `I_m` is a rational complement witness.

Completeness follows because every nonsingular complement diagonalizes and its
diagonal entries determine one enumerated tuple. Soundness is the standard
local classification of quadratic spaces. The same enumeration, now of length
one, supplies every rational prefix test required by Beli's condition (iii').

Consequently the finite transcript contains every datum needed for conditions
(i), (ii), (iii') and the rational prerequisite. Condition (iv) is impossible
for `I_m`, since its antecedent would force

\[
0>S_{i-1}+2e\ge2e.
\]

Beli's external representation theorem therefore yields

\[
\boxed{\operatorname{passes}(G,m)\iff G\hookrightarrow I_m.}
\tag{3.4}
\]

The external content of (3.4) is precisely Beli's theorem. Formation of every
input appearing in its specialization is internal and finite.

## 4. No hidden accepted-lift assumption in minimality

Let `C_m` be the complete retained compatible-lift list at width `m`. The list
is formed before the representation test; its members are not assumed to be
accepted.

Suppose a finite factor `A=XX^T` of width `m` exists. The proved fixed-width
bridge constructs a compatible integral lift `G`. Traced compression gives an
actual retained `G' in C_m` integrally isometric to `G`. Integral
representability is invariant under integral isometry, so `G'` is represented
by `I_m`. By (3.4), the transcript of `G'` passes. Hence

\[
A\text{ has width }m\Longrightarrow
\exists G'\in C_m:\operatorname{passes}(G',m).
\tag{4.1}
\]

The reverse implication is the integral-lift-to-finite-factor half of the same
bridge. Therefore (1.1) follows without treating retained lifts as preaccepted.

Testing `r,r+1,r+2,r+3` in order returns the first pair `(m,G')` whose formed
transcript passes. If a smaller factor existed, (4.1) would force a smaller
width to pass. Thus the selected width is minimum.

## 5. Decision certificates and constructive witnesses are distinct

An accepted Beli transcript is an exact decision certificate but need not
contain an embedding matrix. The constructor obtains that matrix later:

1. build the explicit residue-orbit list of represented index-`q` extensions;
2. scan it with newly formed Beli transcripts;
3. retain every accepted inclusion;
4. terminate when no represented extension exists;
5. enumerate the bounded primitive terminal pairs `(T,X)`;
6. lift the first accepted pair by transpose-paired Gram correction;
7. construct the bounded residual identity isometry;
8. pull the terminal factor through the stored inclusions and inverse
   congruences.

Every accepted extension lowers determinant valuation by two. Thus saturation
terminates after at most `floor(r(L-1)/2)` steps. The discriminant exponent
bound keeps every inclusion Smith exponent at most the initial `lambda_0`, so
the arithmetic precision does not degrade with the number of rounds.

## 6. Precision remains sufficient after full transcript formation

Transcript formation consumes no precision beyond the already charged local
tables. Its two largest requirements are

\[
\kappa+e=3e+1
\]

for normalized good-BONG squareclasses and

\[
2e+3
\]

for Hilbert symbols. These form the invariant reserve

\[
B=\max\{\kappa+e,2e+3\}.
\]

The Smith recovery reserve and terminal reserve are independent and enter the
same outer maximum. With `lambda_0<=L-1` and `e<L`, the established estimate
remains

\[
J_{req}\le3L+2e-2.
\]

Hence

\[
\boxed{J=3L+2e}
\]

is sufficient for backend formation, good-BONG data, Beli transcripts,
saturation, terminal correction, Smith recovery and final pullback.

## 7. Termination and complexity

Every operation in the supplied-presentation algorithm has an explicit finite
range or decreasing measure:

* polynomial reduction decreases degree;
* Smith formation decreases matrix dimension;
* valuation scans `0,...,J`;
* squareclass, defect and Hilbert tables enumerate finite jets;
* compatible classification processes a finite block sequence with a bounded
  state set;
* the width search has four cases;
* saturation decreases determinant valuation by two;
* terminal enumeration is bounded in dimensions depending only on `q,e`;
* precision corrections strictly increase certified precision.

One Beli transcript uses `O(r^2)` valuation/defect/Hilbert arithmetic plus at
most `|S|^3+r|S|` rational-complement candidates. Since

\[
|S|\le2q^{2e+1},
\]

the total supplied-presentation cost is

\[
g(q,e)\operatorname{poly}(N,L,H,\text{output size}).
\tag{7.1}
\]

For complete operation tables, presentation recovery and full local-table
formation add

\[
O(|R|^{13}\operatorname{poly}(\log|R|)).
\tag{7.2}
\]

These are fixed-parameter bounds in the numerical local parameters `q,e`, not
uniform polynomial bounds in arbitrary binary encodings of those parameters.

## 8. Proof-carrying output

The complete-table constructor can emit:

* the recognized chain-ring data and maximal-ideal chain;
* `F,E`, the multiplication matrices `M_t`, Smith cokernel labels and
  `theta_L` with inverse-coordinate trace;
* squareclass representatives, defect maximizers and primitive positive
  Hilbert witnesses, with exhaustive negative searches;
* Jordan congruence and inverse;
* actual compatible block-choice traces;
* good-BONG norm records;
* every Beli transcript and rational complement witness;
* the selected first width and retained representative;
* saturation inclusion matrices;
* arbitrary-rank Smith certificates;
* terminal residue pair, correction trace and terminal factor; and
* the final factor `C` together with the directly checked equality `A=CC^T`.

The mathematical correctness proof does not equate finite verification with a
local Lean kernel receipt. They are separate evidence layers.

## 9. Formalization boundary after this closure

The newly added static candidates make two previously hidden constructions
explicit:

* `FiniteQuadraticTableBuilder.lean` records the finite squareclass, defect and
  primitive ternary searches over the cokernel jet;
* `ConcreteMinimumWidthSearch.lean` records the factor -> compatible lift ->
  retained accepted-record implication used by minimality.

Together with `JetElementAlgorithms.lean`, `FiniteBeliTranscriptBuilder.lean`
and `BeliWidthSearch.lean`, the formal source no longer treats local tables or
an accepted representative as primitive inputs to the algorithmic theorem.

They remain **uncompiled candidates**. The shared compute lease is held by
another researcher, and no Lean execution is authorized in that state.

The substantive formal obligations still open are:

1. kernel instantiation of the polynomial/Smith cokernel arithmetic;
2. finite Jordan and compatible-lift bridge over that concrete backend;
3. graph-transfer/good-BONG lattice records;
4. the complete orbit-list construction over concrete finite coordinates;
5. concrete arbitrary-rank Smith formation and terminal matrix enumeration;
6. an imported/formalized statement of Beli's classification and
   representation theorems and of the external finite-chain structure/range
   theorems; and
7. one kernel-checked composition theorem.

These are formal-verification obligations. Under the external theorems in the
next section, no additional internal mathematical oracle remains in the
written constructor.

## 10. External results and attribution

The theorem uses, as external prior results:

1. An--Kim--Liu--Luo: the diagonal-square factorability criterion and the
   `r` through `r+3` width bound in even characteristic greater than two.
2. The complete-DVR/Galois--Eisenstein structure theorem for finite commutative
   chain rings.
3. Beli's good-BONG integral classification and his necessary-and-sufficient
   representation theorem over arbitrary dyadic local fields.
4. The standard classification of nonsingular quadratic spaces over local
   fields by dimension, determinant squareclass and Hasse invariant.
5. Witt cancellation and strict Hensel lifting.

None is claimed as new. In particular BONGs and their general formation are
prior work. The programme contribution is the finite-precision, witness-
preserving composition described here and in the preceding manuscripts.
Historical priority of that integrated package remains unsettled pending
independent source review.

## 11. Final maturity statement

At written mathematical level, conditional only on the external theorems in
Section 10, the complete-table and supplied-presentation algorithms now form
all their own finite arithmetic, invariants, decision transcripts and witness
traces, terminate, determine the exact minimum width and construct a factor of
that width.

This does not make CSP-0019 canonically solved, formally verified or externally
reviewed. Those status decisions remain separate, with canonical authority
reserved to B5.
