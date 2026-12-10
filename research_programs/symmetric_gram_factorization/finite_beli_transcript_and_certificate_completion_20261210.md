# Finite Beli transcript and proof-carrying completion of CSP-0019

**Generation-5 A, 10 December 2026.** This note closes the remaining
constructive gap in the current CSP-0019 chain. The previous concrete evaluator
accepted the bracketed defects, source invariants and rational prefix tests as
already formed. Here they are constructed explicitly from the good-BONG norm
list and the finite squareclass, defect and Hilbert tables emitted by the
matrix-cokernel DVR backend.

The representation and isometry theorems of Beli remain external results. The
new contribution is an executable transcript builder, including positive and
negative rational-space certificates, all endpoint-safe integral inequalities,
and the exact data passed to the already constructed saturation and terminal
factor algorithms. This is an author-side proof and formalization draft, not an
independent review or a canonical status decision.

## 1. Protected domain and input models

Let `R` be a finite commutative unital chain ring with maximal ideal `(pi)`,
length `L`, residue field `k` of cardinality `q=2^f`, and

\[
\operatorname{char}R=2^s,\qquad s\ge2.
\]

Let `A=A^T` be an `N`-by-`N` matrix over `R`. The abstract theorem concerns
this entire commutative domain. Its effective versions use one of two declared
input models.

1. A supplied unramified/Eisenstein presentation of a dyadic DVR quotient,
   together with `A` in quotient coordinates.
2. Complete operation tables of `R`, from which the coefficient ring,
   Eisenstein relation, matrix-cokernel jet and quotient isomorphism are
   constructed.

An existential DVR presentation is not treated as an effective input. An
unspecified succinct ring encoding carries no uniform complexity claim.

## 2. Concrete jet queries and their certificates

For a required precision `J`, the corrected backend forms

\[
A_h=(\mathbb Z/2^h\mathbb Z)[X,Y]/(F,E),
\qquad h=\lceil J/e\rceil,
\]

and lets `M_t` be multiplication by `Y^t` in the free basis

\[
\{X^iY^j:0\le i<f,\ 0\le j<e\}.
\]

The jet is

\[
S_J=\mathcal O/(\varpi^J)\cong\operatorname{coker}M_J.
\]

Smith reduction of `M_J` gives canonical labels. For each `t<=J`, Smith
reduction of `M_t` gives a complete image-membership and equation-solving
procedure.

### Proposition 2.1 — effective divisibility

For a jet element `x`, choose its canonical ambient lift `x_tilde`. Then

\[
x\in\varpi^t S_J
\quad\Longleftrightarrow\quad
x_tilde\in\operatorname{im}M_t.
\tag{2.1}
\]

This criterion is independent of the ambient lift.

#### Proof

Two lifts differ by an element of `im M_J`. Since

\[
M_J=M_tM_{J-t},
\]

one has `im M_J subset im M_t`. Therefore membership in `im M_t` is unchanged
after replacing a lift. Smith form decides membership coordinatewise. ∎

### Proposition 2.2 — effective promised quotient

If the test (2.1) succeeds, the Smith solver returns `y` with

\[
M_ty=x_tilde.
\]

Projecting `y` gives a certified quotient `x/varpi^t` in the jet. Multiplying
the ambient witness back by `M_t` verifies the result.

If quotient divisibility is initially witnessed only by

\[
x_tilde=M_ty+M_Jz,
\]

replace `y` by `y+M_{J-t}z`. This gives the exact ambient equation. Hence the
constructor does not consume an existential division oracle.

### Proposition 2.3 — truncated valuation

Scanning the finite interval `0,...,J` and retaining the largest successful
image test computes

\[
v_J(x)=\max\{t\le J:x\in\varpi^tS_J\}.
\tag{2.2}
\]

The zero class has value `J`. Every nonzero class receives its exact truncated
valuation. The scan has `J+1` Smith-membership calls and terminates.

Unit inversion remains the explicit finite geometric series. Thus equality,
addition, multiplication, valuation, unit inversion and exact promised division
are algorithms emitted by the presentation, rather than operations assumed by
the main factor constructor.

## 3. Finite squareclass package

Put

\[
\kappa=2e+1.
\]

The local package consists of a finite list `S` of squareclasses and tables for

\[
[a][b],\qquad d([a]),\qquad ([a],[b])_K.
\]

Every nonzero squareclass is represented by valuation parity and a unit class
modulo `varpi^kappa`, so

\[
|S|\le2q^\kappa.
\tag{3.1}
\]

The package stores:

* one representative for every class;
* multiplication and negation tables;
* a square witness for the identity class;
* a maximizing witness for every finite relative defect; and
* a primitive ternary witness for every positive Hilbert symbol.

Negative entries are certified by exhaustive finite enumeration at the proved
precision. The strict Hensel argument makes the finite absence statements exact.

## 4. Good-BONG data as finite records

For one retained compatible lift, the graph-transfer construction returns a
good BONG with norms

\[
b_1,\ldots,b_r.
\]

The transcript does not need full field elements. For each norm it stores

\[
(S_i,c_i),
\qquad
S_i=v(b_i),\quad c_i=[b_i]\in S.
\tag{4.1}
\]

These records are formed effectively:

1. evaluate the norm in the working jet;
2. compute its valuation by Proposition 2.3;
3. divide by the corresponding uniformizer power;
4. reduce the unit part to the squareclass table.

For an improper binary block, the second projected norm has squareclass

\[
[\det B]/[b_1].
\]

The squareclass group has exponent two, so inversion is the same finite class
operation. Every recorded norm therefore comes with a finite arithmetic trace.

## 5. Constructing Beli's source invariants

Let `d_2(c)=2d(c)`, with an exact infinity symbol. For `1<=i<r`, define the
doubled invariant

\[
\begin{aligned}
2\beta_i=\min\{&S_{i+1}-S_i+2e,\\
&2(S_{i+1}-S_j)+d_2(-c_jc_{j+1})
       &&(1\le j\le i),\\
&2(S_{j+1}-S_i)+d_2(-c_jc_{j+1})
       &&(i\le j<r)\}.
\end{aligned}
\tag{5.1}
\]

The minimum contains at most `2r` terms. All terms are table lookups and integer
arithmetic. Hence all source `beta_i` are formed in `O(r^2)` operations.

For the identity target `I_m`, define

\[
2\alpha_i=2e\quad(1\le i<m),
\]

and use infinity at the absent endpoints `i=0,m`. Similarly use infinity for
the absent source endpoints `beta_0,beta_r`.

Compute prefix squareclasses recursively:

\[
p_0=1,
\qquad
p_j=p_{j-1}c_j.
\tag{5.2}
\]

Then the doubled bracketed defect is

\[
2D(i,j;\varepsilon)
=\min\{d_2(\varepsilon p_j),2\alpha_i,2\beta_j\}.
\tag{5.3}
\]

Thus the evaluator's `bracket` function is not input from an oracle. It is a
finite table generated by (5.1)--(5.3).

## 6. Rational embedding with explicit complement witnesses

Let a diagonal rational quadratic space be represented by its list of
squareclasses. Its determinant class is their product and its Hasse sign is

\[
\prod_{a<b}(c_a,c_b)_K,
\tag{6.1}
\]

computed from the Hilbert table.

To decide whether the source of rank `r` embeds rationally in `I_m`, enumerate
all squareclass lists

\[
(d_1,\ldots,d_\delta)\in S^\delta,
\qquad \delta=m-r\le3.
\]

Accept the first list for which the concatenated diagonal form has determinant
class one and Hasse sign `+1`, the invariants of `I_m`.

### Proposition 6.1 — completeness of complement enumeration

The enumeration succeeds if and only if the rational source embeds in `I_m`.

#### Proof

If a tuple succeeds, the concatenated diagonal space and `I_m` have equal
dimension, determinant squareclass and Hasse invariant. Local quadratic-space
classification gives an isometry, hence an embedding.

Conversely, an embedding has a nonsingular orthogonal complement of dimension
`delta`. Every nonsingular quadratic space over the field diagonalizes. Replacing
its diagonal entries by their squareclasses yields one enumerated tuple with the
required total invariants. ∎

The successful tuple is retained as a witness. Failure is a finite exhaustive
certificate. The same procedure decides every prefix test in Beli's condition
(iii'); those complements have dimension one.

## 7. Exact finite transcript for the identity target

For each retained compatible lift and width `m`, the builder emits:

1. the norm records `(S_i,c_i)`;
2. all doubled `beta_i` from (5.1);
3. all prefix classes from (5.2);
4. all bracketed defects from (5.3);
5. a full rational complement witness or an exhaustive failure record;
6. every rational prefix complement requested by condition (iii'); and
7. the integer values compared in conditions (i)--(iii').

The doubled threshold used in condition (ii) is

\[
2T_i=\min\left\{
2e-S_i,
-2S_i+2D(i+1,i-1;-1),
-2S_{i-1}-2S_i+2D(i+2,i-2;1)
\right\},
\tag{7.1}
\]

with the third term omitted for `i=1` or `i=m-1`.

The transcript passes exactly when:

* the full rational complement exists;
* condition (i) holds for every `1<=i<=r`;
* `2D(i,i;1)>=2T_i` for every `1<=i<=min(m-1,r)`; and
* every triggered prefix in the exact range
  \[
  1<i\le\min(m-1,r+1)
  \]
  has its one-dimensional complement witness.

Condition (iv) is absent for the identity target because its antecedent would
force

\[
0>S_{i-1}+2e\ge2e.
\]

The resulting Boolean is exactly the predicate implemented by
`BeliIdentityTargetEvaluator.passes`, but all its fields are now constructed.

### Theorem 7.1 — evaluator correctness

Assume Beli's published representation theorem with its stated good-BONG
hypotheses and endpoint conventions. For a retained compatible lift `G`,

\[
\operatorname{passes}(G,m)=\texttt{true}
\quad\Longleftrightarrow\quad
G\text{ is integrally represented by }I_m.
\tag{7.2}
\]

#### Proof

The full rational Boolean is equivalent to rational embedding by Proposition
6.1. Equations (5.1)--(5.3) are the definitions of Beli's invariants after
doubling finite quantities. Equation (7.1) is the doubled specialization of the
source threshold. The loop ranges are exactly the ranges in conditions (i),
(ii) and the equivalent condition (iii'). The condition-(iv) contradiction is
valid for every identity target. Beli's theorem now gives (7.2). ∎

The external theorem supplies the equivalence in the final sentence; all data
formation and specialization before that invocation are internal and finite.

## 8. Four widths and proof-carrying decisions

For each width

\[
m\in\{r,r+1,r+2,r+3\},
\]

scan the retained compatible lifts in their declared order and run the transcript
builder. A successful width stores:

* the actual compatible block-choice trace;
* the good-BONG norm records;
* the rational complement witnesses;
* all finite inequalities; and
* the accepted transcript.

A failed width stores either:

* exhaustive failure of every rational complement list;
* the first failed condition-(i) or condition-(ii) index; or
* a triggered condition-(iii') prefix with exhaustive failure of its complement
  list,

for every retained lift. Thus the decision is reproducible and does not rely on
an unrecorded Boolean oracle.

The factor/lift equivalence gives

\[
A=CC^T\text{ at width }m
\quad\Longleftrightarrow\quad
\text{some retained transcript at }m\text{ passes}.
\tag{8.1}
\]

The first successful width is the exact minimum. The external `r`-through-`r+3`
theorem is used only to prove that a success exists under the diagonal condition.

## 9. Decision-to-construction composition

An accepted transcript proves existence of an integral embedding but does not
pretend to contain that embedding matrix. The constructor obtains it without
circularity:

1. retain the accepted compatible Gram matrix;
2. enumerate its integral index-`q` orbit representatives;
3. use the transcript builder to decide representation of each extension;
4. accept a represented extension and record its inclusion;
5. repeat until every representation is primitive;
6. enumerate the bounded terminal complement and primitive residue factor;
7. lift the first terminal pair by transpose-paired Gram correction;
8. form the residual identity isometry by finite search and correction;
9. pull the terminal factor through every inclusion;
10. restore the zero block, undo Jordan congruence and apply the quotient
    isomorphism.

At every stage the final matrix equation is checked by multiplication in the
cokernel jet or in `R`. The transcript is therefore a decision certificate,
while the terminal/pullback trace is the constructive witness.

## 10. Precision ledger

No new precision is consumed by transcript formation. Its largest local queries
are:

\[
\kappa+e=3e+1
\]

for normalized good-BONG squareclasses and

\[
2e+3
\]

for Hilbert symbols. These are precisely the previously charged invariant
reserve

\[
B=\max\{\kappa+e,2e+3\}.
\]

All later transcript operations are exact operations on finite class and integer
tables. Consequently the global bound remains

\[
J_{\rm req}\le3L+2e-2,
\]

and the jet

\[
J=3L+2e
\]

suffices without an additional loss.

## 11. Termination and complexity

For one good-BONG of rank `r`:

* prefix products use `O(r)` class multiplications;
* all `beta_i` use `O(r^2)` table operations;
* Hasse invariants use `O(r^2)` Hilbert lookups;
* the full rational complement enumerates at most `|S|^3` tuples;
* at most `r` prefix tests enumerate `|S|` one-dimensional complements; and
* the integral conditions use `O(r)` integer comparisons after the tables are
  built.

Hence one transcript costs

\[
b(q,e)\operatorname{poly}(r),
\tag{11.1}
\]

with `|S|<=2q^(2e+1)`. Multiplying by at most `C_0^(2e)` retained lifts and four
widths is still a function of `q,e` times a polynomial in the matrix rank.

Combining this with the already proved orbit, saturation, Smith and terminal
bounds gives, for a supplied presentation,

\[
g(q,e)\operatorname{poly}
(N,L,H,\text{output size}).
\tag{11.2}
\]

Complete operation tables add

\[
O(|R|^{13}\operatorname{poly}(\log|R|)).
\tag{11.3}
\]

Every loop is finite and has an explicit decreasing measure or finite range.

## 12. Resulting end-to-end theorem

### Theorem 12.1 — supplied presentation

Assume the external finite-chain feasibility/range theorem, Beli's integral
classification and representation theorems, rational local classification,
Witt cancellation and strict Hensel lifting. From a valid supplied
unramified/Eisenstein presentation and a symmetric matrix over its length-`L`
quotient, the algorithm:

1. decides factorability;
2. computes the exact minimum width;
3. constructs a factor of that width;
4. verifies the final Gram equality; and
5. emits the finite backend, Beli, saturation, Smith and pullback transcript.

It terminates and satisfies (11.2).

### Theorem 12.2 — complete tables

From complete operation tables of a ring in the protected domain, the table
recognizer and presentation constructor first emit the cokernel backend and all
local tables. The same algorithm then returns the minimum factor with total cost
(11.2) plus (11.3). No DVR, valuation, squareclass, Hilbert or representation
oracle is part of the input.

### Abstract scope

Every ring in the protected commutative mixed-characteristic domain admits the
required quotient presentation, so the mathematical exact-width theorem covers
the entire domain. Complexity is asserted only for the two explicit input models.

## 13. Formalization delivered and exact boundary

Two new dependency-light candidates accompany this note.

1. `JetElementAlgorithms.lean` defines element-level divisibility, promised
   quotient extraction and the finite valuation scan from the cokernel image
   solvers.
2. `FiniteBeliTranscriptBuilder.lean` forms doubled `beta`, prefix classes,
   bracketed defects, rational complement witnesses and the complete evaluator
   input from finite tables and a good-BONG norm list.

`ConcreteCSP0019Composition.lean` has been tightened: its accepted lifts now
receive evaluator inputs through this transcript builder instead of an arbitrary
preformed `beliInput` function.

The shared compute lease was occupied by another researcher, so no Lean command
was run. These files are uncompiled candidates and are not formal certificates.

The legitimate external mathematical dependencies remain:

* the universal DVR/Galois--Eisenstein structure theorem;
* Beli's complete integral isometry and representation theorems;
* rational local quadratic-space classification, Witt cancellation and Hensel;
* the finite-chain diagonal feasibility and four-width range theorem.

The remaining local formal obligations are kernel verification of the concrete
polynomial/Smith implementation, graph matrices, good-BONG adapter, orbit list,
arbitrary-rank Smith, terminal correction and their final composition. Their
written algorithms and proof obligations are now explicit.

## 14. Attribution and priority

BONG theory, Beli's invariants and representation theorem, local rational
classification, the DVR structure and the finite-chain range theorem are prior
art. Cokernel arithmetic, Smith solving and exhaustive complement enumeration
are standard mechanisms. The candidate programme contribution is their
integrated finite-precision arrangement that preserves actual compatible lift
provenance and converts the exact four-width decision into a constructed minimum
factor. Historical priority for this exact package remains uncertain pending
non-author source review.

## References

1. J. An, J.-L. Kim, H. Liu, J. Luo, *Minimal factorization of symmetric
   matrices over finite chain rings*, arXiv:2612.11326v1 (2026).
2. C. N. Beli, *Representations of integral quadratic forms over dyadic local
   fields*, Electron. Res. Announc. Amer. Math. Soc. 12 (2006), 100--112.
3. C. N. Beli, *A new approach to classification of integral quadratic forms
   over dyadic local fields*, Trans. Amer. Math. Soc. 362 (2010), 1599--1617.
4. C. N. Beli, *Representations of quadratic lattices over dyadic local
   fields*, arXiv:1905.04552v2 (2022), Theorem 2.1.
5. X.-D. Hou, K. H. Leung, S. L. Ma, *On the groups of units of finite
   commutative chain rings*, Finite Fields Appl. 9 (2003), 20--38.
