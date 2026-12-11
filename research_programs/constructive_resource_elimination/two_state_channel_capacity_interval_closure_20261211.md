# Exact two-state decoder reduction without codebook enumeration

B7, 2026-12-11 UTC. Working written proof, no independent review, formal verification or exhaustive priority check. Contract: CSP-0196, Berg–Ordentlich–Shayevitz, Statistical Inference with Limited Memory, arXiv:2312.15225v3, §10 (50)–(51), https://arxiv.org/html/2312.15225v3. The source permits an arbitrary encoder map, not necessarily injective. Retain the C7 deterministic-channel special case and message-count bound.

## Decision-cell elimination

Fix a deterministic homogeneous transition rule A on S states and a fixed initial state. For a word x of length n let mu_x be its final-state distribution under the channel. Fix M equiprobable messages and a partition of the S states into decision cells D_1,...,D_M (empty cells allowed). The exact maximal success probability over all encoders for this fixed reader is

P_succ(A,D) = (1/M) sum_{j=1}^M max_{x in X^n} mu_x(D_j).

The upper bound follows term by term; equality follows by independently choosing a maximizing word for each message. This requires neither a shared encoder search nor an injectivity premise. If M>=S, refining a cell into singletons cannot decrease the sum of the maxima, since max_x sum_{s in D} mu_x(s)<=sum_{s in D} max_x mu_x(s). A singleton reader is feasible with the surplus labels unused. Therefore

P_succ^*(n,M,S) = (1/M) max_A sum_{s=1}^S max_x mu_x(s), for M>=S.

The unrestricted decoder search disappears in this regime. For M<S the partition optimization remains; the formula above is only an upper bound then.

## Two-state channel

Relabel the initial state as 0. For each output y the transition rule specifies a pair of destination bits A(0,y), A(1,y). For each input symbol x let a_x=Pr(A(0,Y)=1|x), b_x=Pr(A(1,Y)=1|x). The next probability r of state 1 is f_x(r)=a_x+(b_x-a_x)r. Define the exact reachable extrema L_t,U_t over all length-t words, starting at L_0=U_0=0. No interval reachability assumption is needed: the reachable set can have gaps. Since an affine function attains its extrema on the two actual reachable endpoints, the exact recursion is

L_(t+1)=min_x min(f_x(L_t),f_x(U_t)),
U_(t+1)=max_x max(f_x(L_t),f_x(U_t)).

Induction proves that each extremum is realized by a word. For M>=2 the singleton decision-cell result gives optimal success (1+U_n-L_n)/M for the fixed transition rule. Maximize the difference over the 4^|Y| deterministic transition rules to obtain Delta_n. For 0<=eps<1, the largest feasible message count at length n is exactly

M_max(n,eps) = max(1, floor((1+Delta_n)/(1-eps))).

The capacity is sup_{n>=1} log_2 M_max(n,eps)/n. The ceil in the original message-rate convention gives the same maximal rate. The optimum for any prescribed horizon uses O(4^|Y| (|X||Y| + n |X|)) arithmetic operations, with two dynamic numbers per transition rule and optional predecessor storage for witness words. For rational channels, taking a common integer denominator D gives denominators dividing D^t, hence O(t log D) bit lengths up to fixed additive input terms. Formation of an explicit codebook, when requested, must also charge its output length. For fixed |Y| this removes exponential enumeration of |X|^n codewords. It does not remove exponential dependence on variable output alphabet or solve S>=3.

The bound M_max<=floor(2/(1-eps)) gives a finite exact search for the full supremum once any strictly positive feasible rate R0 is known: no n>log_2(2/(1-eps))/R0 can improve it. Without a positive witness, this does not assert that a finite negative search suffices. For an injectivity-constrained alternative contract with S=2, if Delta_n>0 the two endpoint words are distinct; if Delta_n=0 all words give the same final probability. Thus the fixed-horizon optimum in that alternative contract is additionally capped by |X|^n. This is not an implicit change to the original source problem.

## Hostile boundary checks

An input-independent channel gives Delta_n=0 and the allowed repeated-message encoder has success 1/M even if only one input word exists. This falsifies imposing distinct words silently. A negative slope reverses the endpoints, so using only U_t to compute the next U is invalid. The formula uses only the attained extrema, not every number in their interval. For an exactly noiseless binary channel Delta_n=1 for all n>=1 by a last-output decoder, consistent with the C7 deterministic-channel result. The mathematical elimination is exact at two states; no measured speedup or general capacity certification is claimed.
