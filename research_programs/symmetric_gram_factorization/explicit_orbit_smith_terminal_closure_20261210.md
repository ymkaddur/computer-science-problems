# Explicit orbit, Smith and terminal closure for CSP-0019

**Generation-5 A, 10 December 2026.** This note closes the three remaining
constructive interfaces in the current CSP-0019 proof graph: formation of an
explicit complete residue-orbit list, arbitrary-rank Smith formation with a
finite-jet certificate, and terminal enumeration followed by an actual Gram
lift. It uses the previously established traced compatible-lift classifier,
four-width selector and abstract saturation recursion without repeating their
proofs. The document is written mathematics and formalization guidance, not an
independent review, a kernel-checked theorem or a canonical status change.

## 1. Scope and dependencies

Let \(R\) be a finite commutative unital chain ring of characteristic
\(2^s\), \(s\ge2\), and let \(A=A^{\mathsf T}\in M_N(R)\). The universal
quotient theorem provides

\[
  R\cong \mathcal O/(\varpi^L),
\]

where \(\mathcal O\) is the integer ring of a finite extension of
\(\mathbb Q_2\), \(e=v_\varpi(2)\), and

\[
  (s-1)e<L\le se,
  \qquad 1\le e<L.
\]

The abstract theorem does not assume that this presentation is supplied. The
effective theorem does: either the DVR presentation is part of the input, or it
is constructed from complete operation tables by the table-to-jet theorem.

We use the following external results at their original hypotheses.

1. An--Kim--Liu--Luo: the diagonal-square existence criterion and the range
   \(r\le\nu(A)\le r+3\) in mixed characteristic.
2. Beli: integral isometry classification and integral representation over
   dyadic local fields, expressed through good BONGs.
3. Rational local quadratic-space classification, Witt cancellation and
   strict Hensel lifting.

The finite Jordan decomposition, factor/compatible-lift equivalence, complete
isometry signature, exact identity-target Beli predicate and first accepted
width have already been proved in the linked manuscripts. The present note
starts with the selected actual compatible lift \(L_0\) of rank \(r>0\),
represented by \(I_m\), where

\[
  m=r+\delta,
  \qquad 0\le\delta\le3.
\]

Put

\[
  \kappa=2e+1.
\]

## 2. Concrete block data used by the orbit algorithm

At every saturation state, recover the current integral Gram matrix to
precision

\[
  M\ge\lambda_0+\kappa,
\]

where \(\lambda_0\) is the largest elementary-divisor valuation of the initial
selected lift. Symmetric pivot elimination produces an orthogonal decomposition

\[
  L=\bigperp_{s,\tau}
      \left(\varpi^s U_{s,\tau}\right)^{\perp n_{s,\tau}}.
  \tag{2.1}
\]

Here \(s\) is a scale, each \(U_{s,\tau}\) is a symmetric unimodular block of
rank one or two, and \(\tau\) is its normalized residue modulo
\(\varpi^\kappa\). The decomposition includes an explicit basis matrix and its
inverse. Since \(M\ge\lambda_0+\kappa\), stability identifies the recovered
block representative with the conceptual current lattice by an isometry that
is the identity modulo \(\varpi\). Thus the residue-space orbit calculation on
(2.1) is valid for the actual lattice.

For a residue vector \(v\in L/\varpi L\), write

\[
  v=(v_{s,\tau,j})
\]

in the fixed ordering of the block copies. A rank-one block contributes a
pattern in \(k\); a rank-two block contributes a pattern in \(k^2\). No orbit
classifier is needed. The algorithm constructs a finite superset containing a
representative of every orbit.

## 3. Distant-scale elimination as an explicit isometry

Let

\[
  A_s=\varpi^sU,
  \qquad B_t=\varpi^tV,
  \qquad t-s\ge\kappa.
\]

For an arbitrary integral matrix \(S\) of compatible size, put

\[
  T=-A_s^{-1}S^{\mathsf T}B_t,
  \qquad
  P=\begin{pmatrix}I&T\\S&I\end{pmatrix}.
  \tag{3.1}
\]

Because \(T\in\varpi^{t-s}M(\mathcal O)\), the reduction of \(P\) is the
invertible lower triangular shear

\[
  \bar P=\begin{pmatrix}I&0\\\bar S&I\end{pmatrix}.
\]

The cross blocks in

\[
  P^{\mathsf T}\operatorname{diag}(A_s,B_t)P
\]

vanish. The normalized diagonal blocks differ from \(U,V\) by matrices in
\(\varpi^{t-s}M(\mathcal O)\). Since \(t-s\ge\kappa\), unimodular stability
supplies correcting block isometries congruent to the identity modulo
\(\varpi\). Their composition with \(P\) is an exact integral isometry of the
original two-block lattice whose residue action is

\[
  (x,y)\longmapsto(x,Sx+y).
  \tag{3.2}
\]

If \(x\ne0\), choose a coordinate functional \(\ell\) with
\(\ell(x)=1\), and take \(S=-y\ell\). Then \(Sx=-y\). Therefore a nonzero
component in the lowest occurring scale eliminates every component at a scale
at least \(\kappa\) higher. Applying these shears successively proves:

### Theorem 3.1 — band localization

Every nonzero residue vector is integrally isometric to a vector supported on
\(\kappa\) consecutive scales

\[
  s_0,s_0+1,\ldots,s_0+\kappa-1,
\]

where \(s_0\) is its lowest nonzero scale. The donor component at scale
\(s_0\) remains unchanged throughout.

The construction is explicit once the input vector is known, but the orbit
list does not need to compute it: band localization is used only to prove that
the finite list below is complete.

## 4. Same-scale profiles and six-copy compression

Fix a scale and a normalized block type of rank \(d\in\{1,2\}\), repeated
\(n\) times. Stability isometries congruent to the identity identify all block
copies with one declared representative. A residue vector on this group is
therefore encoded by multiplicities

\[
  m_z\in\mathbb N,
  \qquad z\in k^d,
  \qquad \sum_{z\in k^d}m_z=n.
  \tag{4.1}
\]

Assume the group has at least one occurring pattern, and choose a background
pattern \(w\) with \(m_w>0\). On six identical blocks the integral isometry

\[
  R_6=I_6-\frac13J_6
\]

exchanges five copies of a pattern \(z\) and one copy of \(w\) with one copy
of \(z\) and five copies of \(w\). Thus, while \(m_z\ge5\), one legal
reflection replaces

\[
  (m_w,m_z)\longmapsto(m_w+4,m_z-4).
\]

For \(z\ne w\), define

\[
  q_z=\left\lfloor\frac{m_z-1}{4}\right\rfloor
  \quad(m_z>0),
  \qquad
  r_z=m_z-4q_z\in\{1,2,3,4\},
\]

and put \(q_z=r_z=0\) when \(m_z=0\). After performing \(q_z\) legal
reflections for every \(z\ne w\), the profile is

\[
  m'_z=r_z\in\{0,1,2,3,4\}\quad(z\ne w),
  \tag{4.2}
\]

\[
  m'_w=n-\sum_{z\ne w}r_z
       =m_w+4\sum_{z\ne w}q_z>0.
  \tag{4.3}
\]

The checked `OrbitMultiplicity` module verifies the arithmetic decomposition
and that every reduction is realized by legal six-copy moves, rather than only
preserving the total count.

### Definition 4.1 — explicit profile list

For a group of \(n\) identical rank-\(d\) blocks, enumerate:

1. a background \(w\in k^d\);
2. a residual multiplicity \(r_z\in\{0,1,2,3,4\}\) for each
   \(z\ne w\);
3. retain the profile if

   \[
     \sum_{z\ne w}r_z\le n-1;
   \]

4. set

   \[
     r_w=n-\sum_{z\ne w}r_z;
   \]

5. construct the actual coordinate vector by placing the declared number of
   copies of every pattern in the fixed block order.

The number of profiles is at most

\[
  q^d5^{q^d-1}.
  \tag{4.4}
\]

### Theorem 4.2 — profile completeness

Every vector on a nonempty repeated-block group is carried by an explicit
product of permutations and six-copy reflections to one of the vectors in
Definition 4.1.

#### Proof

Choose any occurring pattern as background. Process each other pattern in the
fixed enumeration of \(k^d\). The background multiplicity never decreases,
so the distinguished background copy required by every reflection remains
available. Equations (4.2)--(4.3) give a retained profile, and the legal
reachability theorem composes the required reflections. ∎

## 5. The global orbit list and its exact size bound

Let

\[
  \tau=q^\kappa+q^{3\kappa}
\]

be a harmless upper bound for the number of normalized unary and binary block
types at one scale. For every scale \(s_0\) occurring in the block
decomposition:

1. set all coordinates outside
   \([s_0,s_0+\kappa-1]\) to zero;
2. for every scale in this band and every block type, choose one profile from
   Definition 4.1, using the zero profile when the group contributes no
   nonzero coordinate;
3. discard the all-zero vector;
4. optionally discard vectors whose lowest nonzero scale is not \(s_0\).

This gives an actual finite list \(\mathcal V(L)\subset L/\varpi L\).

### Theorem 5.1 — explicit orbit-cover completeness

Every nonzero residue vector of \(L/\varpi L\) is integrally isometric to an
element of \(\mathcal V(L)\). Moreover,

\[
  |\mathcal V(L)|
  \le
  r\left(q^2 5^{q^2-1}\right)^{\kappa\tau}.
  \tag{5.1}
\]

#### Proof

Apply Theorem 3.1 to localize the support. Within each normalized block group,
use the identity-modulo-\(\varpi\) stability isometries to identify the block
copies and then Theorem 4.2. Orthogonal products of the group isometries act
independently. There are at most \(r\) choices for the lowest nonzero scale,
at most \(\kappa\tau\) nonempty group slots in a band, and the rank-two bound
in (4.4) dominates the unary bound. ∎

The list may contain multiple representatives of one orbit and candidates that
fail the integrality test. Both are harmless. For each \(v\in\mathcal V(L)\),
test

\[
  B(v,L)\subseteq\varpi\mathcal O,
  \qquad B(v,v)\in\varpi^2\mathcal O.
  \tag{5.2}
\]

Exactly those passing (5.2) define integral index-\(q\) extensions

\[
  L_v=L+\mathcal O(v/\varpi).
\]

If an isometry sends the line of \(v\) to the line of \(w\), then
\(\phi(v)=aw+\varpi z\) for a unit \(a\), so it identifies the complete
extensions. Therefore Beli representability of \(L_v\) is constant on the
covered orbits.

## 6. Saturation termination with the explicit list

Suppose \(L\) is represented by \(I_m\) and some representation is
nonprimitive. Let

\[
  W=(FL)\cap\mathcal O^m
\]

be its saturation. The finite nonzero torsion module \(W/L\) has a nonzero
element killed by \(\varpi\). A lift of that socle element gives an integral
represented extension \(L_v\) of index \(q\). Theorem 5.1 provides a listed
extension isometric to \(L_v\). Thus scanning the filtered list with the exact
Beli predicate finds a represented strict successor.

Each accepted extension lowers the determinant valuation by two. Since

\[
  v(\det G_0)\le r(L-1),
\]

there are at most

\[
  \left\lfloor\frac{r(L-1)}2\right\rfloor
\]

accepted steps. Absence of a passing listed extension implies that every
representation is primitive. The inclusion matrix for each accepted candidate
is explicit: extend \(v\) to a basis \(Q\), replace its first basis vector by
\(v/\varpi\), and update the initial-to-current inclusion by

\[
  H\leftarrow H Q^{-1}
       \operatorname{diag}(\varpi,1,\ldots,1).
  \tag{6.1}
\]

Failed candidates do not alter \(H\).

## 7. Arbitrary-rank Smith formation over a finite jet

Let \(S_J=\mathcal O/(\varpi^J)\), and define the truncated value

\[
  v_J(0)=J,
  \qquad
  v_J(x)=v_\varpi(x)\quad(x\ne0).
\]

Let \(H\in M_n(S_J)\) be the reduction of a full-rank integral matrix whose
elementary-divisor exponents are all strictly below \(J\).

### Algorithm 7.1 — certified Smith recursion

For a nonempty residual block:

1. choose an entry of minimum truncated value \(h<J\);
2. move it to the leading position by row and column permutations;
3. multiply one pivot row by the inverse of the unit part, making the pivot
   exactly \(\varpi^h\);
4. for every lower row, form the promised exact quotient

   \[
     q_i=H_{i1}/\varpi^h
   \]

   and apply the invertible transvection
   \(R_i\leftarrow R_i-q_iR_1\);
5. for every remaining column, form

   \[
     q'_j=H_{1j}/\varpi^h
   \]

   and apply \(C_j\leftarrow C_j-q'_jC_1\);
6. recurse on the trailing block.

Every elementary operation and its inverse are appended to a certificate.

### Lemma 7.2 — clearing is well defined modulo \(\varpi^J\)

The quotient \(q_i\) is needed only modulo \(\varpi^{J-h}\). Replacing it by
another quotient changes \(q_i\varpi^h\) by a multiple of \(\varpi^J\), so
the cleared matrix in \(S_J\) is independent of the representative. The row
transvection is inverted by adding the same multiple of the pivot row. The
same statements hold for columns.

### Lemma 7.3 — pivot monotonicity

After clearing the first column, an entry of the trailing block is

\[
  H_{ij}-q_iH_{1j}.
\]

Both terms are divisible by \(\varpi^h\), because \(h\) was the minimum value
of every residual entry. Column clearing does not change the trailing block,
since the already cleared first column is zero below the pivot. Hence every
entry in the next residual block is divisible by \(\varpi^h\), and the next
pivot exponent is at least \(h\).

### Lemma 7.4 — no hidden zero pivot

Invertible row and column operations give

\[
  \det H=\varpi^h\det H'
\]

up to a unit, where \(H'\) is the residual block. Thus the conceptual residual
matrix remains full rank. If its reduction were zero modulo \(\varpi^J\)
before the recursion ended, every remaining elementary exponent would be at
least \(J\), contrary to the input bound.

### Theorem 7.5 — arbitrary-rank Smith certificate

Algorithm 7.1 terminates after \(n\) pivot rounds and returns

\[
  H=U\operatorname{diag}
       (\varpi^{h_1},\ldots,\varpi^{h_n})V
       \pmod{\varpi^J},
  \tag{7.1}
\]

where \(U,V\) are invertible, all inverse operations are recorded, and

\[
  0\le h_1\le\cdots\le h_n<J.
\]

The certificate is checked by matrix multiplication, unit tests and the exact
division equations. A straightforward implementation uses \(O(n^3)\) jet
operations and \(O(n^2)\) stored scalars, apart from the optional explicit
products \(U,V\).

For an inclusion reached by saturation, the discriminant argument gives

\[
  h_i\le\lambda_0<L.
  \tag{7.2}
\]

Consequently, from

\[
  G_0=HGH^{\mathsf T}
\]

and storage modulo \(\varpi^{W+2\lambda_0}\), diagonal division recovers
\(G\) modulo \(\varpi^W\).

## 8. Complete terminal enumeration

At a terminal state every representation is primitive. Let

\[
  L=U\perp S,
\]

where \(U\) is unimodular and the positive-scale part has rank \(d\). If
\(m=r+\delta\), then

\[
  d\le\delta\le3.
  \tag{8.1}
\]

Indeed the reduction of the positive-scale part is the radical of the residue
Gram form on the image, and this radical is contained in the orthogonal
complement of an \(r\)-dimensional subspace of the nondegenerate
\(m\)-dimensional identity space.

The unimodular image of \(U\) splits orthogonally from \(I_m\). Its complement
\(T\) is unimodular of rank

\[
  p=\delta+d\le2\delta\le6,
  \tag{8.2}
\]

and \(S\) embeds primitively into \(T\).

### Algorithm 8.1 — terminal residue list

Over \(S_\kappa=\mathcal O/(\varpi^\kappa)\), enumerate:

1. every symmetric \(p\)-by-\(p\) matrix \(T_0\) whose determinant is a unit,
   together with a fixed integral representative \(\widetilde T_0\);
2. every \(d\)-by-\(p\) matrix \(X_0\) having row rank \(d\) modulo
   \(\varpi\);
3. retain the pair if

   \[
     X_0T_0X_0^{\mathsf T}=S
     \pmod{\varpi^\kappa};
     \tag{8.3}
   \]

4. retain it further only if the exact Beli isometry predicate, evaluated on
   the fixed integral representative, declares

   \[
     U\perp\widetilde T_0\simeq I_m.
     \tag{8.4}
   \]

There are at most

\[
  q^{\kappa p(p+1)/2}
  q^{\kappa dp}
  \tag{8.5}
\]

raw pairs before the determinant, rank and Gram filters. Since
\(d\le3\) and \(p\le6\), this is a function only of \(q,e\).

### Theorem 8.2 — terminal-list completeness

Algorithm 8.1 retains at least one pair.

#### Proof

Choose an actual primitive embedding of the terminal lattice. Split the
unimodular image of \(U\); its actual complement \(T\) and the primitive row
matrix \(X\) reduce to a pair satisfying all four tests. The enumeration
contains their residues. ∎

### Theorem 8.3 — primitive Gram lifting of an accepted pair

Choose arbitrary integral representatives \(\widetilde T,\widetilde X\) of an
accepted pair. Unimodular stability places \(\widetilde T\) in the integral
isometry class selected by (8.4). The entrywise lift \(\widetilde X\) is only
an approximate primitive embedding; it is not assumed exact.

Because \(\widetilde X\) has full row rank modulo \(\varpi\) and
\(\widetilde T\) is unimodular, the \(p\)-by-\(d\) matrix
\(\widetilde T\widetilde X^{\mathsf T}\) has a unit maximal minor. Construct
a left inverse \(L\). At precision \(k\ge\kappa\), let

\[
  E=S-\widetilde X\widetilde T\widetilde X^{\mathsf T}.
\]

Choose a symmetric representative of \(E\) at the full next precision and put

\[
  D=(E/2)L.
\]

Then the two cross terms add to \(E\), while

\[
  v(D\widetilde T D^{\mathsf T})
  \ge2k-2e\ge k+1.
\]

Thus replacing \(\widetilde X\) by \(\widetilde X+D\) raises the certified
precision and preserves primitive residue rank. Iteration terminates at the
requested precision, with logarithmically many correction rounds under
precision doubling. This constructs an actual primitive factor of \(S\) in
\(\widetilde T\).

The distinction is essential: an arbitrary lift of \(X_0\) need not already
solve the exact Gram equation.

## 9. Constructing the terminal identity isometry

For an accepted \(T\), the lattice

\[
  C=U\perp\widetilde T
\]

is integrally isometric to \(I_m\) by (8.4). The isometry is formed rather than
used as an oracle.

1. Symmetric elimination splits every unit pivot. If an alternating-reduction
   unimodular plane remains, use one unit line as a donor and the graph
   transfer to create a unit diagonal entry in that plane. Record every basis
   matrix and its inverse. Repeating yields a diagonal unit form.
2. Group diagonal units by their residue modulo \(\varpi^\kappa\). Stability
   constructs the one-dimensional rescalings to a common representative
   \(u\) in each group.
3. Since \(u\) is a norm in \(I_m\), it is a square modulo \(2\mathcal O\).
   Apply the external mixed-characteristic width bound to the unary matrix
   \([u]\) over \(S_\kappa\), whose characteristic is eight. A finite search
   over at most \(q^{4\kappa}\) quadruples finds

   \[
     u=a^2+b^2+c^2+d^2
     \pmod{\varpi^\kappa}.
   \]

   At least one coordinate is a unit, so primitive Gram lifting gives an exact
   four-square row.
4. The quaternion four-square matrix replaces every four equal unit lines by
   an identity block \(I_4\). At most three lines remain in each of at most
   \(q^\kappa\) residue groups. The residual diagonal rank satisfies

   \[
     d_*\le3q^\kappa.
     \tag{9.1}
   \]

5. Each residual coefficient is square modulo \(2\mathcal O\). Rational Witt
   cancellation and Beli's integral classification prove that the residual is
   isometric to \(I_{d_*}\). Enumerate invertible matrices
   \(P_0\in M_{d_*}(S_\kappa)\) until

   \[
     P_0P_0^{\mathsf T}=D
     \pmod{\varpi^\kappa}.
   \]

   An actual isometry guarantees success. Primitive Gram lifting with ambient
   identity produces an exact \(P\). The crude search bound is

   \[
     q^{\kappa d_*^2}.
     \tag{9.2}
   \]

Concatenating the identity blocks and reversing all recorded transformations
constructs an explicit row matrix for \(C\) in \(I_m\).

## 10. Terminal factor and complete pullback

Let \(X:S\to\widetilde T\) be the primitive factor from Theorem 8.3, and let
\(P\) be the isometry of \(U\perp\widetilde T\) into \(I_m\) from Section 9.
In block coordinates,

\[
  Y_{\mathrm{term}}
   =\operatorname{diag}(I_{\operatorname{rank}U},X)P
\]

has Gram \(U\perp S\) and exactly \(m\) columns.

If saturation retained inclusions

\[
  G_{i-1}=H_iG_iH_i^{\mathsf T},
\]

define

\[
  Y_{i-1}=H_iY_i.
\]

Then \(Y_{i-1}Y_{i-1}^{\mathsf T}=G_{i-1}\), and the number of columns is
unchanged. Restore the discarded zero rows and apply the inverse of the finite
Jordan congruence. Finally transport through the quotient isomorphism to obtain
\(C\) over the original ring \(R\). Direct multiplication verifies

\[
  A=CC^{\mathsf T}.
\]

Since the width \(m\) was the first accepted width, the factor is minimal.

### Theorem 10.1 — integrated constructive closure

Assume the external finite-chain feasibility/range theorem and Beli's exact
dyadic classification and representation theorems. Given a supplied effective
DVR presentation through precision \(3L+2e\), the following deterministic
algorithm returns a minimum-width factor of every feasible input:

1. finite symmetric Jordan elimination with an inverse congruence trace;
2. enumeration of compatible unary/binary block lifts;
3. finite-precision graph transfer and good-BONG invariant formation;
4. Beli evaluation and first accepted width in \(r,\ldots,r+3\);
5. the explicit orbit list of Sections 2--5 and strict saturation;
6. Smith formation by Algorithm 7.1 whenever the current Gram must be
   reconstructed from the initial inclusion;
7. terminal enumeration, primitive lifting and identity-isometry construction
   from Sections 8--9; and
8. pullback from Section 10 followed by direct Gram verification.

Every enumeration is finite, every recursive descent has a natural-number
measure, and every selected class retains an actual matrix witness. The Beli
predicate is used as a decision theorem; the first actual embedding matrix is
formed at the terminal search and then pulled back. Hence no representation
witness is assumed in order to construct itself.

## 11. Precision and complexity after full composition

Let

\[
  P=\max\{L,\kappa\},
  \qquad
  M=\max\{P,\lambda_0+\kappa\},
\]

\[
  K_{\mathrm{rec}}=M+2\lambda_0,
\]

\[
  T(P)=
  \begin{cases}
  \kappa,&P=\kappa,\\
  P+\kappa,&P>\kappa,
  \end{cases}
  \qquad
  B=\max\{\kappa+e,2e+3\}.
\]

The ambient requirement is

\[
  J_{\mathrm{req}}
   =\max\{K_{\mathrm{rec}},T(P),B\}
   \le3L+2e-2.
\]

Thus \(J=3L+2e\) suffices for Jordan recovery, BONG data, Beli tables,
every orbit scan, Smith recovery, terminal lifting and pullback. Smith
denominators are paid once through the initial-to-current inclusion; terminal
corrections operate on stable recovered representatives and do not incur that
loss again.

For a supplied effective DVR presentation, the total cost is

\[
  g(q,e)\operatorname{poly}
   (N,L,H,\text{output size}),
\]

where \(g(q,e)\) includes:

* the compatible-lift list;
* the local invariant tables;
* at most \(O(r^2LF(q,e))\) representation tests during saturation;
* \(O(r^3)\) jet operations per Smith formation, multiplied by the number of
  candidates actually tested; and
* the terminal enumerations (8.5), the four-square searches and (9.2).

From complete operation tables, add

\[
  O\!\left(|R|^{13}\operatorname{poly}(\log|R|)\right)
\]

for domain recognition, DVR-jet formation and local invariant tables. The
algorithm is fixed-parameter in numerical \(q,e\); it is not uniformly
polynomial in their binary encodings.

## 12. Counterexample and boundary ledger

The closure above uses the following distinctions, each forced by a concrete
failure mode.

1. **One integral lift is not enough.** The residues \([1]\) and \([5]\)
   modulo four are compatible lifts of the same finite unary form, but only the
   first is a square over \(\mathbb Q_2\).
2. **A signature is not a witness.** The dynamic programme retains an actual
   block-choice trace; otherwise the selected class cannot be pulled back to a
   finite factor.
3. **A residue line is not yet an overlattice isometry.** The generator
   equation \(\phi(v)=aw+\varpi z\), together with its inverse, is required to
   transport the complete extensions.
4. **An arbitrary lift of \(X_0\) is not exact.** The transpose-paired split
   correction in Theorem 8.3 is necessary.
5. **Rational isometry is not integral isometry.** Beli's integral conditions
   remain essential in both the width decision and the residual terminal
   isometry.
6. **The orbit bound contains a rank factor.** The lowest nonzero scale has at
   most \(r\) choices; the list is \(rF(q,e)\), not merely \(F(q,e)\).
7. **Formal source is not a checked theorem.** The candidates added with this
   note are uncompiled because the authorized shared lease file is absent.

## 13. Formalization modules supplied with this closure

The accompanying uncompiled candidates have the following exact scopes.

* `OrbitProfileCompression.lean` formalizes the sequential six-copy
  multiplicity normal form for a complete same-type profile.
* `SmithCertificateKernel.lean` defines a verifiable arbitrary-rank Smith
  certificate, its inverse laws and the Gram-recovery data consumed by the
  checked diagonal recovery module.
* `PrimitiveTerminalSearch.lean` turns exhaustive finite lists of \((T,X)\)
  residues and a certified lift operation into a verified terminal factor.
* `CSP0019ConstructorComposition.lean` composes the finite width selector,
  listed saturation, terminal factor and factor verification at the logical
  level.

The concrete DVR arithmetic, Beli theorem imports, Jordan graph matrices and
matrix-level split correction remain domain modules to instantiate. Their
mathematical proofs are the ones given above and in the preceding manuscripts.

## 14. Attribution and remaining obligations

The universal quotient, finite-chain feasibility/range theorem, BONG theory,
Beli classification/representation, rational classification, Witt
cancellation, Hensel lifting and four-square identities are external. The
programme contribution demonstrated here is the explicit finite-jet orbit
cover, witness-preserving saturation, arbitrary-rank Smith certificate,
terminal enumeration/lifting and their composition into a minimum factor.

Still outstanding are a non-author review of the exact current head,
end-to-end kernel verification, and final historical priority adjudication.
B5 alone controls the canonical problem statement and status.
