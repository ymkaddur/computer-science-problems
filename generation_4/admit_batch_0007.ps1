$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$registryPath = Join-Path $root 'problem_registry/registry.json'
$backupPath = Join-Path $PSScriptRoot 'problem_registry_pre_admission_batch_0007_20261209.json'
$receiptPath = Join-Path $PSScriptRoot 'admission_batch_0007.json'
if ((Test-Path $backupPath) -or (Test-Path $receiptPath)) { throw 'Batch-0007 backup or receipt already exists.' }
$registry = Get-Content -LiteralPath $registryPath -Raw -Encoding UTF8 | ConvertFrom-Json
$existing = @($registry.candidates)
$openBefore = @($existing | Where-Object current_status -eq 'OPEN_SUPPORTED').Count
$idBefore = @($existing | Where-Object problem_id | ForEach-Object problem_id | Sort-Object -Unique).Count
$unassigned = @($existing | Where-Object { -not $_.problem_id }).Count
if ($existing.Count -ne 99 -or $openBefore -ne 76 -or $idBefore -ne 77 -or $unassigned -ne 22) { throw 'Batch-0007 baseline mismatch.' }

$new = @(
  [ordered]@{
    candidate_id='B4-PORT-011'; problem_id='CSP-0078'; title='Erdos-Ruzsa arbitrary-residue small-sieve covering problem'
    exact_statement='Does there exist an absolute C and N0 such that for every integer N>=N0 one can choose primes p_i<=N and residues a_i mod p_i, with sum_i 1/p_i<=C, so every integer 1<=n<=N lies in at least one selected residue class? Equivalently, if mu(N) is the minimum reciprocal-prime cost of covering [1,N] by one residue class per selected prime p<=N, is limsup_N mu(N) finite?'
    source='Primary exact statement: P. Erdos, A survey of problems in combinatorial number theory, Annals of Discrete Mathematics 6 (1980), 89-115, Section 6 item 1, p.106, DOI https://doi.org/10.1016/S0167-5060(08)70697-6. Complementary question: P. Erdos and I. Z. Ruzsa, On the small sieve. I. Sifting by primes, Journal of Number Theory 12 (1980), 385-394, Problem 2 p.386, DOI https://doi.org/10.1016/0022-314X(80)90032-3. Later related sieve context: W. Banks, K. Ford and T. Tao, Large prime gaps and probabilistic models, Invent. Math. 233 (2023), 1471-1518, DOI https://doi.org/10.1007/s00222-023-01199-0. Dec-2026 research lead: https://erdosproblems.ai/wiki/research/leads/bounded_cost_prime_covers. Current status: https://www.erdosproblems.com/1200.'
    status_evidence='Erdos Problem #1200 remains OPEN. A Dec-4-2026 author-recorded, unreviewed research lead constructs covers with reciprocal cost mu(N)<=log log log N+log 4+o(1), which still diverges and does not prove a uniform constant. Its negative route is explicitly incomplete. A positive answer to the complementary Erdos-Ruzsa Problem 2 would refute #1200; a negative answer alone does not construct a constant-cost cover. The 1980 positive-density theorem handles zero residue classes only. Banks-Ford-Tao (2023) treat a smaller-prime range whose reciprocal sum diverges and do not settle the bounded-budget problem or the extra large moduli.'
    research_program='Analytic number theory, small sieves and covering congruences'
    research_route='Prove a shift-uniform small-sieve lower bound for all choices with bounded reciprocal-prime budget, or construct a uniform family of arbitrary shifted prime classes covering [1,N] with bounded total reciprocal cost. The unresolved issue is the incidence between periodic survivors of small primes and the capacity of large-prime residue classes.'
    proposed_by='QLA_CS_LAB_4_B_20261209 (multi-corpus literature review)'; current_status='OPEN_SUPPORTED'; status_as_of_utc='2026-12-09'
    distinctness_evidence='Distinct from the zero-residue small-sieve theorem and from the complementary arbitrary-residue question in Erdos-Ruzsa Problem 2. A positive solution to that complementary problem would refute #1200, but its negative does not itself prove a cover.'
  },
  [ordered]@{
    candidate_id='B4-PORT-012'; problem_id='CSP-0079'; title='Asymptotic transversal numbers for locally 2-coverable set families'
    exact_statement='Let f(k,r) be the least integer such that every family of k-element sets in which every r-member subfamily has a common transversal of size at most two has a global transversal of size at most f(k,r). Is f(k,7)=(3/4+o(1))k as k tends to infinity? For every fixed r>=3, does there exist c_r>0 such that f(k,r)=(c_r+o(1))k?'
    source='Primary: P. Erdos, D. Fon-Der-Flaass, A. V. Kostochka and Zs. Tuza, Small transversals in uniform hypergraphs, Siberian Advances in Mathematics 2 (1992), 82-88; exact small-local-parameter values are given there (not reproduced here because the later 1997 OCR is ambiguous about the floor/ceiling convention). D. G. Fon-Der-Flaass, A. V. Kostochka and D. R. Woodall, Transversals in uniform hypergraphs with property (7,2), Discrete Mathematics 207 (1999), 277-284, DOI https://doi.org/10.1016/S0012-365X(99)00114-4; Theorems 1-2. Formal statement: google-deepmind/formal-conjectures, FormalConjectures/ErdosProblems/644. Current status: https://www.erdosproblems.com/644. Dec-2026 unrefereed structured-family note: https://itsdavis.com/solved-conjectures/docs/research-results/erdos-fon-der-flaass-kostochka-tuza/.'
    status_evidence='Erdos Problem #644 remains OPEN. The 1999 paper proves f(k,7)<=ceil(7k/8) for k>=8 and constructs a parity family f(4q,7)>=3q+1 for q>=10. These do not prove the conjectured (3/4+o(1))k upper bound. A 2026 working report gives a computationally supported finite case 10<=f(12,7)<=11; it is not an asymptotic result or an independently kernel-verified proof. An unrefereed 26-Nov-2026 research note proves eventual periodicity and slope 3/4 for the complete-uniform-family model at p=7, an exact upper result for product families with independent class choices, and a sparse-family obstruction exp(Omega_p(r^(2/3))) when p=7 and tau(H)>=cr. It explicitly leaves arbitrary hypergraphs as the gap and notes that the 1999 parity construction beats the complete-model bound by one on infinitely many ranks. The note is author-recorded and unreviewed, not a general resolution. The two asymptotic declarations in Formal Conjectures remain open.'
    research_program='Extremal combinatorics and hypergraph transversal theory'
    research_route='Prove a uniform local-to-global transversal estimate improving the 7/8 upper coefficient to 3/4+o(1) for the (7,2) property, or find a construction asymptotically exceeding 3/4. Separately establish an asymptotic linear coefficient for each fixed r>=3.'
    proposed_by='QLA_CS_LAB_4_B_20261209 (multi-corpus literature review)'; current_status='OPEN_SUPPORTED'; status_as_of_utc='2026-12-09'
    distinctness_evidence='The original Erdos parameter is the three-argument f(k,7,2) of the 1999 literature: k-uniformity, local subfamily size 7 and local transversal size 2. Distinct from Erdos Problem #643, concerning 4-cycles in uniform hypergraphs, and from general cover bounds without the fixed local property.'
  },
  [ordered]@{
    candidate_id='B4-PORT-013'; problem_id='CSP-0080'; title='Quantitative growth of Folkman numbers'
    exact_statement='Let F(k) be the least N such that every two-colouring of [1,N] contains a k-element set A whose nonempty subset sums all lie in [1,N] and are monochromatic. Estimate the asymptotic growth of F(k).'
    source='Primary original broad question: P. Erdos, Problems and results on combinatorial number theory, in A Survey of Combinatorial Theory (1973), Chapter 12, especially p.122, DOI https://doi.org/10.1016/B978-0-7204-2262-7.50017-X. Exact finite-sums F(k) definition and lower bound: P. Erdos and J. Spencer, Monochromatic Sumsets, JCTA 50 (1989), 162-163, DOI https://doi.org/10.1016/0097-3165(89)90011-3. Stronger lower bound: J. Balogh, S. Eberhard, B. Narayanan, A. Treglown and A. Z. Wagner, An improved lower bound for Folkman''s theorem, BLMS 49 (2017), 745-747, DOI https://doi.org/10.1112/blms.12058. Tower upper bound: A. D. Taylor, Bounds for the Disjoint Unions Theorem, JCTA 30 (1981), 339-344. Current status: https://www.erdosproblems.com/531; working report: https://www.erdosproblemaday.com/report/531.'
    status_evidence='Erdos Problem #531 remains OPEN. Folkman theorem establishes F(k)<infinity. Erdos-Spencer (1989) prove F(k)>2^(c k^2/log k); Balogh-Eberhard-Narayanan-Treglown-Wagner (2017) improve this to F(k)>=2^(2^(k-1)/k). Taylor''s disjoint-unions construction gives a tower of threes of height 4k-3 as a general upper bound. The asymptotic scale remains unknown. The July 2026 working report, updated Oct 22 and 29, records exact finite values F(2)=9, F(3)=54 and explicit computational lower-bound colourings F(4)>=397, F(5)>=1514 checked by two exhaustive verifiers; these are finite computational data, not asymptotic estimates. No quantitative formalization was found in the Formal Conjectures corpus.'
    research_program='Additive combinatorics and Ramsey theory'
    research_route='Close the gap between the known double-exponential lower bound and Folkman/Rado upper constructions; investigate constructions and density arguments that improve the tower-height or exponent scale.'
    proposed_by='QLA_CS_LAB_4_B_20261209 (multi-corpus literature review)'; current_status='OPEN_SUPPORTED'; status_as_of_utc='2026-12-09'
    distinctness_evidence='No current CSP asks for the asymptotic growth of the two-colour Folkman number for monochromatic finite-sums sets. Distinct from Schur numbers, van der Waerden numbers and higher-colour Folkman variants.'
  },
  [ordered]@{
    candidate_id='B4-PORT-014'; problem_id='CSP-0081'; title='Classification of rainbow-forcing graphs in balanced edge-colourings'
    exact_statement='Let G be a finite graph with e=e(G)>=1. For n congruent to 1 modulo e, call an e-edge-colouring of K_n balanced if every vertex has exactly (n-1)/e incident edges of each colour. Classify the graphs G for which there exists n0(G) such that every sufficiently large n congruent to 1 modulo e and every balanced e-colouring of K_n contains a rainbow copy of G.'
    source='Primary: P. Erdos and Zs. Tuza, Rainbow subgraphs in edge-colorings of complete graphs, Annals of Discrete Mathematics 55 (1993), 81-88, DOI https://doi.org/10.1016/S0167-5060(08)70377-7; Problem 2, pp.81-82. K4 counterexample: F. C. Clemen and A. Z. Wagner, Balanced Edge-Colorings Avoiding Rainbow Cliques of Size Four, Electronic Journal of Combinatorics 30(3) (2023), P3.17, DOI https://doi.org/10.37236/11965. Further clique counterexamples: M. Axenovich and F. C. Clemen, Rainbow subgraphs in edge-colored complete graphs: Answering two questions by Erdos and Tuza, Journal of Graph Theory 106(1) (2024), 57-66, DOI https://doi.org/10.1002/jgt.23063. Current status: https://www.erdosproblems.com/811; source-specific crosswalk: https://erdosproblems.ai/wiki/library/ramsey_theory/erdos_tuza_1993_rainbow_subgraphs_edge_colorings_complete_graphs.'
    status_evidence='Erdos-Tuza Problem 2 is the open graph-classification question. Positive cases include all forests, K3 and C4. K4 is disproved as a forcing graph by Clemen-Wagner (2023), which gives balanced six-colourings of K_(13^k) without rainbow K4. Axenovich-Clemen (2024) give counterexamples for K_q with q>=8 and q congruent to 2 or 3 modulo 4, for q=6,7, and for all but O(N/log N) clique orders up to N. These clique constructions do not classify arbitrary graphs; C6 and 2K3 remain explicit unresolved candidates. The universal positive Problem 1 is false, but the classification Problem 2 remains OPEN.'
    research_program='Extremal graph theory and anti-Ramsey theory'
    research_route='Classify finite graphs G according to whether all sufficiently large balanced e(G)-colourings of K_n with n congruent to 1 modulo e(G) force a rainbow copy of G. Establish new positive forcing families and construct infinite balanced counterexample families; 2K3 is a concrete unresolved test case.'
    proposed_by='QLA_CS_LAB_4_B_20261209 (multi-corpus literature review)'; current_status='OPEN_SUPPORTED'; status_as_of_utc='2026-12-09'
    distinctness_evidence='This is the graph-classification question for balanced e(G)-colourings. Distinct from the (e+1)-colour variant (Erdos-Tuza Problem 5) and from the clique-only counterexample results of Axenovich-Clemen.'
  }
)

$existingIds = @($existing | Where-Object problem_id | ForEach-Object problem_id)
foreach ($candidate in $new) {
  if ($candidate.problem_id -in $existingIds) { throw "Duplicate problem ID $($candidate.problem_id)." }
  if ($candidate.current_status -ne 'OPEN_SUPPORTED') { throw 'Batch contains a non-open candidate.' }
}
Copy-Item -LiteralPath $registryPath -Destination $backupPath
$oldHash = (Get-FileHash $registryPath -Algorithm SHA256).Hash.ToLowerInvariant()
$backupHash = (Get-FileHash $backupPath -Algorithm SHA256).Hash.ToLowerInvariant()
foreach ($candidate in $new) { $registry.candidates += $candidate }
$registry.generation = 'QLA-CS-LAB-4'; $registry.writer = 'QLA_CS_LAB_4_B_20261209'
$registry.as_of_utc = [DateTime]::UtcNow.ToString('o')
$registry.confirmed_open_count = $openBefore + $new.Count; $registry.stable_ids_allocated = $idBefore + $new.Count
$registry | ConvertTo-Json -Depth 50 | Set-Content -Encoding UTF8 $registryPath
$check = Get-Content -LiteralPath $registryPath -Raw -Encoding UTF8 | ConvertFrom-Json
$openAfter = @($check.candidates | Where-Object current_status -eq 'OPEN_SUPPORTED').Count
$idAfter = @($check.candidates | Where-Object problem_id | ForEach-Object problem_id | Sort-Object -Unique).Count
if ($check.candidates.Count -ne 103 -or $openAfter -ne 80 -or $idAfter -ne 81 -or @($check.candidates | Where-Object { -not $_.problem_id }).Count -ne 22) { throw 'Batch-0007 post-write count mismatch.' }
$receipt = [ordered]@{
  generation='QLA-CS-LAB-4'; writer='QLA_CS_LAB_4_B_20261209'; batch_id='0007'; recorded_utc=$check.as_of_utc
  previous_registry_sha256=$oldHash; backup_path='generation_4/problem_registry_pre_admission_batch_0007_20261209.json'; backup_sha256=$backupHash
  registry_sha256=(Get-FileHash $registryPath -Algorithm SHA256).Hash.ToLowerInvariant()
  records_before=99; records_after=103; open_before=76; open_after=80; stable_ids_before=77; stable_ids_after=81; unassigned_candidates=22; target_distinct_problems=1000
  admissions=$new
  deferred=@(
    @{id='Erdos-432';reason='The source asks an open-ended density extremal question for pairwise-coprime sumsets A+B; no single precise asymptotic quantity or conjectured bound was identified for admission.'},
    @{id='Erdos-892';reason='The current catalogue version asks broad necessary-and-sufficient classification questions for primitive sequences and dense primitive sets; the parameter scope needs a more precise standalone statement.'},
    @{id='Erdos-811 general Problem 1';reason='The universal claim over every graph F is not admitted; the batch admits only the explicit balanced six-colour 2K3 subcase.'}
  )
}
[IO.File]::WriteAllText($receiptPath, ($receipt | ConvertTo-Json -Depth 40) + "`n", [Text.UTF8Encoding]::new($false))
Write-Output 'admissions=4 CSP-0078,CSP-0079,CSP-0080,CSP-0081'
Write-Output "records=$($check.candidates.Count) open_supported=$openAfter stable_ids=$idAfter unassigned=22 target=1000"
Write-Output "registry_sha256=$($receipt.registry_sha256)"
