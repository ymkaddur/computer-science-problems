# Exact multistage causal-selector reader and a failure of all-copy optimality

10 December 2026. Written mathematical research note, AI-assisted under human research direction. Independent review, priority and formal verification pending; no computation or experiment performed.

## 1. Protected model and previous result

The online copy/flip coupling model and recursive prediction ranks are from S. Ben Daniel, [arXiv:2612.12703v1](https://arxiv.org/abs/2612.12703v1). The coupling chooses a flip bit before the next fresh fair bit, based on the joint past. The two tape marginals must both be uniform. The earlier [causal-rank selector construction](constructive_resource_elimination/causal_rank_selector_codes.md) uses successive address selectors to obtain large causal separation while preserving the recursive rank. The [one-intermediate-stage exact formula](causal_forest_gaussian_transfer_20261210.md) evaluates the optimal distance for a bijective a-bit address on K=2^a labels through one intermediate selector, using an exponential Hamming-distance moment. In that case copying every bit is optimal. We now extend the exact reader to arbitrarily many such stages and give a counterexample to extending all-copy optimality.

Fix a>=1, K=2^a, and L>=1. Identify addresses with all a-bit words. The two functions first select their addresses from separate successive a-bit blocks, as in the earlier construction. Stage j, 1<=j<=L, uses a code table c^(j)_b of length a on an alphabet of size q_j. There are a successive groups of q_j fresh tape bits. Given the incoming address b, the next address is the word of bits selected from these groups at the positions specified by c^(j)_b. After the last stage, a final block of K fresh bits is read at the selected address. The total tape length is 2a+a sum_j q_j+K. Codewords need not be distinct. All selected positions in a stage are fixed by the incoming address before that stage starts.

Each selector sends its incoming address to a uniformly distributed a-bit word under either marginal. By the full prediction-path grafting lemma of the earlier construction, the final address-indexed dictators have common rank zero; each intermediate stage increases the common rank of its incoming-address family by one. The two initial selectors have equal address laws and equal depth, so the resulting pair has equal recursive rank L+1. This uses equality of the complete rank laws, not just of one-time moments.

## 2. Exact backward recurrence

For each pair of incoming addresses b,b', define the coincidence mask

    S_j(b,b')={i : c^(j)_b(i)=c^(j)_(b')(i)}.

Let V_(L+1)(b,b')=1 if b=b' and zero otherwise. For j=L,L-1,...,1 and any mask S subset [a], define a function G_{j,S}(p,p') for pairs of equal-length bit prefixes, beginning from

    G_{j,S}(p,p')=V_(j+1)(p,p')       if |p|=|p'|=a.

For prefixes of length i-1, use

    G_{j,S}(p,p') =
        max_{e in {0,1}} (G_{j,S}(p0,p'e)+G_{j,S}(p1,p'(1 xor e)))/2
                                                    if i in S,
        sum_{x,y in {0,1}} G_{j,S}(px,p'y)/4         if i not in S.

Put V_j(b,b')=G_{j,S_j(b,b')}(empty,empty).

**Theorem 1.** The exact optimal causal distance for the two functions is

    d(F,G) = (1/2) (1 - K^(-2) sum_(b,b') V_1(b,b')).           (1)

The recursion uses only the coincidence masks, not the actual positions or their relative order within any group.

*Proof.* The first addresses are independent and uniform under every causal coupling: the second word is read after the first word is complete and its fresh bits are conditionally fair even given the full first-block joint history. In a selector group with coinciding chosen positions, the two selected bits are a fair bit and its predictable copy/flip. Conditional on the entire history just before that position, only the choice of flip controls the relation. In a group with different chosen positions the first selected bit is fair conditional on previous groups and the second is fair conditional on all history up to its reveal. Consequently their joint law conditional on the previous groups is the uniform law on four pairs. This holds regardless of which tape reads first, and regardless of all choices of irrelevant flips.

At the end of the final selector, equal addresses permit perfect agreement by copying at their common read time. Unequal addresses give disagreement probability exactly 1/2: the later selected bit is fresh and conditionally fair given the earlier output. Therefore maximizing the probability of equal final addresses is equivalent to minimizing disagreement.

Induct backwards over stages and groups. Given any additional past history, the optimal conditional value at a full new-address pair is at most V_(j+1) by the stage induction. Within a group, when the chosen positions differ the uniform pair law forces the four-term average; when they coincide, even a choice of flip depending on extra intervening past has conditional value at most the maximum of the two indicated two-term averages. Thus G is an upper bound on the best conditional success even with unrestricted extra history. Conversely choose a maximizing flip whenever the positions coincide, using the known prefixes; when they differ, arbitrary flips realize the same uniform conditional pair law. Use the maximizing policy at subsequent groups and stages, and copy at a coinciding final read. This attains each displayed recurrence exactly. Averaging over the first uniform independent address pair proves (1). QED.

For L=1 the continuation payoff is equality of the two new addresses. At coinciding coordinates an equal pair is optimal; at each different coordinate agreement costs a factor 1/2 independently of the already matched prefix. Thus V_1(b,b')=2^(-d_H(c_b,c_b')), recovering the preceding exact formula. This is a regression proof, not an experiment.

## 3. A finite counterexample to all-copy optimality

Take a=2, K=4, L=2 and q_1=q_2=2, with coordinate positions labelled 0,1. For address (x,y) use the codewords

    c^(1)_(x,y) = (x,0),
    c^(2)_(x,y) = (x xor y, x xor y).

The total tape length is 16. The functions have equal recursive rank three by the preceding graft argument.

**Theorem 2.** Their causal distance is zero, while always copying gives disagreement probability 3/32.

*Proof.* In the first selector, the first selected bit of each tape is known by the end of its first group. The second group has a common selected position. Choose its flip equal to the XOR of those first selected bits. The two resulting addresses have identical parity, regardless of the initial addresses and the first group's selected bits. Therefore their second-stage codewords coincide, and copying throughout that stage makes the two final addresses equal. Copy at the final selected position, giving agreement with probability one.

Under always copying, the initial addresses have unequal first coordinates with probability 1/2. Precisely on that event the first selected positions of the first stage differ, and their selected bits differ with probability 1/2; otherwise those bits are equal. The second selected bits of that stage always agree because their positions coincide. Thus the two parities entering stage two differ with probability 1/4. If they differ, both second-stage groups have distinct chosen positions, so the probability of unequal final addresses is 1-1/4=3/4. If they agree, final addresses coincide. With unequal final addresses the output disagreement under copying is 1/2. Hence the overall disagreement is (1/4)(3/4)(1/2)=3/32. QED.

The construction is a falsifier of the proposed all-copy policy for multistage selectors, not a counterexample to the fixed-rank separation theorem: that theorem uses carefully chosen low-overlap codes and bounds every causal coupling. It also shows why the equality probability alone at the end of an intermediate stage is not a sufficient state variable. Here the policy may intentionally introduce unequal bits to preserve the downstream parity class, which is the relevant reader.

## 4. Resource accounting and remaining obligation

For a fixed mask, the prefix tree has at most (4^(a+1)-1)/3=O(K^2) nodes. The entire table can be evaluated backwards in O(K^2) rational arithmetic operations. A given stage has at most 2^a=K distinct masks, even if its alphabet q_j is much larger. Formation of all masks from the supplied code table uses O(K^2 a) coordinate comparisons per stage. Computing each needed mask once, storing only its root value and reusing a work array, gives O(L(K^3+K^2 a)) arithmetic operations and O(K^2+K) working entries, in addition to the code input and optional policy output. Every value is a dyadic rational: by induction a denominator 4^(a(L-j+1)) suffices for stage j, so bit length O(aL) suffices for values in [0,1]; the final average introduces at most K^2 additional dyadic denominator. This is a bound for the exact reader on explicitly supplied finite code tables, not a cost-free construction of optimal codes or a lower bound for arbitrary selector architectures. Recovering a full adaptive policy table or a general Boolean truth table has separate output cost.

The recurrence gives a rigorous way to reason about high-rank towers without equating independent marginal address laws with independent joint address laws. It is related to invariant-reader reductions: the full chosen positions and irrelevant tape history can be discarded for this particular optimal-control reader because their effect on the transition is proved to factor through the coincidence mask and prefixes. For a different reader or an architecture with positions depending on partially revealed bits within a stage, the proof need not hold.

The general joint-rank asymptotic in CSP-0032 and the classification in CSP-0060 are not resolved here. The next precise question is to use this recursion to identify a necessary and sufficient structural property of the continuation payoff under which copying remains optimal at every common position, and to bound the optimal value for explicit code families without forming a K-by-K table. The original prediction ranks and low-overlap construction retain their original attribution. No priority claim or independent certification is made.
