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
if ($problems.candidates.Count -ne 101 -or $open -ne 78 -or $ids -ne 79) { throw 'Portfolio count mismatch.' }
if ($papers.entries.Count -ne 38 -or @($papers.entries | Where-Object pdf_state -eq 'MATCHED_AND_REGISTERED').Count -ne 38) { throw 'PAP state mismatch.' }
$papHash = (Get-FileHash (Join-Path $root 'papers/registry.json') -Algorithm SHA256).Hash.ToLowerInvariant()
if ($papers.canonical_main_commit -ne $main -or $audit.canonical_main_commit -ne $main -or $audit.registry_sha256 -ne $papHash) { throw 'PAP canonical pointer/hash mismatch.' }
if ($writer.safe_base -ne $main -or $writer.remote_main -ne $main -or $writer.local_main -ne $main) { throw 'Canonical writer main pointer mismatch.' }
if ($writer.latest_papers_registry_sha256 -ne $papHash -or $writer.latest_portfolio -notmatch '101 records; 78 OPEN_SUPPORTED; 79 stable IDs; 22 unassigned') { throw 'Canonical writer snapshot mismatch.' }
foreach ($number in @(15,16,17)) { if (@($history.integrated_prs | Where-Object number -eq $number).Count -ne 1) { throw "PR #$number missing from integration history." } }
if ($history.current_main -ne $main) { throw 'PR history main pointer mismatch.' }
Write-Output "main=$main"
Write-Output "portfolio=$($problems.candidates.Count) open_supported=$open stable_ids=$ids"
Write-Output 'papers=38 matched=38 unchecked=0 pending=0'
Write-Output "papers_registry_sha256=$papHash"
Write-Output 'G4 PR18 CANONICAL RECEIPT VALIDATION PASS'
