# Davis bounded four-pass reviews: 24 of 189

## Scope

Four additional complete proof bodies were reviewed under the bounded four-pass protocol:

1. exact statement and source scope;
2. load-bearing proof dependencies;
3. transferable mathematical interface; and
4. falsifier, priority and certification boundary.

No source verifier, compiler, formal checker or scientific script was executed.

## D40 — constant-weight strong WOM codes

### Exact candidate theorem

For every fixed interior pair `0<w_x<w_s\le1`, the source constructs uniform deterministic polynomial-time constant-weight strong write-once-memory codes with message length

\[
S H_2(W/S)
-O_{w_s,w_x}\!\left(\frac{n\log\log n}{\log n}\right),
\]

matching the known capacity asymptotically.

### Dependency chain

1. On a block of logarithmic length, a conditional-expectation derandomization labels all `w`-subsets so every sufficiently large available `u`-set sees every label.
2. The encoder rounds local target weights so their sum is exactly `W`.
3. A one-dimensional dynamic program chooses one message length valid for every state composition.
4. The decoder uses only the written subset, reading each block's weight to select its local table.
5. Entropy estimates and the logarithmic block size yield the sublinear loss.

### Transfer and boundary

The reusable interface is **decoder-visible local type**: the output weight identifies the local codebook without revealing the unavailable state. This is related to functional compression, but it does not yield an online finite-state entropy estimator or a general sample-compression theorem. The construction is one-shot and its polynomial preprocessing depends on logarithmic-size local tables.

A falsifier would be a state composition whose rounded local capacities sum below the global `k` computed by the dynamic program, or a local label absent from an admissible available set. The written argument addresses both.

## D57 — near-linear transversals in hollow graphs

### Exact partial result

For every fixed `0<c<1` and all sufficiently large `n`, the source constructs an `n`-vertex graph in which every maximal independent set has size at least `cn`, while

\[
\tau(G)
\ge
n\exp\!\bigl(-O_c(\sqrt{\log n\log\log n})\bigr).
\]

This rules out a uniform `n^{1-\eta}` upper bound for the conjectured transversal, but remains `o(n)` and does not refute Erdős Problem 611.

### Dependency chain

1. Under graph substitution, maximal independent sets decompose into a maximal base support plus maximal choices inside supported fibres.
2. If every fibre has transversal number `D`, the substituted graph has transversal number exactly `D\tau(B)`.
3. A labeled-clique base gives one recursive step with explicit recurrences for order, transversal density and minimum maximal-independent-set density.
4. A summable schedule preserves hollowness while multiplying the transversal number.
5. Unequal independent twin blow-ups fill every sufficiently large order.

### Transfer and boundary

The exact multiplicativity of transversal number under equal-`D` substitution is the transferable theorem. It is a compositional invariant analogous to mass–numerator interfaces: the base must know which fibres are fully hit, not merely how many vertices of each fibre are selected.

The result does not transfer to maximum independent sets alone, and its asymptotic loss at every recursion level is precisely why the original linear-order question remains open.

## D82 — a local certificate for Frankl's conjecture

### Exact restricted theorem

If a finite union-closed family admits a generating collection on a cyclically ordered ground set and every generator lies inside four consecutive positions, then some point belongs to at least half the family members.

### Dependency chain

1. For a window `W`, local generators induce distinct inside traces indexed by feasible boundary masks `(E,M)`.
2. A nonnegative weighted imbalance certificate for every boundary condition implies abundance in the full family after summing over exterior traces.
3. Generators of size one or two, a two-neighbour shortcut and Vaughan's triple theorem eliminate local patterns analytically.
4. A finite overlap graph on six- and seven-letter local states is pruned by strongly connected components.
5. Local weight certificates eliminate every nonempty cyclic word that survives the analytic shortcuts.

### Transfer and boundary

The key reusable idea is a **boundary-complete local certificate**: testing unrealizable boundary assignments is safe because it only strengthens the local requirement. This resembles robust quotient checking, but the result is restricted to width four and relies on a computer-assisted finite state graph. It does not prove unrestricted Frankl.

Independent review must verify state-orbit coverage, the correspondence between cyclic generator lists and graph cycles, and every supplied boundary weight certificate.

## D125 — Malek's subpermanent transform inequality

### Exact candidate theorem

For every doubly stochastic `A` of order `n`, every `0\le k\le n`, and

\[
\mathcal T_n(A)=\frac{nJ_n-A}{n-1},
\]

the source claims

\[
\sigma_k(A)\ge\sigma_k(\mathcal T_n(A)),
\]

with a complete equality classification. The full-degree endpoint is prior work; the candidate contribution covers all proper degrees.

### Dependency chain

1. A stable homogeneous polynomial has central coefficient proportional to the normalized subpermanent sum.
2. Majorization, Newton inequalities and a reciprocal arithmetic/harmonic-mean cost give a stronger capacity lower bound for proper degrees.
3. Root movement under coordinate slices yields a uniform inequality comparing capacity loss and probability-vector displacement.
4. Gurvits' scalar induction converts that slice inequality into an exponential lower bound in `\|A-J\|_F^2`.
5. A prior centered-subpermanent estimate gives a smaller upper coefficient for the transformed matrix.
6. Exact low-order calculations close `n=2,3,4` and classify equality.

### Transfer and boundary

The proof uses the same stable-polynomial/capacity technology that appears in the permanental-compound FPRAS, but the conclusions are different: one is a deterministic transform inequality, the other a randomized spectral approximation. Neither result implies the other.

The narrow order-five coefficient gap and the root-movement monotonicity are the most sensitive review gates. The proof is unrefereed and does not settle neighbouring false or stronger permanent conjectures.

## Coverage

The bounded four-pass total becomes

\[
\boxed{24/189}.
\]

The remaining `165` dossiers do not have this F5/inherited marker. This is documentary audit coverage, not a count of certified resolutions.
