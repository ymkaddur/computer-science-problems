$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$main = (git merge-base HEAD origin/main).Trim()
$writer = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'canonical_writer.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$papers = Get-Content -LiteralPath (Join-Path $root 'papers/registry.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$audit = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'paper_pdf_audit_0003.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$problems = Get-Content -LiteralPath (Join-Path $root 'problem_registry/registry.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$history = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'pr_history_0001.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$open = @($problems.candidates | Where-Object current_status -eq 'OPEN_SUPPORTED').Count
$ids = @($problems.candidates | Where-Object problem_id | ForEach-Object problem_id | Sort-Object -Unique).Count
if ($problems.candidates.Count -ne 99 -or $open -ne 76 -or $ids -ne 77) { throw 'Portfolio count mismatch.' }
if ($papers.entries.Count -ne 38 -or @($papers.entries | Where-Object pdf_state -eq 'MATCHED_AND_REGISTERED').Count -ne 38) { throw 'PAP registry state mismatch.' }
if ($papers.canonical_main_commit -ne $main -or $audit.canonical_main_commit -ne $main) { throw 'PAP registry/audit main commit mismatch.' }
$papHash = (Get-FileHash (Join-Path $root 'papers/registry.json') -Algorithm SHA256).Hash.ToLowerInvariant()
if ($audit.registry_sha256 -ne $papHash -or $writer.latest_papers_registry_sha256 -ne $papHash) { throw 'PAP registry hash mismatch.' }
if ($writer.safe_base -ne $main -or $writer.remote_main -ne $main -or $writer.local_main -ne $main) { throw 'Canonical writer main pointer mismatch.' }
if ($writer.canonical_writer -ne 'QLA_CS_LAB_4_B_20261209' -or $writer.authority -ne 'SOLE_CANONICAL_REGISTRY_AND_GIT_INTEGRATION_WRITER') { throw 'Canonical writer identity mismatch.' }
if ($history.current_main -ne $main) { throw 'PR history main pointer mismatch.' }
if (@($history.integrated_prs | Where-Object number -eq 15).Count -ne 1) { throw 'PR #15 integration history missing.' }
Write-Output "main=$main"
Write-Output "portfolio=$($problems.candidates.Count) open_supported=$open stable_ids=$ids"
Write-Output "papers=$($papers.entries.Count) matched=38 unchecked=0 pending=0"
Write-Output "papers_registry_sha256=$papHash"
Write-Output 'G4 PR16 CANONICAL RECEIPT VALIDATION PASS'
