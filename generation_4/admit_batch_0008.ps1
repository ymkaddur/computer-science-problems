$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$registryPath = Join-Path $root 'problem_registry/registry.json'
$backupPath = Join-Path $PSScriptRoot 'problem_registry_pre_admission_batch_0008_20261210.json'
$receiptPath = Join-Path $PSScriptRoot 'admission_batch_0008.json'
if ((Test-Path $backupPath) -or (Test-Path $receiptPath)) { throw 'Batch-0008 backup or receipt already exists.' }
$registry = Get-Content -LiteralPath $registryPath -Raw -Encoding UTF8 | ConvertFrom-Json
$existing = @($registry.candidates)
$openBefore = @($existing | Where-Object current_status -eq 'OPEN_SUPPORTED').Count
$idBefore = @($existing | Where-Object problem_id | ForEach-Object problem_id | Sort-Object -Unique).Count
$unassigned = @($existing | Where-Object { -not $_.problem_id }).Count
if ($existing.Count -ne 103 -or $openBefore -ne 80 -or $idBefore -ne 81 -or $unassigned -ne 22) { throw 'Batch-0008 baseline mismatch.' }

$new = @(
  [ordered]@{
    candidate_id='B4-PORT-015'; problem_id='CSP-0082'; title='Deterministic polynomial identity testing for general arithmetic circuits'
    exact_statement='Given a division-free arithmetic circuit over Q with rational constants encoded in binary and output polynomial f in Q[x_1,...,x_n], is there a deterministic algorithm running in time polynomial in the circuit total encoding length that decides whether f is identically zero?'
    source='Primary survey: A. Shpilka and A. Yehudayoff, Arithmetic Circuits: A Survey of Recent Results and Open Questions, Foundations and Trends in Theoretical Computer Science 5(3-4) (2010), 207-388, DOI https://doi.org/10.1561/0400000039. Current open status: ProofAtlas IIS-O-1064, https://isitsolved.com/open/IIS-O-1064 (reviewed 2026-09-14; edition 2026-11-12). Restricted 2026 result: Polynomial Identity Testing for Read-4 Arithmetic Formulas, CCC 2026, LIPIcs 383, Article 25, DOI https://doi.org/10.4230/LIPIcs.CCC.2026.25.'
    status_evidence='Randomized polynomial-time PIT is known by Schwartz-Zippel style algorithms, but deterministic polynomial-time identity testing for unrestricted arithmetic circuits remains open. The 2026 CCC result is for read-4 arithmetic formulas only and does not settle general circuits. Existing CSP-0051 covers low-degree integer polynomials in explicit representation, not arbitrary succinct circuits of unbounded degree.'
    research_program='Algebraic complexity theory and symbolic computation'
    research_route='Construct a deterministic polynomial-time identity test for arbitrary division-free arithmetic circuits over Q, or establish a rigorous lower-bound/derandomization barrier for this model. Restricted formula, depth, read, sparsity, or degree classes must remain explicitly separated from the general circuit target.'
    proposed_by='QLA_CS_LAB_4_B_20261209 (multi-corpus review: algebraic complexity and ProofAtlas)'
    current_status='OPEN_SUPPORTED'; status_as_of_utc='2026-12-10'
    distinctness_evidence='Distinct from CSP-0051, which restricts the representation to low-degree integer polynomials. General circuits can encode exponentially high degree with polynomially many gates; the succinctness and unrestricted-degree requirements materially change the problem.'
  },
  [ordered]@{
    candidate_id='B4-PORT-016'; problem_id='CSP-0083'; title='Existence of one-way functions'
    exact_statement='Does there exist a uniformly polynomial-time computable family f_n:{0,1}^n->{0,1}^{poly(n)} such that for every probabilistic polynomial-time algorithm A, Pr[x uniform in {0,1}^n and A(1^n,f_n(x)) in f_n^{-1}(f_n(x))] is negligible in n? Any preimage is accepted; the inverter need not recover the sampled x.'
    source='Primary modern treatment: S. Hirahara, Z. Lu and I. C. Oliveira, One-Way Functions and pKt Complexity, Cryptology ePrint Archive Report 2024/1388, https://eprint.iacr.org/2024/1388. Further equivalence: Y. Liu and R. Pass, One-Way Functions and Boundary Hardness of Randomized Time-Bounded Kolmogorov Complexity, ITCS 2026, DOI https://doi.org/10.4230/LIPIcs.ITCS.2026.97. Current status: MathDB https://mathdb.com/p/405776/existence-of-one-way-functions.'
    status_evidence='The existence of one-way functions remains a central open problem. Hirahara-Lu-Oliveira (2024) give exact definitions and necessary-and-sufficient characterizations through average-case time-bounded Kolmogorov complexity. Liu-Pass (2026) give further boundary-hardness equivalences. These are reformulations and characterizations, not unconditional constructions or impossibility proofs; no unconditional existence or nonexistence theorem is known.'
    research_program='Cryptography, average-case complexity and pseudorandomness'
    research_route='Prove an unconditional construction of a polynomial-time function family whose inversion success is negligible against every uniform PPT inverter, or prove that every such family admits a non-negligible inverter. Preserve uniformity, negligible-success quantifiers and the all-preimages convention.'
    proposed_by='QLA_CS_LAB_4_B_20261209 (multi-corpus review: IACR ePrint, ITCS and MathDB)'
    current_status='OPEN_SUPPORTED'; status_as_of_utc='2026-12-10'
    distinctness_evidence='No current CSP record states one-way-function existence. This is not equivalent to CSP-0001 (P versus NP): one-way functions imply P!=NP, but the converse is not known.'
  },
  [ordered]@{
    candidate_id='B4-PORT-017'; problem_id='CSP-0084'; title='The Total Coloring Conjecture'
    exact_statement='For every finite simple graph G, is its total chromatic number chi_T(G) at most Delta(G)+2? A total colouring assigns colours to vertices and edges so that adjacent vertices, adjacent edges, and every incident vertex-edge pair receive different colours.'
    source='Original attributions: M. Behzad, Graphs and Their Chromatic Numbers, PhD thesis, Michigan State University (1965); V. G. Vizing, Some Unsolved Problems in Graph Theory, Russian Mathematical Surveys 23 (1968), 125-141. Modern frontier: A. Dalal, J. McDonald and S. Shan, Total Coloring Graphs With Large Maximum Degree, Journal of Graph Theory 110(3) (2025), 249-262, DOI https://doi.org/10.1002/jgt.23268. Restricted 2026 planar result: E. Zhu, Y. Zhou and J. Xu, Total-coloring of planar graphs with maximum degree 6 and without prescribed 4-cycles, arXiv:2609.19503. Current status packet: TheoremDB P3142, https://www.theoremdb.org/statements/P3142/.'
    status_evidence='The unrestricted Total Coloring Conjecture remains OPEN. Dalal-McDonald-Shan (2025) prove chi_T(G)<=Delta(G)+2*ceil(|V(G)|/(Delta(G)+1)) for every graph and the conjectured bound for sufficiently large dense regular graphs. Zhu-Zhou-Xu (2026) prove further restricted planar cases. A 2020 arXiv manuscript (2003.09658) claims a proof, but the claim has not been accepted by the graph-colouring literature; subsequent peer-reviewed work and TheoremDB continue to treat the unrestricted statement as open.'
    research_program='Graph theory, graph colouring and combinatorial optimization'
    research_route='Prove chi_T(G)<=Delta(G)+2 for every finite simple graph G, or exhibit a concrete graph with a certified lower bound chi_T(G)>=Delta(G)+3. Dense, regular, planar, or maximum-degree-restricted results must not be presented as a resolution of the unrestricted conjecture.'
    proposed_by='QLA_CS_LAB_4_B_20261209 (multi-corpus review: graph theory and TheoremDB)'
    current_status='OPEN_SUPPORTED'; status_as_of_utc='2026-12-10'
    distinctness_evidence='No current CSP record states the unrestricted total-colouring bound. This is distinct from list total colouring, planar subclasses, high-minimum-degree results, and generalized total-colouring conjectures.'
  },
  [ordered]@{
    candidate_id='B4-PORT-018'; problem_id='CSP-0085'; title='The List Edge-Coloring Conjecture'
    exact_statement='For every finite loopless multigraph G (parallel edges allowed), is its list chromatic index equal to its ordinary chromatic index, chi_prime_list(G)=chi_prime(G)?'
    source='Primary: O. V. Borodin, A. V. Kostochka and D. R. Woodall, List Edge and List Total Colorings of Multigraphs, Journal of Combinatorial Theory Series B 71 (1997), 184-204, Conjecture A, author copy https://kostochk.web.illinois.edu/docs/old/jctb97bw.pdf. Bipartite case: F. Galvin, The list chromatic index of a bipartite multigraph, JCTB 63 (1995), 153-158. Asymptotic progress: J. Kahn, Asymptotically good list-colorings, JCTA 73 (1996), 1-59. Current status: ProofAtlas IIS-O-1411 https://isitsolved.com/open/IIS-O-1411 (edition 2026-12-04); aiXiv https://aixiv.online/problems/list-colouring-conjecture.'
    status_evidence='The unrestricted List Edge-Coloring Conjecture remains OPEN. Galvin (1995) proves equality for bipartite multigraphs, and Kahn (1996) proves asymptotic optimality. 2026 claims cover only additional complete-graph families and are not an unrestricted solution. The exact original conjecture remains the equality for all finite loopless multigraphs.'
    research_program='Graph algorithms, edge-colouring and list constraints'
    research_route='Prove equality of list and ordinary chromatic indices for every finite loopless multigraph, or construct a multigraph and explicit list assignment with chi_prime_list(G)>chi_prime(G). Keep the multigraph domain, including parallel edges, in the statement.'
    proposed_by='QLA_CS_LAB_4_B_20261209 (multi-corpus review: JCTB, ProofAtlas and aiXiv)'
    current_status='OPEN_SUPPORTED'; status_as_of_utc='2026-12-10'
    distinctness_evidence='Distinct from CSP-0084, the total-colouring conjecture, because this colours only edges from prescribed lists and compares list chromatic index to ordinary chromatic index. No current CSP states this equality for all loopless multigraphs.'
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
if ($check.candidates.Count -ne 107 -or $openAfter -ne 84 -or $idAfter -ne 85 -or @($check.candidates | Where-Object { -not $_.problem_id }).Count -ne 22) { throw 'Batch-0008 post-write count mismatch.' }
$receipt = [ordered]@{
  generation='QLA-CS-LAB-4'; writer='QLA_CS_LAB_4_B_20261209'; batch_id='0008'; recorded_utc=$check.as_of_utc
  previous_registry_sha256=$oldHash; backup_path='generation_4/problem_registry_pre_admission_batch_0008_20261210.json'; backup_sha256=$backupHash
  registry_sha256=(Get-FileHash $registryPath -Algorithm SHA256).Hash.ToLowerInvariant()
  records_before=103; records_after=107; open_before=80; open_after=84; stable_ids_before=81; stable_ids_after=85; unassigned_candidates=22; target_distinct_problems=1000
  admissions=$new
  deferred=@(
    @{id='P versus NP';reason='Exact duplicate of existing CSP-0001; no second stable ID allocated.'},
    @{id='Graph Isomorphism in P';reason='Exact duplicate of existing CSP-0064; no second stable ID allocated.'},
    @{id='Strongly polynomial linear programming';reason='A 24-Nov-2026 public preprint claims a Lean-formalized resolution, but independent review is pending. Retained as a claim-review watchlist item, not admitted as an open problem or credited as solved.'}
  )
}
[IO.File]::WriteAllText($receiptPath, ($receipt | ConvertTo-Json -Depth 40) + [string][char]10, [Text.UTF8Encoding]::new($false))
Write-Output 'admissions=4 CSP-0082,CSP-0083,CSP-0084,CSP-0085'
Write-Output "records=$($check.candidates.Count) open_supported=$openAfter stable_ids=$idAfter unassigned=22 target=1000"
Write-Output "registry_sha256=$($receipt.registry_sha256)"
