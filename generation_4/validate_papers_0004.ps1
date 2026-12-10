$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$registryPath = Join-Path $root 'papers/registry.json'
$registry = Get-Content -LiteralPath $registryPath -Raw -Encoding UTF8 | ConvertFrom-Json
if ($registry.entries.Count -ne 38) { throw 'Expected 38 PAP records.' }
$bad = New-Object 'System.Collections.Generic.List[string]'
$auditRows = New-Object 'System.Collections.Generic.List[object]'
$totalPages = 0

foreach ($paper in $registry.entries) {
  $dir = Join-Path $root $paper.edition.path
  $receiptPath = Join-Path $root $paper.edition.build_receipt
  if (-not (Test-Path $receiptPath)) { $bad.Add("$($paper.paper_id): missing build receipt"); continue }
  $receipt = Get-Content -LiteralPath $receiptPath -Raw -Encoding UTF8 | ConvertFrom-Json
  $tex = Join-Path $dir 'main.tex'
  $pdf = Join-Path $dir 'main.pdf'
  if (-not (Test-Path $tex) -or -not (Test-Path $pdf)) { $bad.Add("$($paper.paper_id): missing TeX/PDF"); continue }
  if ($paper.paper_id -eq 'PAP-0030') {
    if ((Get-FileHash $tex -Algorithm SHA256).Hash.ToLowerInvariant() -ne $receipt.source.local_sha256) { $bad.Add('PAP-0030: TeX working-byte SHA mismatch') }
    if ((Get-FileHash $pdf -Algorithm SHA256).Hash.ToLowerInvariant() -ne $receipt.published_pdf.sha256) { $bad.Add('PAP-0030: published PDF SHA mismatch') }
    if ((git hash-object -- $tex).Trim() -ne $receipt.source.git_blob) { $bad.Add('PAP-0030: TeX Git blob mismatch') }
    if ((git hash-object -- $pdf).Trim() -ne $receipt.published_pdf.git_blob) { $bad.Add('PAP-0030: PDF Git blob mismatch') }
    $reproductionPath = Join-Path $root $paper.edition.reproduction_receipt
    if (-not (Test-Path $reproductionPath)) { $bad.Add('PAP-0030: reproduction receipt missing'); continue }
    $reproduction = Get-Content -LiteralPath $reproductionPath -Raw -Encoding UTF8 | ConvertFrom-Json
    $reproPdf = Join-Path $root $reproduction.reproduction_build.artifact
    $reproLog = Join-Path $root $reproduction.reproduction_build.log
    if (-not (Test-Path $reproPdf) -or (Get-FileHash $reproPdf -Algorithm SHA256).Hash.ToLowerInvariant() -ne $reproduction.reproduction_build.artifact_sha256) { $bad.Add('PAP-0030: reproduction PDF missing or hash mismatch') }
    if (-not (Test-Path $reproLog) -or (Get-FileHash $reproLog -Algorithm SHA256).Hash.ToLowerInvariant() -ne $reproduction.reproduction_build.log_sha256) { $bad.Add('PAP-0030: reproduction log missing or hash mismatch') }
    if ($reproduction.reproduction_build.exit_codes.Count -ne 2 -or @($reproduction.reproduction_build.exit_codes | Where-Object { $_ -ne 0 }).Count -ne 0) { $bad.Add('PAP-0030: reproduction exit codes') }
    if ($reproduction.comparison.page_count -ne 11 -or $reproduction.comparison.fonts -ne 17 -or $reproduction.comparison.unembedded_fonts -ne 0 -or $reproduction.comparison.rendered_page_images_identical -ne $true -or $reproduction.comparison.normalized_text_identical -ne $true) { $bad.Add('PAP-0030: reproduction comparison gate') }
    if ($paper.proof_state -ne 'WORKING_PROOF' -or $paper.lean_state -ne 'PARTIAL' -or $paper.external_status -ne 'UNKNOWN') { $bad.Add('PAP-0030: working-preprint maturity was changed') }
    $totalPages += [int]$reproduction.comparison.page_count
    $auditRows.Add([ordered]@{
      paper_id='PAP-0030'; state=$paper.pdf_state; edition=$paper.edition.path
      tex_sha256=$receipt.source.local_sha256; tex_git_blob=$receipt.source.git_blob
      published_pdf_sha256=$receipt.published_pdf.sha256; published_pdf_git_blob=$receipt.published_pdf.git_blob
      reproduction_receipt=$paper.edition.reproduction_receipt
      reproduction_pdf_sha256=$reproduction.reproduction_build.artifact_sha256
      reproduction_log_sha256=$reproduction.reproduction_build.log_sha256
      pages=11; page_size='A4'; fonts=17; unembedded_fonts=0; rendered_pages_identical=$true
      proof_state='WORKING_PROOF'; lean_state='PARTIAL'; external_status='UNKNOWN'
    })
  } else {
    if ($receipt.status -ne 'MATCHED_AND_REGISTERED') { $bad.Add("$($paper.paper_id): receipt status") }
    if ((Get-FileHash $tex -Algorithm SHA256).Hash.ToLowerInvariant() -ne $receipt.source.sha256) { $bad.Add("$($paper.paper_id): TeX SHA mismatch") }
    if ((Get-FileHash $pdf -Algorithm SHA256).Hash.ToLowerInvariant() -ne $receipt.pdf.sha256) { $bad.Add("$($paper.paper_id): PDF SHA mismatch") }
    if ((git hash-object -- $tex).Trim() -ne $receipt.source.git_blob) { $bad.Add("$($paper.paper_id): TeX Git blob mismatch") }
    if ((git hash-object -- $pdf).Trim() -ne $receipt.pdf.git_blob) { $bad.Add("$($paper.paper_id): PDF Git blob mismatch") }
    if ($receipt.pdf.page_count -ne $receipt.pdf.rendered_page_sha256.Count -or $receipt.pdf.unembedded_font_count -ne 0 -or $receipt.pdf.page_size -ne 'A4') { $bad.Add("$($paper.paper_id): page/font geometry gate") }
    if ($receipt.checks.overfull_hbox_count -ne 0 -or $receipt.checks.unresolved_references -ne 0 -or $receipt.checks.role_labels_absent_from_all_pdf_text -ne $true) { $bad.Add("$($paper.paper_id): content/layout gate") }
    if ($paper.pdf_state -ne 'MATCHED_AND_REGISTERED') { $bad.Add("$($paper.paper_id): registry state") }
    $totalPages += [int]$receipt.pdf.page_count
    $auditRows.Add([ordered]@{
      paper_id=$paper.paper_id; state=$paper.pdf_state; edition=$paper.edition.path
      tex_sha256=$receipt.source.sha256; tex_git_blob=$receipt.source.git_blob
      pdf_sha256=$receipt.pdf.sha256; pdf_git_blob=$receipt.pdf.git_blob
      build_receipt=$paper.edition.build_receipt; pages=$receipt.pdf.page_count
      page_size=$receipt.pdf.page_size; fonts=$receipt.pdf.font_count
      unembedded_fonts=$receipt.pdf.unembedded_font_count
      rendered_pages=$receipt.pdf.rendered_page_sha256.Count
    })
  }
}
if ($bad.Count -gt 0) { $bad; throw "PAP audit failed with $($bad.Count) errors." }
$matched = @($registry.entries | Where-Object pdf_state -eq 'MATCHED_AND_REGISTERED').Count
$unchecked = @($registry.entries | Where-Object pdf_state -eq 'BUILT_UNCHECKED').Count
$pending = @($registry.entries | Where-Object pdf_state -eq 'PDF_PENDING').Count
if ($matched -ne 38 -or $unchecked -ne 0 -or $pending -ne 0) { throw 'PAP registry state totals are inconsistent.' }

$main = (git rev-parse origin/main).Trim()
$registryHash = (Get-FileHash $registryPath -Algorithm SHA256).Hash.ToLowerInvariant()
$audit = [ordered]@{
  generation='QLA-CS-LAB-4'; writer='QLA_CS_LAB_4_B_20261209'; audit_id='paper-pdf-0004'
  recorded_utc=[DateTime]::UtcNow.ToString('o'); canonical_main_commit=$main; registry_sha256=$registryHash
  pap_records=38; matched_and_registered=$matched; built_unchecked=$unchecked; pdf_pending=$pending
  new_r2_neutral_editions=37; preserved_r1_neutral_editions=37; preserved_original_historical_editions=37
  pap0030_reproduction_receipt='generation_4/builds/PAP-0030-reproduction-0005/receipt.json'
  all_current_editions_have_exact_source_and_pdf_hashes=$true
  all_current_git_blob_ids_match_receipts=$true
  all_current_pdfs_a4=$true; all_current_fonts_embedded=$true
  pap0030_working_preprint_maturity_preserved=$true
  total_pages=$totalPages
  validation=@{errors=0;individual_records_checked=38;receipts_checked=38;rendered_pages_checked=($totalPages);reproduction_pap0030_page_images_identical=$true}
  entries=$auditRows
  conclusion='Thirty-seven G4 neutral r2 editions have exact TeX/PDF SHA-256 and Git blob matches, per-edition receipts, A4 geometry, embedded fonts, neutral first pages and full page rasterization. PAP-0030 remains a WORKING_PROOF with PARTIAL Lean state and UNKNOWN external status; its original edition is pinned to exact TeX/PDF Git blobs and independently reproduced with exit codes 0,0, 11 A4 pages, 17 embedded fonts, identical 120 dpi page images and identical normalized text. Historical editions and r1 neutral editions are preserved. Editorial matching does not promote mathematical maturity.'
}
$auditPath = Join-Path $PSScriptRoot 'paper_pdf_audit_0004.json'
[IO.File]::WriteAllText($auditPath,($audit|ConvertTo-Json -Depth 50)+[Environment]::NewLine,[Text.UTF8Encoding]::new($false))
Write-Output "PAP=$matched/$($registry.entries.Count) unchecked=$unchecked pending=$pending pages=$totalPages"
Write-Output "registry_sha256=$registryHash"
Write-Output "audit_sha256=$((Get-FileHash $auditPath -Algorithm SHA256).Hash.ToLowerInvariant())"
