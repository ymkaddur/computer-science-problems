# Cyclic slot reflections and degree spread in all d-trees

11 December 2026. Working proof of a candidate resolution of Caro–Zarb Problem 35 and its stronger additive conjecture. Independent adversarial mathematical review and priority assessment are pending. No computation or formal verification was executed.

## 1. Statement

For a finite simple graph G and integer k>=0 define sp(G,k) to be the maximum number of vertices whose degrees lie in an interval of k+1 consecutive integers. For n>=d+1 and d>=1 let MD(n,d,k) be its minimum among maximal d-degenerate graphs on n vertices, and MT(n,d,k) its minimum among d-trees. A d-tree starts with K_d and repeatedly adds a new vertex adjacent to all vertices of an existing d-clique.

Caro and Zarb, [Spreads of degrees in maximal d-degenerate graphs, arXiv:2612.16300v1](https://arxiv.org/html/2612.16300v1), submitted 10 December 2026, Problem 35 and the paragraph following it, ask whether the two asymptotic minima always agree, and more strongly conjecture

    MT(n,d,k) <= MD(n,d,k)+O(d)

with an absolute constant for sufficiently large n. Their Theorem 31 treats k>=d-1 with additive 2d, and Corollary 32 covers all k for d<=4 and k=0 for all d. The remaining asymptotic cases in the source are d>=5 and 1<=k<=d-2.

**Theorem.** For every d>=1, k>=0 and n>=d+1,

    MD(n,d,k) <= MT(n,d,k) <= MD(n,d,k)+5d.                   (1)

More explicitly, put h=k+1, x=d/h, t=ceil(2x), and

    c=2(t-x)/(t(t+1)).

There is an explicitly constructed d-tree G on n vertices satisfying

    sp(G,k) <= c(n-d)+5d.                                    (2)

The common limiting density is c. The construction uses cyclic reflections, not a search for compatible periodic slot patterns. It applies without restriction on the relation between d and h. This is a uniform finite-order additive bound, rather than only a fixed-parameter limit. The source's better constant in its previously established regime is not superseded.

## 2. Two cyclic schedules

A slot is a position in a current d-clique. A cyclic schedule of period M for s slots consists of two distinct event positions per slot in Z/MZ, with all 2s positions distinct. At an event, its slot's holder will be replaced; an unused position is idle. On repeating the period, a slot has two consecutive holding durations equal to the two positive cyclic gaps between its event positions. Assign to each event the forward gap j to the next event of that slot, and to an idle position the level j=0.

**Odd period lemma.** For every integer s>=0 there is a schedule of s slots with period M=2s+1 in which each level j=0,...,2s occurs once per period.

Use the involution r(z)=-z on Z/(2s+1)Z. Its only fixed point is 0, which is idle, and its s unordered two-element orbits are the event-position pairs for the slots. At a nonfixed z, the forward gap is the least positive representative of -2z modulo M. Since 2 is invertible modulo M, as z ranges over the nonzero residues these gaps are precisely 1,...,M-1, each once. For s=0 the single position is idle.

**Paired even-period lemma.** For every integer s>=0 there are two schedules of the same even period M=2s+2, one with s slots, the other with s+1 slots, such that in their combined two periods each level j=0,...,2s+1 occurs exactly twice.

Use r_0(z)=-z and r_1(z)=1-z on Z/MZ, respectively. The first has exactly two fixed points (0 and M/2), the second none. Their nonfixed two-element orbits give s and s+1 slots. For every nonzero j the congruence r_e(z)-z=j modulo M, or 2z=e-j modulo M, has exactly two solutions for the unique e in {0,1} matching the parity of j, and none for the other. Because j is nonzero, these are nonfixed events. Both fixed points of r_0 are idle, giving the two level-zero occurrences. This includes the diametrically opposite gap j=M/2 and the case s=0.

No actual schedule is enumerated in either proof: the involutions give all pairs directly. Their level histograms are uniform on the stated ranges. In any individual schedule every positive level occurs at most twice in a period, and there are exactly two event positions per slot.

## 3. Combine residue classes to obtain the extremal distribution

Write d=h l+r, where l=floor(d/h) and 0<=r<h. Divide the integer construction times into their h residue classes modulo h. Allocate l+1 slots to r classes, and l slots to the other h-r classes, so the total is d. In each residue class the sequence of times is identified with an integer sequence in its own scaled time, one position per h original steps.

Pair as many classes of size l with classes of size l+1 as possible, using the paired even-period lemma in each pair. The unpaired classes all have the same size, and each uses the odd-period lemma for that size. The schedules are extended periodically in both time directions for defining nominal gaps; only positive construction times are actually used.

There is at most one scheduled event at every original time: it belongs to a unique residue class and that class has distinct event positions. Consecutive events for the same slot are separated by h times their positive scaled gap, so all nominal degree increments are multiples of h.

Let p_j be the average fraction of level j, averaging the individual period distributions equally across the h residue classes. The paired schedules together have a uniform distribution on 0,...,2l+1. The odd schedules are uniform on 0,...,2l or on 0,...,2l+2. Therefore:

- if r=0, p is uniform on 0,...,2l;
- if 0<2r<h, p is a mixture of uniforms on 0,...,2l and 0,...,2l+1;
- if 2r=h, p is uniform on 0,...,2l+1;
- if 2r>h, p is a mixture of uniforms on 0,...,2l+1 and 0,...,2l+2.

These are precisely distributions supported on levels 0,...,t for t=ceil(2d/h), with p_0=...=p_(t-1)=c and p_t=1-tc between 0 and c. To calculate c directly, the mean gap in one residue schedule equals its slot count: each pair contributes total gap M over a period of M positions, and idle contributes zero. The mean level over the h classes is thus d/h=x. Hence

    x = c t(t-1)/2 + t(1-tc)
      = t-c t(t+1)/2,

giving c=2(t-x)/(t(t+1)). In particular every level frequency is at most c. This works also when h>d, where l=0 and some residue classes have no slots.

This replaces the task of searching for disjoint change times with two elementary group involutions. The finite family of attainable histograms is not assumed to be arbitrary; only the required packed extremal histogram is asserted here.

## 4. Turn the schedules into a d-tree

Let L=n-d. Start with K_d, its d vertices the initial holders of the d slots. At each original time z=1,...,L add a new vertex x_z adjacent to all current holders. If the residue schedule declares an event at this time, replace its designated slot holder by x_z AFTER adding the d edges. Otherwise x_z never becomes a holder. The current holders always induce a d-clique, so this is a d-tree by definition.

Every newly added vertex begins with d earlier neighbors. An idle vertex has degree d. If x_z replaces a holder and the next replacement of that slot occurs at z+h j<=L, it has exactly h j forward neighbors, at steps z+1,...,z+h j inclusive. Its degree is d+h j. If that next replacement lies beyond L, the actual degree is truncated; there is at most one such last new holder per slot. Thus among the L new vertices the nominal assignment d+h j agrees with all actual degrees except at most d of them. The d initial holders are also exceptional. These are the only boundary corrections. This is the slot-duration mechanism of Caro–Zarb Lemma 30; the new ingredient is the general reflection schedule.

## 5. Uniform finite discrepancy and the bound

The number N_e of actual times in residue class e differs from L/h by at most one. For a periodic indicator with a occurrences per period M, its count on any consecutive N positions differs from (a/M)N by at most a: remove complete periods and compare the remaining count with its fractional expectation. This statement remains true for empty intervals and any phase.

Fix a positive level j. In a nonempty residue schedule it occurs at most twice per period, so its count differs from (L/h) times that residue's frequency by at most 3 (at most 2 for the incomplete period and at most 1 for the difference between N_e and L/h). Empty schedules have no positive events. The number of nonempty residue classes is at most d, since each has at least one slot. Therefore the nominal count of every positive level satisfies

    N_j <= L p_j+3d <= L c+3d.                                (3)

For level zero use the complementary count of all replacement events, rather than summing over potentially many idle classes when h is large. A nonempty class with s slots has exactly 2s events per period, so its total event count differs from (L/h) times its event frequency by at most 2s+1. Summing over the active classes yields error at most 2d+d=3d. Empty classes have no events. Since the total number of actual times is L, the level-zero count likewise satisfies (3). This handles h arbitrarily larger than d without an O(h) boundary error.

The nominal degrees d+h j are spaced by h=k+1; a window of k+1 consecutive integers contains at most one such degree. By (3), every such window contains at most Lc+3d nominal new vertices. Replacing the nominal values by the actual ones can add at most d vertices to a window; adding the initial holders adds at most d more. Thus sp(G,k)<=Lc+5d, proving (2).

To compare with the true minimum, any maximal d-degenerate graph has minimum degree at least d and exactly dn-d(d+1)/2 edges. Let s=sp(G,k), and let w_v=degree(v)-d>=0. Every interval [jh,(j+1)h-1] contains at most s of these increments. Hence for each j>=1 at least n-js increments are at least jh (a negative lower bound causes no problem). Therefore

    sum_v w_v >= h sum_{j=1}^t #{v:w_v>=jh}
              >= h[t n-s t(t+1)/2].

But sum_v w_v=dn-d(d+1). Rearranging gives

    s >= 2[n(th-d)+d(d+1)]/[h t(t+1)] >= c n.

This is the packed-degree lower bound, derived here from the elementary counting inequality (compare Caro–Zarb Theorem 1). In particular MD>=c n. Every d-tree is maximal d-degenerate, so MD<=MT; the constructed G gives MT<=c(n-d)+5d<=MD+5d. This proves (1) for all parameters and all finite orders. Dividing by n and fixing d,k gives the common limit c. QED.

## 6. Hand checks and falsifiers of weaker constructions

For (d,k)=(5,1) we have h=2 and two residue classes, with two and three slots. The common scaled period is 6. The reflection z->-z has event pairs {1,5},{2,4}, idle at 0,3. The reflection z->1-z has pairs {0,1},{2,5},{3,4}. Their combined gap list has two occurrences of every level 0,...,5. The corresponding degree levels 5,7,9,11,13,15 have limiting density 1/6 each, agreeing with the packed lower bound. No numerical graph or schedule search was performed.

For (d,k)=(5,2), h=3, the slot counts are 1,2,2. Pair the size-one class with a size-two class using the even period 4; use the odd period 5 in the other size-two class. The mixture weights are 2/3 and 1/3, giving p_0=p_1=p_2=p_3=7/30 and p_4=1/15. Its mean level is 5/3 as required, and the maximum frequency is the claimed 7/30.

The first example also exposes a pitfall: using the odd reflection on each residue independently when d/h is not integral need not attain the packed density. For d=5,h=2 that would mix uniforms on 0..4 and 0..6 rather than use the paired even period; its maximum frequency is 1/2*(1/5+1/7)=6/35>1/6. Thus simple averaging of integer-slot optimal patterns fails. The paired even reflections supply exactly the missing half-integer interpolation; they are not merely another schedule example.

The boundary proof must charge the final new holders and the initial clique. Claiming an exact finite packed degree sequence by cutting an infinite periodic schedule would be false: the terminal holder may have no forward neighbors at all. The bound explicitly permits the at most 2d such exceptional vertices. The exact finite value of MT (as opposed to its additive gap) is not determined by this theorem.

## 7. Formation, provenance and review

The construction can output the graph in O(nd) edge additions, which is the output-size order, with d current holder indices. The periodic schedule description uses O(d) pairs and at most O(d) active residues; a sparse dictionary of those residues avoids enumerating h empty classes. The residues can be assigned deterministically from the quotient/remainder d/h, and the orbit pairs of the reflections have explicit formulas. Each time step needs only its residue modulo h, the scaled period residue for that class, and a table lookup for the scheduled slot or idle. No integer factorization, enumeration of compatible words, nonlinear optimizer, or graph search is needed. The stored schedules have O(d) positions, since each nonempty class has period at most twice its number of slots plus two. Empty classes need no entry. Bit sizes are polynomial in log n+log d+log h. The O(nd) statement counts elementary edge-output operations; it is not an unqualified bit-time or measured performance claim.

The degree-window lower bound and slot-holder construction are credited to Caro–Zarb, arXiv:2612.16300v1, Theorem 1, Lemma 30 and Theorem 31. The use of cyclic involutions to obtain integer and half-integer slot distributions, their residue-class interpolation, and the uniform finite truncation estimate are the new written argument. Cyclic starters/reflections themselves are classical combinatorial devices; no novelty claim is made for those devices. The arXiv record observed during this investigation displayed v1, deposited 10 December 2026. A targeted subsequent-status search did not yield a relevant later proof; it was not exhaustive. The statement of Problem 35 and the stronger conjecture are in Section 6 of that primary manuscript.

Review priorities: the even-period parity count including the diameter; simultaneous disjoint events in the residue classes; histogram interpolation for all remainder regimes; the count of terminal exceptions; and the uniform discrepancy bound for h>d. If valid this proof addresses the complete stated Problem 35 and the stronger additive claim, not just another fixed (d,k) case. It remains a working candidate until independent mathematical review and priority assessment; no stable problem-status change, external submission, verified formalization, or extraordinary resolution announcement is made here. All derivations were carried out in writing.
