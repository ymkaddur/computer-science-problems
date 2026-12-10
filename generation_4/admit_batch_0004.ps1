$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$registryPath = Join-Path $root 'problem_registry/registry.json'
$backupPath = Join-Path $PSScriptRoot 'problem_registry_pre_admission_batch_0004_20261209.json'
$receiptPath = Join-Path $PSScriptRoot 'admission_batch_0004.json'
if ((Test-Path $backupPath) -or (Test-Path $receiptPath)) { throw 'Batch-0004 backup or receipt already exists.' }
$registry = Get-Content -LiteralPath $registryPath -Raw -Encoding UTF8 | ConvertFrom-Json
$existing = @($registry.candidates)
$openBefore = @($existing | Where-Object current_status -eq 'OPEN_SUPPORTED').Count
$idBefore = @($existing | Where-Object problem_id | ForEach-Object problem_id | Sort-Object -Unique).Count
$unassigned = @($existing | Where-Object { -not $_.problem_id }).Count
if ($existing.Count -ne 97 -or $openBefore -ne 74 -or $idBefore -ne 75 -or $unassigned -ne 22) { throw 'Portfolio baseline mismatch.' }

$new = @(
  [ordered]@{
    candidate_id='B4-PORT-009'; problem_id='CSP-0076'; title='Strict total positivity of the Eulerian square'
    exact_statement='Let A(m,k) count permutations of [m] with k-1 excedances and M(n,k)=A(n+k,k) for n,k>=1. Is every finite minor det[A(n_i+k_j,k_j)] strictly positive for all strictly increasing positive integer row and column sequences?'
    source='Primary: Y. Wang and A. L. B. Yang, Total positivity of Narayana matrices, Discrete Mathematics 341(5) (2018), 1264-1269, DOI https://doi.org/10.1016/j.disc.2018.01.012; arXiv:1702.07822, §4, Conjecture 4.3. Status/progress: 1337isnot1337/solved-conjectures, docs/research-results/wang-yang-eulerian-square/README.md and tail-minors.md; index https://github.com/1337isnot1337/solved-conjectures/blob/main/docs/research-results/README.md; audit https://github.com/1337isnot1337/solved-conjectures/blob/main/docs/verification/published-statement-audit-2026-11-28.md.'
    status_evidence='As of 2026-12-09 no complete all-minors proof or counterexample was located. The current public research dossier proves principal minors and all 2x2 minors, plus arbitrary-gap fixed-order tail results when all selected row indices or all selected column indices are sufficiently large. It explicitly leaves finite mixed higher-order corner minors unresolved. The separate Fuss-Narayana Conjecture 4.1 is not this conjecture and has been resolved; it is not used as evidence for the Eulerian square.'
    research_program='Algebraic combinatorics, Eulerian polynomials and total positivity'
    research_route='Combine the principal and 2x2 positivity with the fixed-order tail theorem, then isolate the finitely many remaining mixed corner minors at each order. The main obstacle is uniform control of the finite corner determinants as the minor order varies.'
    proposed_by='QLA_CS_LAB_4_B_20261209 (literature selection)'; current_status='OPEN_SUPPORTED'; status_as_of_utc='2026-12-09'
    distinctness_evidence='No current CSP asks for strict total positivity of the reindexed Eulerian array A(n+k,k). Distinct from Wang-Yang Conjecture 4.1 (Fuss-Narayana matrices) and Mao-Wang’s separate row-generating-function conjecture for A squared.'
  },
  [ordered]@{
    candidate_id='B4-PORT-010'; problem_id='CSP-0077'; title='The Collatz 3n+1 conjecture'
    exact_statement='Define T(n)=n/2 for even n and T(n)=3n+1 for odd n. Is it true that for every positive integer n there exists m>=0 such that T iterated m times at n equals 1?'
    source='Primary retrospective statement: L. Collatz, On the Motivation and Origin of the (3n+1)-Problem, Journal of Qufu Normal University, Natural Science Edition 12(3) (1986), 9-11; issue record https://qfsf.cbpt.cnki.net/portal/journal/portal/client/paper/db47aa9724aba1782594161739fcd9ec. English translation: J. C. Lagarias (ed.), The Ultimate Challenge: The 3x+1 Problem, AMS (2010), pp.241-247, https://www.ams.org/bookstore/pspdf/mbk-78-pref.pdf. Canonical formal statement: google-deepmind/formal-conjectures, FormalConjectures/Wikipedia/CollatzConjecture.lean, declaration CollatzConjecture.collatz_conjecture, blob f357510330b4cfccb54f545969e074cb9a241652. 0thernes atlas slug problems/collatz-conjecture, atlas rank 28; https://github.com/0thernes/collatz-conjecture.'
    status_evidence='The universal convergence conjecture remains open as of 2026-12-09. The 1937 date is the oral origin, not a 1937 publication; Collatz documents the origin in his 1986 article. Tao logarithmic-density theorem and 2026 positive-density/logarithmic-time claims by Mazur and Shaik are partial and do not establish convergence for every n. A July 2026 AI-assisted disproof was invalidated after Lean kernel issue #14576; fix #14577 was released in Lean 4.32.2. The 0thernes Challenge.lean file has 68 comparator theorem signatures in its Collatz section, not 68 proofs; proof modules are distinct.'
    research_program='Elementary and analytic number theory, discrete dynamical systems'
    research_route='Seek a universal descent mechanism for all positive integers, or prove that every orbit reaches a bounded set from which the only possible positive cycle is 1. Density-one and positive-density results do not suffice; the target is pointwise universal convergence.'
    proposed_by='QLA_CS_LAB_4_B_20261209 (literature selection)'; current_status='OPEN_SUPPORTED'; status_as_of_utc='2026-12-09'
    distinctness_evidence='No current CSP concerns Collatz iteration or universal convergence to 1. Atlas rank 28 is not Erdos Problem #28, already admitted as CSP-0075; the 68 comparator signatures are not separate problems.'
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
$registry.confirmed_open_count = $openBefore + 2; $registry.stable_ids_allocated = $idBefore + 2
$registry | ConvertTo-Json -Depth 50 | Set-Content -Encoding UTF8 $registryPath
$check = Get-Content -LiteralPath $registryPath -Raw -Encoding UTF8 | ConvertFrom-Json
$openAfter = @($check.candidates | Where-Object current_status -eq 'OPEN_SUPPORTED').Count
$idAfter = @($check.candidates | Where-Object problem_id | ForEach-Object problem_id | Sort-Object -Unique).Count
if ($check.candidates.Count -ne 99 -or $openAfter -ne 76 -or $idAfter -ne 77 -or @($check.candidates | Where-Object { -not $_.problem_id }).Count -ne 22) { throw 'Batch-0004 post-write count mismatch.' }
$receipt = [ordered]@{
  generation='QLA-CS-LAB-4'; writer='QLA_CS_LAB_4_B_20261209'; batch_id='0004'; recorded_utc=$check.as_of_utc
  previous_registry_sha256=$oldHash; backup_path='generation_4/problem_registry_pre_admission_batch_0004_20261209.json'; backup_sha256=$backupHash
  registry_sha256=(Get-FileHash $registryPath -Algorithm SHA256).Hash.ToLowerInvariant()
  records_before=97; records_after=99; open_before=74; open_after=76; stable_ids_before=75; stable_ids_after=77; unassigned_candidates=22; target_distinct_problems=1000
  admissions=$new
  deferred_candidates=@(
    @{id='Alexandersson ordered-set-partition conjecture';reason='2026 unrefereed Schubr claims for j=2,3,4 may supersede part of the conjecture; exact unresolved j>=5 scope and primary publication status require adjudication.'},
    @{id='HexagonMath #212';reason='A purported resolution is conditional on an announced, unpublished uniform Bombieri-Lang theorem; not admitted.'},
    @{id='Erdos #28 / 0thernes additive-bases slug';reason='Already admitted as CSP-0075; no duplicate ID allocated.'}
  )
}
[IO.File]::WriteAllText($receiptPath, ($receipt | ConvertTo-Json -Depth 40) + "`n", [Text.UTF8Encoding]::new($false))
Write-Output "admissions=2 CSP-0076,CSP-0077"
Write-Output "records=$($check.candidates.Count) open_supported=$openAfter stable_ids=$idAfter unassigned=22 target=1000"
Write-Output "registry_sha256=$($receipt.registry_sha256)"
Write-Output "receipt_sha256=$((Get-FileHash $receiptPath -Algorithm SHA256).Hash)"
