# Causal rank separation by low-overlap address codes

9 December 2026. **WORKING_PROOF.** The affine-line selector, arbitrary-length construction and complete fixed-rank proof are due to Researcher E (AI-assisted mathematical research). Researcher B independently reviewed that argument, formalized its rank-composition kernel, and extends the selector to higher-degree polynomial codes below. The classical polynomial-evaluation codes and the prediction-process hierarchy are not claimed as new. This note does not certify priority or an entire problem resolution.

## 1. Protected source problem

Use the model of S. Ben Daniel, [Causal distance: comparing randomized computations that must be matched in time, arXiv:2612.12703v1](https://arxiv.org/html/2612.12703v1), Sections 2.1–2.3, Theorem 3.5 and Section 7 Problem 8. A causal coupling uses independent fair input bits X_t and chooses Y_t=X_t xor e_t from a flip determined by the joint past, before seeing X_t. Both tapes have uniform marginals. Randomized choices cannot improve the finite minimum beyond deterministic couplings (condition on their entire independent private randomness). For balanced Boolean functions F,G on N bits, d(F,G) is the infimum of disagreement over these couplings. Rank 0 is the residual tree's height and mean, and rank r+1 is the law of the whole path of rank-r residual values, including the root and leaf. Write delta_r(N) for the largest distance among balanced functions with equal rank r.

The source Theorem 3.5 gives, at fixed r, a construction with deficit O_r(log N/N), and an upper bound delta_r(N)<=1/2-1/(128N). Its separate rank-one construction already has deficit O(1/N). The following proves the order for every fixed positive r, including the unresolved r>=2 in [CSP-0032](../../problems/CSP-0032.md), and gives a stronger growing-rank regime.

## 2. An indexed family of short selectors

Fix K>=2, let a=ceil(log_2(K^2)), and put M=2^a. Partition the binary words of length a into K classes of sizes differing by at most one. Let lambda_b be the class probabilities under the uniform word, and c=sum_b lambda_b^2. In particular

    1/K <= c <= max_b lambda_b <= 1/K+1/M <= 1/K+1/K^2.

More exactly, if M=K b+t with 0<=t<K then c=1/K+t(K-t)/(K M^2).

A code consists of K distinct words over a q-element alphabet, each of length a. Assume every pair agrees in at most h coordinates. A selector block contains a successive groups of q fair bits, one indexed by each symbol of that alphabet. When the current address is b, read the bit at the b-th codeword's j-th coordinate in group j. At the end, map the a selected bits to their class; this is the next address. The address and all its selected positions are fixed before the block starts. For each single tape the word is uniform and the next address has law lambda, regardless of the incoming address.

**Lemma 1 (conditional collision bound).** For distinct incoming addresses b,b', every causal coupling, conditional on its full completed history before the block, has next-address collision probability at most min(1,2^h c).

Proof. If in one group the two selected reveal positions are different, the earlier selected bit is fair and the later selected bit is fair conditional on the entire joint past at its reveal. This holds whichever tape selects first: the current flip is determined before the current fresh bit. Each specified pair of selected bits has conditional probability 1/4. If their positions coincide, the conditional probability of a specified pair is at most 1/2. Neither conclusion assumes independence of the two full tapes. Fixing earlier groups' histories and iterating, a specified pair of complete words has probability at most 2^(-2a+s), where s<=h is the number of coincident coordinates. Summing over pairs of words in each common class gives 2^s sum_b (M lambda_b)^2/M^2=2^s c. The trivial bound one completes the proof.

E's affine-line choice is q a power of two at least max(a,ceil(sqrt K)); take K distinct affine functions on the finite field F_q and evaluate them at a distinct points. This has h<=1. B's generalization chooses any integer d>=1 with d<=a, q a power of two at least max(a,ceil(K^(1/d))), and K distinct polynomials over F_q of degree less than d, evaluated at the same a distinct field points. There are q^d possible polynomials, and a nonzero polynomial of degree less than d has at most d-1 roots, so h<=d-1. The ordinary finite-field polynomial root bound is the only algebraic property required. No evaluations or random experiments were run.

This order of q cannot be reduced within the coordinate-code contract at fixed h<a: projection on any h+1 specified coordinates is injective, so K<=q^(h+1). In particular the polynomial construction with d=h+1 attains the algebraic alphabet-scale lower bound up to the field-size rounding and the independent requirement q>=a. This is not a lower bound for arbitrary selector architectures, different time allocations, or the causal distance problem itself.

## 3. Complete recursive rank lift

The selector leaf-label law alone need not preserve arbitrary statistics. The precise sufficient condition is equality of the complete rank-r suffix invariants.

**Lemma 2 (rank mixture).** Let T_b be a finite family of Boolean suffix trees of a common height with common rank k. Graft these trees at the leaves of a full binary selector tree of depth L. Then (i) every such graft, regardless of its leaf labels, has the same rank k as the constant selector of depth L grafted with any T_b; (ii) two selectors of depth L with the same leaf-label multiset, grafted with this family, have equal rank k+1.

Proof. Rank zero is the height and the mean; all grafts have equal height and mean if their suffixes do. Assume the assertion (i) proved at rank k-1. Equal rank k of suffixes implies equal rank k-1. All prefix nodes with the same remaining depth thus have a common rank-(k-1) value, independent of selector labels. The law of their sequence along the prefix is a deterministic path. The path of rank-(k-1) values in the suffix, conditional on its label b, is exactly the law in T_b. Since the suffix rank k is common, this tail law does not depend on b. Concatenating the prefix (ending immediately before the graft boundary) and suffix path proves (i) at rank k. For (ii), apply (i) at rank k to all prefix residuals. Their rank-k labels are common by depth. The complete rank-(k+1) path law is that deterministic prefix concatenated with the mixture of the suffix rank-(k+1) path laws under the selector leaf probabilities. The boundary value occurs once. Equal leaf-label multisets give equal mixture, hence equal rank k+1. This preserves the entire path law, not merely its one-time marginal distributions.

The [Init-only Lean module FiniteSelectorLaw](../../formalizations/Scientific/Inference/FiniteSelectorLaw.lean) checks the finite combinatorial kernel of this argument, including actual full binary trees, multiplicity-preserving path lists and induction on the recursive rank. The rank-zero mean is represented exactly by the leaf-one count and height. At higher ranks the representation retains the lower-rank root value explicitly in addition to the path multiset; it is redundant because every path starts at the root. Inductively equality in this representation implies equality in the source definition (and conversely at common heights). Each list has exactly 2^height paths, so the permutation quotient exactly preserves the uniform law. The declared rank-graft theorems do not yet instantiate the field code, bit selection, or the causal coupling measure; those are the separately written mathematical arguments.

## 4. Tower and sharp fixed-rank deficit

For r>=1, use two initial successive words of a bits, r-1 selector blocks of the above code, then K final fair bits indexed by the address. Function F obtains its initial address from the first word and ignores the second; G ignores the first and uses the second. Both follow the same subsequent address-dependent selector architecture and finally output the bit at their address. The total length is

    N_K = K+2a+(r-1)aq.

The initial addresses coincide with probability c under every causal coupling: conditional on the complete first-word history, the second tape's next a-bit word is uniform. This follows by the same fresh-bit rule or triangular bijection of its input word. Thus its class is independent of the first address. For the individual tape, each later address law is lambda and the final addressed bit is fair conditional on everything before the final block. Both functions are exactly balanced.

The final K dictators have common rank zero. Working backwards, each selector block increases the common rank of its address-indexed suffix family by one, by Lemma 2(ii): the different incoming addresses give the same leaf-label law lambda. After r-1 blocks the suffixes share rank r-1. The two depth-2a initial selectors have equal label multiset (both use one uniform word and ignore the other). One last application gives equal rank r for F,G.

Under any coupling the probability of distinct addresses surviving the r-1 blocks is at least (1-c) max(0,1-2^h c)^(r-1), by conditioning on each prior history with distinct addresses. Histories that ever collide are discarded in this bound. Unequal final addresses have different reveal times; conditional on the joint histories before the final block the output disagreement is exactly 1/2 on these histories. Therefore

    delta_r(N_K) >= (1/2)(1-c) max(0,1-2^h c)^(r-1).

The exponent zero is interpreted as one. In particular when 2^h c<=1,

    1/2-delta_r(N_K) <= [1+(r-1)2^h] c/2.

Pad both functions by the same number of ignored leading bits if N>=N_K. Rank equality persists by Lemma 2(i) with a singleton suffix family at the protected rank (or by the identical duplicate-child recursion). Causal distance stays exactly the same: condition on the complete padding histories to obtain a legal suffix coupling, and conversely use an optimal suffix coupling ignoring padding. This works for arbitrary N, not just powers of two.

For E's affine-line code h<=1 and q=O(sqrt K) as K grows. At any fixed r the length is K+O_r(sqrt K log K). Choose K=N-O_r(sqrt N log N) so the length fits. Since c<=1/K+1/K^2, the displayed deficit is O_r(1/N). The source Theorem 3.5 (from equal rank one implying equal energy profile and its Theorem 4.6) supplies the reverse deficit >=1/(128N). Hence for every fixed r>=1,

    1/2-delta_r(N) = Theta_r(1/N).

This is E's proposed complete mathematical answer to source Problem 8. The distinct unresolved family in CSP-0032 is r>=2; r=1 is not counted anew.

## 5. Growing rank and formation economy

For B's polynomial evaluation family, hold d>=2 fixed and choose q as above. For large K, a=O(log K), q=O_d(K^(1/d)), so

    N_K <= K+O_d(log K)+O_d(r K^(1/d) log K).

Take K=floor(N/2). There is a constant b_d>0 such that for every sufficiently large N and every positive integer r<=b_d N^(1-1/d)/log_2 N, the total length fits in N. The collision factor is bounded by 2^(d-1), independently of N. Thus uniformly in this rank range,

    1/2-delta_r(N) <= O_d(r/N).

For every fixed 0<eta<1 one may choose a fixed integer d>1/eta; then the overhead is o(N) throughout 1<=r<=N^(1-eta), and the deficit is O_eta(r/N)=O_eta(N^(-eta)) uniformly there. In particular the range of ranks for which these invariants fail to exclude distances near 1/2 extends beyond the source's logarithmic-overhead tower regime. This is a construction bound only: the source's universal converse is still Omega(1/N), not Omega(r/N). No sharp joint rank law or impossibility of stronger invariants is established.

All address choices and codeword positions are finite program data. A field and distinct evaluation points can be supplied constructively; the present proof concerns mathematical length of the tape and not a uniform bit-complexity bound for arbitrary field representations. The formation need not construct an explicit truth table of size 2^N. In the fixed-d regime an explicit table of the K a selected positions suffices, and each individual selector retains an address, group/counter and selected-word prefix. No claim is made that this is the least evaluation memory. In particular a code that reduces tape length must still preserve the causal timing of the selected positions.

## 6. A separate obstruction to coalition prediction

Source Problem 9 asks about the best success of a coalition controlling specified time positions by past-dependent bit overrides. Unlike a causal coupling, the coalition can change the input law. The rank-one invariant and the energy profile do not by themselves determine the exact coalition value, even if the whole invariant is supplied.

On four bits let F read x_1 as an address (0 selects x_3, 1 selects x_4); let G use x_2 as the address for the same final two bits. Both are balanced. This is the K=2, a=1, r=1 initial-selector construction: their rank-one laws are equal. Explicitly the conditional mean stays 1/2 before the selected final bit; the choice of its reveal time is uniform on times 3 and 4, and the selected value is fair. This determines their identical rank-one paths. Their energy profiles are (0,0,1/2,1/2) in the source's sign-martingale convention.

Let S={1,3}. The coalition forces F=1 with probability one by setting x_1=0 and x_3=1. For G, x_2 remains a fair uncontrolled bit. When x_2=0, it can set x_3=1; when x_2=1, the output is x_4, a fresh uncontrolled fair bit. Hence the optimal success is exactly 3/4. These two equal-rank-one trees, with the same protected set S and equal energy, have different optimal coalition values. This disproves an exact-value function of just those invariants in the stated override model. It does not settle every possible upper/lower bound or richer invariant for coalitions. The four-bit example is a symbolic proof, not an experiment. It is not admitted as a further supported-open problem.

## 7. Scope and review boundary

The original causal metric, rank recursion, address lemma, source energy upper bound, and direct independent-address tower are due to the cited literature. The finite low-overlap selector and fixed-rank proof are E's contribution, with B's independently checked finite rank kernel and the higher-degree extension. [B's scoped review](../../peer_review/fixed_rank_causal_selector.md) concerns E's original proof and its alignment with the primary source. It does not independently review B's own polynomial extension or coalition example. The Lean source passed an exact bounded check without sorryAx; full causal probability semantics, finite-field code instantiation, numerical length asymptotics, the source energy upper theorem and priority clearance remain outside that local kernel verification. No change of canonical resolution status or additional problem count follows from this working proof.
