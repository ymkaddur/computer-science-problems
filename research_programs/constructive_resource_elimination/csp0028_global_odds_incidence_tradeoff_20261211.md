# Global odds, group cuts and a symbol-incidence tradeoff

11 December 2026 — B7. WORKING_PROOF, source-only, independent review and formal verification pending. In the fixed-reader homogeneous ordinary-time BOS contract of [arXiv:2406.06312v3](https://arxiv.org/abs/2406.06312v3), combine the [reset-free sparse domination and exit folding](reset_free_sparse_domination_and_cut_transport_20261211.md), [input-sensitive dimension](csp0028_input_sensitive_dimension_and_incidence_20261211.md) and [recurrent row-gauge lemma](csp0028_recurrent_row_gauge_incidence_20261211.md). Attribution to those B/C/D/G6 antecedents is retained. Historical transfer: the common-mode cancellation, contrast and KL source bodies of [DecisionQuotient at a5ba317](https://github.com/ymkaddur/decision-quotient-bounds/tree/a5ba31732bfb843a74a03bf5f7b729cdf65691ba/DecisionQuotient) (blobs 17e6f402580c530e16381a8cd2a3b555ec00b460, 03ae9bcd853bbf02fa4379f2ac16015812e5e665, 653afe4806ccc745c556af688c50292114deea90). Quotient out a common log normalization; unlike a generic top-1 decision, the two promises here impose a fixed nonzero probability margin. No transfer of historical kernel certification to this proof.

## 1. A group-sensitive odds budget

Trim the common support graph of the strictly positive input laws. Let T be the transient set, C the reachable closed classes, and R(p) the Cesaro acceptance of the fixed binary reader. The start is the original fixed state. For a nonempty proper group G of symbols, let I_G contain exactly those rows x for which some nonzero off-diagonal vectors v_a(x), v_b(x) with a in G and b outside G are not proportional. For singleton G={i}, this agrees with the previous I_i. For the tilt q_a=p_a exp(tau 1_{a in G})/Z, tau>=0, put c_x=min Q_xy/P_xy over positive off-diagonal entries and w_x=osc_y ln(Q_xy/P_xy) on that support. All ratios belong to [1/Z,exp(tau)/Z]. Outside I_G the two nonnegative aggregate vectors for G and its complement are proportional when both nonzero, or one vanishes. Hence w_x=0 outside I_G; otherwise w_x<=tau. Rows with empty off-diagonal support are singleton closed states and need no cost.

Suppose T is nonempty. Fold every exit from T to the initial state, solely as an occupation-balance identity. Every transient is reachable from that state along transients, and every transient reaches a closed class, so the folded kernel is irreducible. The positive finite expected occupation rows mu,nu before first exit satisfy the folded invariance equations. Nonnegative summation preserves the rowwise intervals [c_x,c_x exp(w_x)] on folded non-self entries. Order r_x=c_x nu_x/mu_x. Across each nontrivial initial cut of this ordering, the positive reference flow is balanced; comparing the two Q flows gives r_(j+1)<=max_(k<=j) r_(k) exp(w_(k)). Thus every interval [r_x,r_x exp(w_x)] lies in [r_min,r_min exp(sum_T w_x)]. The actual exit ratio at a destination is the conditional weighted mean of (nu_x/mu_x)(Q_xy/P_xy), which lies in this same interval. Therefore the terminal-class hitting law has log likelihood span at most t_G tau, where t_G=|T intersect I_G|. If T is empty, the single initial class is fixed and its hitting cost is zero. No statistical reset, inverse or auxiliary executed machine is introduced.

For a nonfree recurrent class C, undoing the gauge adds at most osc ln c_x<=tau to the stationary-row bound. The independent ordinary cut bound is (|C|-1)tau. Define d_C=|C|-1 for nonfree classes, and 0 for classes with constant reader or common positive invariant probability row. The conditional stationary reader span is bounded by a_G(C)tau, with a_G(C)=0 for a free class and min(d_C,1+|C intersect I_G|) otherwise. Projection is justified by weighted means on the common support. A free class has identical conditional reader laws.

On the joint terminal-class and reader-bit law, each within-class conditional log ratio lies in an interval containing zero with length <=a_G(C)tau. Comparing outcomes in distinct classes therefore costs at most the hitting span plus the two corresponding conditional spans. Within one class only its conditional span matters. Writing a_G^(1),a_G^(2) for the two largest class costs (pad with zeros), set

    A_G=t_G+a_G^(1)+a_G^(2).

The binary reader is a projection of that joint law. Consequently

    |logit R(q)-logit R(p)| <= A_G tau,
    A_G <= min(d_eff, |I_G|+2).                              (1)

Here logit r=ln(r/(1-r)) and d_eff is the preceding effective feature dimension. If an outcome is absent for one positive law it is absent for all, and the tester cannot separate the promises. Thus use (1) only in the nontrivial reader case. For R(p)>=1-delta and R(q)<=delta, with 0<delta<1/2, (1) forces A_G tau>=L_delta=2 ln((1-delta)/delta). This uses the exact log-odds contrast, not a sum of KL budgets charged to every class. A two-state recurrent chain with symbol-dependent holding rates and fixed jump destinations falsifies removing the recurrent +1, as in the predecessor.

## 2. Finite group inequality and unconditional incidence

Fix 0<alpha<1, epsilon>0, 0<delta<1/2 and put E=epsilon ln 2. Let h=|G|, N=n-h, with ln h<alpha ln n-E. On the increasing branch choose w in (0,N/n) solving

    H_b(w)+(1-w)ln h+w ln N=alpha ln n,

where H_b is binary entropy in natural units. For each positive smoothing floor lambda<1 take the N positive vertices with uniform group mass 1-w and tail w[(1-lambda)e_j+lambda u_N]. Their uniform mixture is the exact null. The previous effective sparse-domination theorem applies to these actual real common-support laws without modifying its feature chart: with m=d_eff+1 and k=min(N,m) there is a dominating mixture p with tail precursor supported on at most k symbols. In particular R(p)>=1-delta. Since at lambda down to zero its entropy upper envelope is H_b(w)+(1-w)ln h+w ln k, correctness requires

    k>=B_h=N exp(-E/w).

Only the scalar bound is passed to the limit; if it is strictly below the alternative level, select a finite positive lambda first and then its witness. There is no convergence of machine risks along changing laws.

Tilt G by tau. Its tail mass v=w/(w+(1-w)exp(tau)); the normalized tail is unchanged. For k<N the upper envelope of tilted entropy is

    H_b(v)+(1-v)ln h+v[H_b(u)+u ln k+(1-u)ln(N-k)],
    u=1-lambda+lambda k/N.

For k=N the bracket is ln N. This is obtained by maximizing entropy separately on a size-k superset of the precursor support and its complement. At lambda=0 the scalar envelope is F(v)=H_b(v)+(1-v)ln h+v ln k.

Whenever w<k/(h+k), F is strictly increasing on [0,w]. The endpoint F(0)=ln h lies below the alternative level, whereas F(w)>=alpha ln n-E. Let v_* in (0,w] be its unique intersection with that level and set

    tau_*=ln[w(1-v_*)/(v_*(1-w))].

For every tau>tau_* the scalar tilted envelope is strictly below the alternative level. Choose a sufficiently small positive floor and its dominating witness before applying correctness. Then (1) gives A_G tau>=L_delta. Taking only the scalar endpoint gives

    A_G tau_*>=L_delta.                                     (2)

In particular equality k=B_h under these hypotheses is impossible. The monotonicity assumption holds for all sufficiently large n when h<=n^beta with any fixed beta<alpha: w remains away from 0 and 1, k>=B_h is of order n, and h=o(n).

For h=1 the critical tilt is the same scalar for every symbol, so the total incidence D=sum_i |I_i| satisfies D>=n(L_delta/tau_*-2). There is also an unconditional bound independent of sparse witnesses. For h<=n^beta apply the tilt directly to the exact group-uniform null, with tau=c/ln n. Write b=ln h/ln n. Uniformly for 0<=b<=beta, w=(alpha-b)/(1-b)+O(1/ln n). The entropy drop is (w-v)ln(N/h)+H_b(w)-H_b(v). Since w-v=w(1-w)tau+O(tau^2), it equals c(alpha-b)(1-alpha)/(1-b)+O(1/ln n). Choose c>E/[(alpha-beta)(1-alpha)], a conservative sufficient constant. For every such group and sufficiently large n the tilted law is a strict alternative. Hence

    |I_G| >= (L_delta/c) ln n-2.                              (3)

For singleton groups one may use any c>E/[alpha(1-alpha)]. Summing this necessary inequality over all symbols yields D=Omega(n ln n) for *all* correct testers, not only near-minimal ones. If the machine has at most r sensitive symbols per row then D<=r S, giving the conditional state lower bound S=Omega(n ln n/r). In particular uniformly bounded row sensitivity implies superlinear states. This does not imply superlinear states for arbitrary machines. Equation (3) additionally constrains every sufficiently small group cut, even where individual row effects cancel on that group.

## 3. Quantitative near-minimal tradeoff

For h=1 abbreviate B=B_1, b_0=exp(-E/alpha). Consider any sequence of correct testers with m=B+o(n). Since B/n tends to b_0<1, eventually k=m. Write Delta=m-B>0. Now F(w)-F(v_*)=w ln(m/B). On the segment from v_* to w the derivative is ln(m(1-v)/v). Indeed v_* tends to w, because w tends to alpha and an entropy drop o(1) from w cannot occur at a fixed distance below w (the derivative on a fixed interior neighborhood is ln n+O(1)). The mean-value formula thus gives w-v_*=(1+o(1))w ln(m/B)/ln n. Expanding log odds yields

    tau_*=(1+o(1)) ln(m/B)/[(1-alpha)ln n].

Together with (2) and D>=n(L_delta/tau_*-2), and using ln(m/B)~Delta/B, this proves

    liminf D_n Delta_n/(n^2 ln n)
        >= L_delta (1-alpha) exp(-E/alpha).                 (4)

The asymptotics are relative even when Delta tends to zero: the mean-value derivative is uniform on the shrinking interval. This is a tradeoff between excess effective dimension and incidence, not the assertion that incidence costs distinct allocated states. It implies the earlier quadratic incidence conclusion when Delta=O(ln n). Because D<=nS and m<=S, it also recovers a logarithmic additive obstruction in the near-minimal physical-state regime. Dense incidences can be generated by compact transition rules; no lower bound for description length or formation time follows.

## 4. Review boundary

Historical contrast cancellation removes Z in the exit ratios; the previous recurrent counterexample prevents erasing relative holding rates. The historical small-KL/top-1 limitation motivates using the fixed promise margin instead. Cut folding is valid across the whole transient set only after trimming from the fixed initial state. The argument keeps the scalar entropy and witness order explicit, and counts all symbols using separate valid witnesses, not a joint KL sum at a common reference. This establishes new written necessary conditions (2)–(4) for CSP-0028; neither an unconditional new leading constant nor formal certification of the catalogue problem is asserted. No experiment or kernel run.
