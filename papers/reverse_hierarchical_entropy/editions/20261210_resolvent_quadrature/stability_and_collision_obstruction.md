# Transfer from quadratic observables and common-source couplings

Working written lemmas; no kernel or independent-review claim.

## 1. Binary sufficiency versus multiway collision blindness

The integral-free quadratic reduction in Fan, Zou, Gao and Wang,
*Universality of Support Transitions and Counting Laws for Sibson Mutual
Information over the Peak-Constrained Scalar Gaussian Channel*,
[arXiv:2612.13487v2](https://arxiv.org/html/2612.13487v2), Section 6.1
(revised 9 December 2026, 14:15:59 UTC), is a useful comparison: a
particular channel/order admits a quadratic kernel representation after
integrating the output. It does not imply a Shannon estimator under the BOS
contract. In the present construction the corresponding quadratic observable
is collision probability: on a binary law, disagreement
\(d=1-(q^2+(1-q)^2)\) determines the unordered two masses, hence their entropy.

**Obstruction.** A procedure that receives only successive disjoint-pair
agreement/disagreement bits and private randomness cannot estimate Shannon
entropy over every three-symbol iid law at accuracy \(1/10\) and error
probability \(1/10\), even with unrestricted memory and time. This also applies
to procedures that adapt their stopping or subsequent processing to these bits.
For a fixed-decoder ordinary-time implementation of this restricted interface,
it applies at the pair boundaries.

**Proof.** The two laws \(p=(1/2,1/2,0)\) and
\(p'=(2/3,1/6,1/6)\) both have collision probability \(1/2\).
Consequently their entire sequences of disjoint-pair disagreement bits
have the same independent fair-bit law. Their entropies are respectively
\(1\) and \(\log_2 3-1/3\), with gap
\(\log_2 3-4/3>1/5\) since \(3^{15}>2^{23}\).
The two accuracy intervals of radius \(1/10\) are disjoint.
One and the same output law cannot assign probability at least \(9/10\)
to both. For the limiting-risk formulation the same contradiction follows
by using any two sufficiently late accuracy guarantees, for example
\(4/5\) for each, at common pair boundaries. The argument does not restrict
general BOS machines that receive the original symbols or use overlapping
pair comparisons. In particular it is not a new lower bound on \(S^*\).
It rules out replacing the binary entropy chain rule by one global
collision-only race.

## 2. Additive stability after parent weighting

For a fixed truncated scale mixture \(G_K(q)\) of the manuscript,
\(0\le G_K\le 1/2\). For each \(u<1\), write
\(D=1-u^2+2u^2d\), \(d=2q(1-q)\). Direct differentiation gives
\[
 |g'_u(q)|=\frac{(1-u^2)|2(1-2q)|}{D^2}
 \le \frac{2}{1-u}.
\]
For the positive quadrature weights, the unnormalized contribution of
\(\sum_i b_iw(u_i)/(1-u_i)\) from any dyadic interval of length
\(\ell\) is at most \(\ell/\ell=1\), since \(w\le1\) and \(1-u_i\ge\ell\).
Normalization by \(W\ge1/4\) proves
\(\sum_i\omega_i/(1-u_i)\le4K\) and hence \(|G'_K|\le8K\).

Define the perspective \(F(a,b)=(a+b)G_K(b/(a+b))\) for
\(a+b>0\), with \(F(0,0)=0\). Its two partial derivatives are
\(G_K(q)-qG'_K(q)\) and \(G_K(q)+(1-q)G'_K(q)\).
Each has absolute value at most \(1/2+8K\).
Apply the line-segment fundamental theorem of calculus on the positive-mass
part of the segment, and use continuity at the zero parent
(\(|F(a,b)|\le(a+b)/2\)). Summing over the disjoint child groups gives the
global single-layer bound
\[
 |\theta_r(p)-\theta_r(p')|
 \le (1+16K_r)\operatorname{TV}(p,p').
\]
Here TV is half the \(\ell_1\) distance of the original finite laws.
This contrasts with the previously proved failure of a mass-independent
additive conditional bound: the rare parent's selection weight is now
included explicitly. It is not a uniform-in-\(K\) bound.

## 3. Uniform-in-time robustness from the finite-prefix work budget

Wang, *The Approximation Complexity of Minimum-Entropy and Concave-Cost
Couplings*, [arXiv:2612.12535v1](https://arxiv.org/html/2612.12535v1),
Section 2 and Section 1.3, studies common sources for supplied marginals.
The preprint was submitted 8 December 2026 at 06:12:28 UTC, so it is
outside the rolling 48-hour submission window at this review. Its
common-source idea motivates the following different, elementary coupling
bound; neither its algorithm nor its hardness results are assumed here.

**Proposition.** Let a fixed finite BOS machine have absorbing output
states and the finite ordinary-time work identity
\(\sum_{j<t}u_j(p)\le T(p)\), where \(u_j(p)\) is its active probability.
For two input laws \(p,p'\), denote the law of its actual state at ordinary
time \(t\) by \(\mu_t(p),\mu_t(p')\). Then
\[
 \operatorname{TV}(\mu_t(p),\mu_t(p'))
 \le \min\{1,\operatorname{TV}(p,p')\min(t,T(p),T(p'))\}.
\]
The same bound with \(t\) omitted holds for limiting terminal laws whenever
both absorption tails vanish. It also bounds any fixed decoder's law.

**Proof.** Let \(v=\operatorname{TV}(p,p')\). Form a finite joint input law
with diagonal weights \(\min(p_x,p'_x)\), and pair the remaining masses
using their product divided by \(v\) when \(v>0\); their supports are
disjoint. When \(v=0\) the diagonal law suffices. The resulting marginals
are exactly \(p,p'\), and disagreement has mass \(v\).
At each finite ordinary step use this joint input law, independently of
the past. For equal states and equal letters use the same private
randomized row outcome; otherwise any coupling of the two proper rows
suffices. Track a Boolean flag for the first input disagreement while
both machines are still equal, active, and no earlier such disagreement
occurred. Until this flag becomes true the states are equal (common
absorbing states remain equal regardless of later inputs).
The increment in flag probability at step \(j+1\) is at most
\(v u_j(p)\), and also at most \(v u_j(p')\), by the marginals and the
conditional joint input law. Finite telescoping thus bounds the
probability of unequal states by both
\(v\sum_{j<t}u_j(p)\) and \(v\sum_{j<t}u_j(p')\), and by \(tv\).
For any event, disagreement of its two indicators implies unequal
states, proving the total variation bound on the finite carrier. Pass to
the finite-dimensional terminal limit using the vanishing active
probabilities. The flag is a proof device, not a stored state in the
estimator.

For the race/quadrature construction this gives a single constant \(T_*\)
independent of the horizon and law. It is a statement about stability of
output laws, not an assertion that the entropy targets are equal or
that arbitrary dependent inputs obey the iid risk theorem. A second,
optional terminal comparison follows by coupling the finite ideal bit
products: the TV of the two terminal laws is at most
\(\min(1,\sum_r N_r(1+16K_r)\operatorname{TV}(p,p'))\), independently
of rare-parent conditional waiting times. This uses the already proved
finite-prefix identification, not any independence assumption about
unobserved durations.
