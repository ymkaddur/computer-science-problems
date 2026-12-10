# A-CLAIM-0033 — Observable feedback and stable spectral quotient continuation

9 December 2026 CET. Working proof. Builds on A-CLAIM-0012, 0013 and 0030, and the distinction between identical exogenous inputs and endogenous continuation. Exact quotient invariance and maximal coupling are classical mechanisms; the quantitative feedback statements and counterexample below are proposed for review.

## 1. Exact elimination of hidden state under observable feedback

Let V be a finite-dimensional real vector space, let a finite menu of linear updates T_a:V->V be given, and let R:V->Y be a fixed linear reader. Let
    N=intersection_(all words w) ker(R T_w)
including the empty word. Then N is invariant under every T_a (append a at the start of the common word), and N subset ker R. The quotient Q=V/N carries all induced updates and the reader. Any deterministic controller that selects each next action from the history of protected reader values and previous actions, with common exogenous data, can be simulated exactly using only Q. For a randomized controller the same holds under common random choices conditional on those histories. Proof: equal quotient states give equal reads; equal controller data give equal actions; induced updates preserve equality. Induct. This requires neither reconstructing x nor retaining all past hidden states. If a controller needs an additional internal memory of the protected history, that memory is not supplied for free by the quotient.

Conversely, if the contract includes all open-loop finite common words, then any exact sufficient code must distinguish distinct quotient classes. A continuous Euclidean encoder on V needs at least dim Q coordinates by restriction to a linear complement and invariance of domain. If the contract restricts controllers to one fixed policy, this lower bound need not apply. If choices may depend on hidden information not determined by the protected histories, the induction fails: same quotient can select different actions. One cannot silently reuse the exogenous-input guarantee of a recurrence in an endogenous policy model.

In the split-semisimple commuting menu of 0030, Q is the direct sum of visible block reader images; the explicit state stores y_alpha=R x_alpha and scales each block by its known action eigenvalue. The exact all-word dimension formula and formation costs of 0030 are unchanged.

## 2. Uniform probabilistic feedback stability for clustered contractive spectra

Assume the orthogonal spectral blocks, real signatures and bound |lambda_(alpha,a)|<=rho<1 of 0030. Choose a representative in each cluster of joint signatures, with maximum coordinate deviation delta_alpha for each block. Let ||x_0||<=B and put
    K=B sqrt(sum_alpha delta_alpha^2 ||R|V_alpha||_op^2).
Use the clustered state y_C=sum_(alpha in C) R x_alpha and scalar representative updates. At time t, whenever the two systems have followed the same action word so far, their read discrepancy is at most K t rho^(t-1) for t>=1, and exactly zero at t=0. This is the product telescoping bound from 0030 before replacing its length factor by a uniform bound. Take 0<rho<1; the rho=0 case is trivial as all signatures agree.

Let a memoryless stochastic controller at each time t select actions according to a distribution pi_t(o), where o is the current protected read, with common bound
    TV(pi_t(o),pi_t(o'))<=L ||o-o'||.
It is enough that this holds on the pairs of possible current reads under common action histories. More general controllers may depend on common prior action histories; the bound then holds for each such history. If the policy uses previous read histories instead, an additional stability assumption is necessary, since those histories may differ even while all actions agree.

Construct the true and approximate controlled trajectories jointly using a maximal coupling of their action distributions when their actions have agreed so far. For each t>=1, conditional on any common action history, the probability of first disagreement at time t is at most L K t rho^(t-1) (and zero at t=0). Maximal coupling exists for finite action distributions: match their coordinatewise common mass and couple the disjoint residual distributions. By summing first-disagreement probabilities, for every H and also over the infinite horizon,
    Prob(ever disagree through H) <= min(1,L K sum_(t=1)^H t rho^(t-1))
                                  <= min(1,L K/(1-rho)^2).
For the infinite-horizon statement use increasing finite-horizon events; the finite action coupling recursively defines consistent joint laws. On the event of no disagreement, all read errors satisfy the deterministic common-word bound, hence are uniformly <=K/(1-rho). This is an existence of coupling and a trajectory comparison, not a claim that independently sampled policies agree. There is no forcing or additive noise here; new inputs could destroy decay and the summability argument.

For a deterministic policy, suppose at each true read along a common history the decision is constant on a ball of radius strictly greater than K t rho^(t-1) about that read. Then induction ensures exact action agreement and the same read-error bound. For selection by scores with Lipschitz constant L_s in the read, a strict top-score margin >2 L_s K t rho^(t-1) suffices. At t=0 equal reads give equal selections with common tie handling.

## 3. Sharp scope obstruction

Without a policy stability condition, no vanishing uniform feedback error follows merely from the spectral clustering error delta->0. For every 0<delta<1/4 take V=R^2, reader R(x)=x_1+x_2, initial x=(0,1), and the three known operators
    T_1=diag(1/4,1/4+delta),
    T_2=(1/2)I,
    T_3=0.
The joint signatures of the two one-dimensional blocks are distinct but delta-close, and all operators have norm <=1/2. Cluster them using the first signature, so the approximate initial state equals one. At the first step use action 1 in both systems. At the next step choose action 2 if the current read is >1/4+delta/2, otherwise action 3. The true system chooses action 2 and its next read is (1/4+delta)/2, while the approximate system chooses action 3 and its next read is zero. The error stays >=1/8 as delta tends to zero. The policy threshold here is chosen as part of each instance; no claim that every fixed continuous policy is unstable. This directly falsifies an unconditional transfer from same-word to feedback accuracy.

## 4. Mathematical cost and limitations

The exact quotient removes hidden-state reconstruction only for the specified protected reader and admissible menu. Count its formation (spectral basis or invariant annihilator, projected input), representation of block reader images, policy memory, action selection, update and readout. The clustered state reduces the number of distinct spectral updates, but computing clusters and verifying policy contrast or margins are separate costs. No neural speed or training claim follows. Reader error bounds and decision margins address different guarantees.

The exact quotient removes reconstruction under the specified reader/feedback contract, whereas clustered feedback is conditional. The discontinuous-policy counterexample blocks its unrestricted extension. Independent review of the coupling constants and policy assumptions is pending. Classical antecedents: observability quotient theory, product telescoping and maximal coupling. Global priority not certified.
