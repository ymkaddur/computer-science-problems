$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$registryPath = Join-Path $root 'problem_registry/registry.json'
$registry = Get-Content -LiteralPath $registryPath -Raw -Encoding UTF8 | ConvertFrom-Json
$b2 = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'admission_batch_0002.json') -Raw | ConvertFrom-Json
$b3 = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'admission_batch_0003.json') -Raw | ConvertFrom-Json
$b4 = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'admission_batch_0004.json') -Raw | ConvertFrom-Json
$b7 = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'admission_batch_0007.json') -Raw | ConvertFrom-Json
$b8 = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'admission_batch_0008.json') -Raw | ConvertFrom-Json
$open = @($registry.candidates | Where-Object current_status -eq 'OPEN_SUPPORTED').Count
$ids = @($registry.candidates | Where-Object problem_id | ForEach-Object problem_id | Sort-Object -Unique).Count
$unassigned = @($registry.candidates | Where-Object { -not $_.problem_id }).Count
if ($registry.candidates.Count -ne 107 -or $open -ne 84 -or $ids -ne 85 -or $unassigned -ne 22) { throw 'Portfolio count mismatch.' }
$refresh = [ordered]@{
  generation='QLA-CS-LAB-4'; writer='QLA_CS_LAB_4_B_20261209'; refresh_id='0007'
  as_of_utc=[DateTime]::UtcNow.ToString('o'); target_distinct_problems=1000
  baseline=@{candidate_records=89;open_supported=66;stable_ids=67;unassigned_candidates=22}
  current=@{candidate_records=107;open_supported=$open;stable_ids=$ids;unassigned_candidates=$unassigned;registry_sha256=(Get-FileHash $registryPath -Algorithm SHA256).Hash.ToLowerInvariant()}
  admissions=@{batch_0002=$b2.admissions.Count;batch_0003=$b3.admissions.Count;batch_0004=$b4.admissions.Count;batch_0007=$b7.admissions.Count;batch_0008=$b8.admissions.Count;total=$b2.admissions.Count+$b3.admissions.Count+$b4.admissions.Count+$b7.admissions.Count+$b8.admissions.Count}
  actual_open_increase=$open-66
  maintenance=@(
    'CSP-0078 exact interval convention and latest December 2026 triple-log upper-bound claim recorded as unrefereed and still divergent.',
    'CSP-0079 latest structured-family research note recorded as unrefereed; arbitrary-hypergraph asymptotic remains open.',
    'CSP-0081 clarified as Erdos-Tuza Problem 2 classification; Problem 1 universal positive assertion is known false.',
    'Erdos #892 dossier corrected to include both currently listed open parts and historical incomparable-input gcd convention.'
  )
  deferred=@(
    @{id='Erdos-432';reason='Density objective remains underspecified; latest all-scales subpolynomial lower-bound claim is unrefereed and does not settle optimal growth.'},
    @{id='Erdos-892';reason='Two open classification parts; the gcd-free special case requires the historical incomparable-input convention; structured subfamilies have partial results.'},
    @{id='P versus NP';reason='Duplicate of CSP-0001.'},
    @{id='Graph Isomorphism in P';reason='Duplicate of CSP-0064.'},
    @{id='Strongly polynomial linear programming';reason='Public November 2026 claimed resolution with Lean formalization is awaiting independent review; retained as a claim-review watchlist item, not counted as an open admission.'}
  )
  note='The 22 unassigned candidates remain outside OPEN_SUPPORTED; no quota-driven or speculative admissions were made. Fourteen batch-0002/0003/0004/0007 admissions and four batch-0008 admissions yield eighteen total net admissions from the original 66 to 84.'
}
$path = Join-Path $PSScriptRoot 'portfolio_refresh_0007.json'
if (Test-Path $path) { throw 'portfolio_refresh_0007.json already exists.' }
[IO.File]::WriteAllText($path, ($refresh | ConvertTo-Json -Depth 30) + [string][char]10, [Text.UTF8Encoding]::new($false))
Write-Output "baseline=66 current=$open increase=$($refresh.actual_open_increase) target=1000"
Write-Output "batches=$($b2.admissions.Count)+$($b3.admissions.Count)+$($b4.admissions.Count)+$($b7.admissions.Count)+$($b8.admissions.Count)"
Write-Output "registry_sha256=$($refresh.current.registry_sha256)"
