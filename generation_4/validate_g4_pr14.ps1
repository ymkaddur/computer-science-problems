$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$problemPath = Join-Path $root 'problem_registry/registry.json'
$paperPath = Join-Path $root 'papers/registry.json'
$auditPath = Join-Path $PSScriptRoot 'paper_pdf_audit_0002.json'
$writerPath = Join-Path $PSScriptRoot 'canonical_writer.json'
$problem = Get-Content -LiteralPath $problemPath -Raw -Encoding UTF8 | ConvertFrom-Json
$paper = Get-Content -LiteralPath $paperPath -Raw -Encoding UTF8 | ConvertFrom-Json
$audit = Get-Content -LiteralPath $auditPath -Raw -Encoding UTF8 | ConvertFrom-Json
$writer = Get-Content -LiteralPath $writerPath -Raw -Encoding UTF8 | ConvertFrom-Json

$open = @($problem.candidates | Where-Object current_status -eq 'OPEN_SUPPORTED').Count
$ids = @($problem.candidates | Where-Object problem_id | ForEach-Object problem_id | Sort-Object -Unique).Count
$unassigned = @($problem.candidates | Where-Object { -not $_.problem_id }).Count
if ($problem.candidates.Count -ne 97 -or $open -ne 74 -or $ids -ne 75 -or $unassigned -ne 22) { throw 'Problem registry count mismatch.' }
foreach ($id in 68..75) {
  $problemId = 'CSP-{0:D4}' -f $id
  if (@($problem.candidates | Where-Object problem_id -eq $problemId).Count -ne 1) { throw "Missing or duplicate $problemId in registry." }
  if (-not (Test-Path -LiteralPath (Join-Path $root "problems/$problemId.md"))) { throw "Missing problem card $problemId." }
}
$batch2 = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'admission_batch_0002.json') -Raw | ConvertFrom-Json
$batch3 = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'admission_batch_0003.json') -Raw | ConvertFrom-Json
if ($batch2.admissions.Count -ne 7 -or $batch2.open_before -ne 66 -or $batch2.open_after -ne 73) { throw 'Batch 0002 receipt mismatch.' }
if ($batch3.admissions.Count -ne 1 -or $batch3.open_before -ne 73 -or $batch3.open_after -ne 74) { throw 'Batch 0003 receipt mismatch.' }

if ($paper.entries.Count -ne 38) { throw 'Expected 38 PAP records.' }
$matched = @($paper.entries | Where-Object pdf_state -eq 'MATCHED_AND_REGISTERED').Count
$unchecked = @($paper.entries | Where-Object pdf_state -eq 'BUILT_UNCHECKED').Count
$pending = @($paper.entries | Where-Object pdf_state -eq 'PDF_PENDING').Count
if ($matched -ne 1 -or $unchecked -ne 36 -or $pending -ne 1) { throw 'PAP state counts mismatch.' }
$p30 = $paper.entries | Where-Object paper_id -eq 'PAP-0030'
if ($p30.edition.build_receipt -ne 'papers/reverse_hierarchical_entropy/editions/20261209/build_receipt_g4_0001.json') { throw 'PAP-0030 build receipt pointer mismatch.' }
$buildReceiptPath = Join-Path $root $p30.edition.build_receipt
$buildReceipt = Get-Content -LiteralPath $buildReceiptPath -Raw | ConvertFrom-Json
if ($buildReceipt.receipt_id -ne 'G4-BUILD-0001' -or $buildReceipt.reproduction_build.exit_codes.Count -ne 2 -or $buildReceipt.reproduction_build.exit_codes[0] -ne 0 -or $buildReceipt.reproduction_build.exit_codes[1] -ne 0 -or $buildReceipt.comparison.rendered_page_images_identical -ne $true) { throw 'PAP-0030 build receipt invalid.' }

$paperHash = (Get-FileHash $paperPath -Algorithm SHA256).Hash.ToLowerInvariant()
if ($audit.registry_sha256 -ne $paperHash) { throw 'PDF audit does not pin the current PAP registry.' }
if ($audit.pdf_count -ne 37 -or $audit.tex_git_blob_matches -ne 37 -or $audit.pdf_git_blob_matches -ne 37 -or $audit.total_pages -ne 268) { throw 'PDF structural audit totals mismatch.' }
if ($writer.canonical_writer -ne 'QLA_CS_LAB_4_B_20261209' -or $writer.authority -ne 'SOLE_CANONICAL_REGISTRY_AND_GIT_INTEGRATION_WRITER') { throw 'Canonical writer identity mismatch.' }
if ($writer.identity_nonce -ne 'e5a933c0-af64-4a50-8290-b020d273c66e' -or $writer.claim_nonce -ne 'f56bc869-793e-4719-b9de-bbdb0836bb02') { throw 'Canonical writer activation/claim nonce mismatch.' }
if ($writer.compute_lease -notmatch 'NOT_ACQUIRED') { throw 'Lease status must remain explicit.' }

Write-Output "portfolio=$($problem.candidates.Count) open_supported=$open stable_ids=$ids unassigned=$unassigned"
Write-Output "admission_batches=$($batch2.admissions.Count)+$($batch3.admissions.Count)=8"
Write-Output "papers=$($paper.entries.Count) matched=$matched unchecked=$unchecked pending=$pending"
Write-Output "pdf_audit_pages=$($audit.total_pages) pdf_git_matches=$($audit.pdf_git_blob_matches) tex_git_matches=$($audit.tex_git_blob_matches)"
Write-Output "problem_registry_sha256=$((Get-FileHash $problemPath -Algorithm SHA256).Hash.ToLowerInvariant())"
Write-Output "papers_registry_sha256=$paperHash"
Write-Output 'G4 PR14 VALIDATION PASS'
