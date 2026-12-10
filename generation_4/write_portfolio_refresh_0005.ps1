$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$registry = Get-Content -LiteralPath (Join-Path $root 'problem_registry/registry.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$b2 = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'admission_batch_0002.json') -Raw | ConvertFrom-Json
$b3 = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'admission_batch_0003.json') -Raw | ConvertFrom-Json
$b4 = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'admission_batch_0004.json') -Raw | ConvertFrom-Json
$b7 = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'admission_batch_0007.json') -Raw | ConvertFrom-Json
$open = @($registry.candidates | Where-Object current_status -eq 'OPEN_SUPPORTED').Count
$ids = @($registry.candidates | Where-Object problem_id | ForEach-Object problem_id | Sort-Object -Unique).Count
$unassigned = @($registry.candidates | Where-Object { -not $_.problem_id }).Count
if ($registry.candidates.Count -ne 103 -or $open -ne 80 -or $ids -ne 81 -or $unassigned -ne 22) { throw 'Portfolio count mismatch.' }
$refresh = [ordered]@{
  generation='QLA-CS-LAB-4'; writer='QLA_CS_LAB_4_B_20261209'; refresh_id='0005'
  as_of_utc=$registry.as_of_utc; target_distinct_problems=1000
  baseline=@{candidate_records=89;open_supported=66;stable_ids=67;unassigned_candidates=22;registry_sha256=$b2.previous_registry_sha256}
  current=@{candidate_records=103;open_supported=$open;stable_ids=$ids;unassigned_candidates=$unassigned;registry_sha256=(Get-FileHash (Join-Path $root 'problem_registry/registry.json') -Algorithm SHA256).Hash.ToLowerInvariant()}
  admissions=@{batch_0002=$b2.admissions.Count;batch_0003=$b3.admissions.Count;batch_0004=$b4.admissions.Count;batch_0007=$b7.admissions.Count;total=$b2.admissions.Count+$b3.admissions.Count+$b4.admissions.Count+$b7.admissions.Count}
  actual_open_increase=$open-66
  correction='The earlier report said nine admissions; the actual current-main baseline and receipts show 7+1+2+4=14 admissions from 66 to 80. The discrepancy was a reporting error, not an extra admission.'
  admitted_problem_ids=@('CSP-0068','CSP-0069','CSP-0070','CSP-0071','CSP-0072','CSP-0073','CSP-0074','CSP-0075','CSP-0076','CSP-0077','CSP-0078','CSP-0079','CSP-0080','CSP-0081')
  deferred=@(
    @{id='Erdos-432';reason='Density objective not specified as a single canonical extremal function.'},
    @{id='Erdos-892';reason='Current catalogue wording combines distinct classification variants; exact residual scope unresolved.'},
    @{id='Erdos-811 general Problem 1';reason='Universal statement over every graph F is not asserted; only the explicit balanced 2K3 subcase is admitted.'}
  )
  note='The 22 unassigned candidates remain outside OPEN_SUPPORTED; no quota-driven or speculative admissions were made.'
}
$path = Join-Path $PSScriptRoot 'portfolio_refresh_0005.json'
[IO.File]::WriteAllText($path, ($refresh | ConvertTo-Json -Depth 30) + "`n", [Text.UTF8Encoding]::new($false))
Write-Output "baseline=66 current=$open increase=$($refresh.actual_open_increase) target=1000"
Write-Output "batches=$($b2.admissions.Count)+$($b3.admissions.Count)+$($b4.admissions.Count)+$($b7.admissions.Count)"
Write-Output "registry_sha256=$($refresh.current.registry_sha256)"
