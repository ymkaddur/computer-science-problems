# Wang--Yang: the Eulerian-square conjecture

- **Primary source:** Yi Wang and Arthur L. B. Yang, *Total positivity of Narayana matrices*, Discrete Mathematics 341 (2018), 1264--1269, arXiv:1702.07822, Conjecture 4.3.
- **Exact object:** the reindexed Eulerian array \(M_{n,k}=A(n+k,k)\), conjectured to be strictly totally positive.
- **Current boundary:** reported progress covers principal minors, low orders and fixed-order tails. A 26 November 2026 working source additionally constructs sparse infinite row/column subsequences whose minors are positive in every order, while explicitly leaving the unrestricted square open.
- **Non-equivalence:** total positivity of refined-Eulerian transformation matrices or the ordinary Eulerian triangle does not automatically transfer to this square.
- **F5 contribution:** the exact recurrence \(M_{n,k}=kM_{n-1,k}+(n+1)M_{n,k-1}\) and Desnanot--Jacobi reduce each next solid-minor sign to strict adjacent ratio monotonicity of the preceding order.
- **Further F5 deduction:** any positive matrix with every ordered cross ratio at least \(9\) has every square determinant positive, by positive scaling, geometric off-diagonal decay and strict diagonal dominance. The external sparse-Eulerian proof uses the stronger gap \(16\).

Primary preprint: <https://arxiv.org/abs/1702.07822>.

Sparse-submatrix working source at commit `b4ea6bde48cf6ee64551d71da6e1e498873d586c`: <https://github.com/1337isnot1337/solved-conjectures/blob/b4ea6bde48cf6ee64551d71da6e1e498873d586c/docs/research-results/wang-yang-eulerian-square/sparse-minors.md>.
