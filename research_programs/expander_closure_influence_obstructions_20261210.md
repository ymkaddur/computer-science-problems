# Expander closure as an obstruction to small functional influence cones

**Evidence cut:** 10 December 2026 UTC. The source theorem is due to Athamnah, Harsha, Khanna, Putterman, Shankar and Sudan. The functional-influence interpretation below is an F5 deduction under an explicitly stated graph model. It is not a claim about arbitrary neural networks, property testers or portfolio problems.

## 1. Source theorem

Let `G=(V,E)` be a parent graph and let `E_b\subseteq E` be an adversarially selected set of bad, failed or active dependency edges. The expander-extraction theorem in ECCC TR26-367 states that, for every `epsilon>0`, an excellent parent with

\[
|E_b|\ge\epsilon |E|
\]

contains a vertex set `B` such that

\[
|E_b[B]|\ge \frac{\epsilon^2}{16}|E|
\]

and the induced bad-edge graph has relative ambient conductance at least

\[
\frac{\epsilon^2}{32}.
\]

The paper obtains ordinary conductance at least `epsilon^4/512` under its stated normalization. Its spectral bipartite corollary gives the closure form used below. See [the primary source note](../bibliography/athamnah_harsha_khanna_putterman_shankar_sudan_expander_extraction_2026.md).

## 2. Threshold closure

For `S\subseteq B` and `gamma>0`, define one closure step by adjoining every vertex `v\in B\setminus S` satisfying

\[
|E_b(S,v)|\ge \gamma\deg_G(v).
\]

Iterating to a fixed point gives the `gamma`-closure of `S`. A subgraph on `B` is a `(gamma,delta)` closure expander relative to `G` when every `S\subseteq B` with

\[
\operatorname{Vol}_G(S)\ge\delta\operatorname{Vol}_G(V)
\]

has closure equal to all of `B`.

The source proves that relative ambient conductance `phi'` implies `(delta phi',delta)` closure expansion for every `delta>0`.

## 3. Functional dependency model

Associate a computational producer, constraint, memory item or observation obligation to every vertex in `B`. Let `D\subseteq B` be the set retained by a candidate realization. Assume the following exact dependency rule:

> if at least a `gamma` fraction of the parent degree of `v` consists of bad dependency edges from already retained vertices, then retaining the protected contract requires retaining `v` as well.

Call such a set `gamma`-closed.

This is a declared model, not an automatic property of an arbitrary computation. It may arise, for example, when each edge carries an independently necessary local consistency obligation and the consumer threshold has been proved.

### Theorem 1 — closure-expander influence obstruction

Let the bad-edge graph induced on `B` be a `(gamma,delta)` closure expander relative to `G`. If a valid retained set `D\subseteq B` is `gamma`-closed and contains a seed `S` satisfying

\[
\operatorname{Vol}_G(S)\ge\delta\operatorname{Vol}_G(V),
\]

then

\[
D=B.
\]

#### Proof

The iterative `gamma`-closure of `S` is the least `gamma`-closed superset of `S`. By closure expansion it equals `B`. Since `D` is a `gamma`-closed superset of `S`, it contains that least closure and hence contains `B`.

### Corollary 2 — extracted obstruction from a dense bad-edge set

Under the spectral hypotheses of Corollary 3.10 of the source, if `|E_b|\ge\epsilon|E|`, there exists `B` with

\[
|E_b[B]|\ge\frac{\epsilon^2}{16}|E|

\]

such that, for every `delta>0`, every valid dependency set containing a seed of parent volume at least `delta Vol_G(V)` and closed at threshold

\[
\gamma=\delta\frac{\epsilon^2}{32}
\]

must contain all of `B`.

The corollary does not say that `B` is the whole computation or that its producers are expensive. It says that a candidate satisfying the threshold-dependency model cannot retain only a proper subset of the extracted core after the seed becomes active.

## 4. Oblivious locations and interleaving

The source uses extraction to make agreement locations depend only on failed-test locations and not on the symbols carried by the word. This symbol-oblivious location property is what permits a uniform lift to every number `r` of interleaved coordinates.

The analogous functional lesson is narrow but useful:

- a support certificate that depends only on the locations of violated obligations may be shared across several value channels;
- a support certificate chosen using the values of one channel need not remain valid after interleaving another channel;
- shared locations do not eliminate per-channel values, decoders or local-distance obligations.

Thus location sharing and state sharing are separate claims.

## 5. Portfolio crosswalk

### CSP-0033 — deterministic finite-state uniformity testing

The owner construction uses an explicit expander, but its edge statistics are weighted likelihood differences rather than a binary dense set of failed local-code constraints. The source theorem would transfer only after proving:

1. a threshold converting decision error into an `epsilon`-dense failed-edge set;
2. the required spectral and regularity hypotheses for the exact testing graph;
3. a local-distance or local-obligation condition strong enough to support closure propagation.

Those bridges are not currently present. There is no status change.

### CSP-0053, CSP-0054, CSP-0062 and CSP-0063

Induced-property testing, ordered-forest removal, pair-disjoint repair packing and joint repair concern forbidden induced configurations. They are not equivalent to robust local testing of an interleaved code. A transfer would require an explicit incidence-code representation preserving:

- the distance parameter;
- the constraint graph;
- the local code;
- the repair objective; and
- the polynomial quantitative bound.

No such reduction is supplied here.

### Historical functional influence cones

The theorem gives a genuine negative certificate under the threshold model: a dense adversarial set of relevant edges in an excellent parent cannot always be localized to many disconnected tiny cones. It contains a large induced core in which a sufficiently large seed propagates everywhere.

This complements the earlier finite-hypergraph hitting-set characterization. Hitting sets describe which coordinates must meet every minimal bad support; closure expansion describes when retained dependencies must propagate after a seed is active. Neither subsumes the other.

## 6. Failure modes

The conclusion can fail if any load-bearing premise is removed:

- a nonexpanding parent may split into small components;
- a sparse bad-edge set need not contain a large core;
- value-dependent obligations need not admit an oblivious location set;
- a consumer may tolerate many bad neighbors rather than obey the threshold rule;
- local code distance and strong robust testing may fail;
- formation of `B` may itself dominate execution cost.

The theorem is therefore a conditional obstruction and a test-design instrument, not a universal locality theorem.

## 7. Scientific consequence

The exact new reusable statement is:

> in an explicitly expanding dependency graph, dense failed obligations plus a proved threshold-closure rule force a macroscopically closed influence core.

This converts an average density statement into a structural lower certificate for any candidate realization that claims to retain only a small functional cone. It does not change a canonical CSP status.
