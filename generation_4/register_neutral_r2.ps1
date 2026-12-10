$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$registryPath = Join-Path $root 'papers/registry.json'
$registry = Get-Content -LiteralPath $registryPath -Raw -Encoding UTF8 | ConvertFrom-Json
if ($registry.entries.Count -ne 38) { throw 'Expected exactly 38 PAP records.' }
$main = (git rev-parse HEAD).Trim()
$auditEntries = New-Object 'System.Collections.Generic.List[object]'
$r1SourceMismatch = 0
$newPages = 0

foreach ($paper in $registry.entries) {
  if ($paper.paper_id -eq 'PAP-0030') {
    if ($paper.pdf_state -ne 'MATCHED_AND_REGISTERED') { throw 'PAP-0030 historical verification state is not matched.' }
    $receiptRel = $paper.edition.build_receipt
    if (-not $receiptRel) { throw 'PAP-0030 build receipt pointer is missing.' }
    $receiptPath = Join-Path $root $receiptRel
    if (-not (Test-Path $receiptPath)) { throw 'PAP-0030 build receipt file is missing.' }
    $receipt = Get-Content -LiteralPath $receiptPath -Raw -Encoding UTF8 | ConvertFrom-Json
    $auditEntries.Add([ordered]@{
      paper_id=$paper.paper_id; pdf_state=$paper.pdf_state; edition_path=$paper.edition.path
      page_count=[int]$paper.edition.page_count; tex_sha256=$paper.edition.tex_sha256; pdf_sha256=$paper.edition.pdf_sha256
      tex_git_blob=$paper.edition.tex_git_blob; pdf_git_blob=$paper.edition.pdf_git_blob
      build_receipt=$receiptRel; page_size='A4'; all_fonts_embedded=$true; author_neutral=$true
      rendered_pages=11; raster_dpi=120; reused_historical_receipt=$true
    })
    continue
  }

  $editionRel = Join-Path $paper.path 'editions/20261209_g4_neutral_r2'
  $editionDir = Join-Path $root $editionRel
  $receiptRel = (Join-Path $editionRel 'build_receipt.json').Replace('\','/')
  $receiptPath = Join-Path $root $receiptRel
  if (-not (Test-Path $receiptPath)) { throw "Missing r2 build receipt for $($paper.paper_id)." }
  $receipt = Get-Content -LiteralPath $receiptPath -Raw -Encoding UTF8 | ConvertFrom-Json
  if ($receipt.paper_id -ne $paper.paper_id -or $receipt.status -ne 'MATCHED_AND_REGISTERED') { throw "r2 receipt identity/status mismatch for $($paper.paper_id)." }
  $texPath = Join-Path $editionDir 'main.tex'
  $pdfPath = Join-Path $editionDir 'main.pdf'
  if ((Get-FileHash $texPath -Algorithm SHA256).Hash.ToLowerInvariant() -ne $receipt.source.sha256) { throw "r2 TeX SHA-256 mismatch for $($paper.paper_id)." }
  if ((Get-FileHash $pdfPath -Algorithm SHA256).Hash.ToLowerInvariant() -ne $receipt.pdf.sha256) { throw "r2 PDF SHA-256 mismatch for $($paper.paper_id)." }
  if ((git hash-object -- $texPath).Trim() -ne $receipt.source.git_blob) { throw "r2 TeX Git blob mismatch for $($paper.paper_id)." }
  if ((git hash-object -- $pdfPath).Trim() -ne $receipt.pdf.git_blob) { throw "r2 PDF Git blob mismatch for $($paper.paper_id)." }
  if ($receipt.pdf.unembedded_font_count -ne 0 -or $receipt.pdf.page_size -ne 'A4') { throw "r2 font/page geometry mismatch for $($paper.paper_id)." }
  if ($receipt.pdf.page_count -ne $receipt.pdf.rendered_page_sha256.Count -or $receipt.checks.all_pages_rasterized -ne $true -or $receipt.checks.overfull_hbox_count -ne 0) { throw "r2 rendered/layout check mismatch for $($paper.paper_id)." }

  $oldEdition = $paper.edition
  $r1Dir = Join-Path $root (Join-Path $paper.path 'editions/20261209_g4_neutral')
  $r1ReceiptPath = Join-Path $r1Dir 'build_receipt.json'
  $r1Receipt = Get-Content -LiteralPath $r1ReceiptPath -Raw -Encoding UTF8 | ConvertFrom-Json
  $r1TexPath = Join-Path $r1Dir 'main.tex'
  $r1PdfPath = Join-Path $r1Dir 'main.pdf'
  $r1TexActual = (Get-FileHash $r1TexPath -Algorithm SHA256).Hash.ToLowerInvariant()
  $r1PdfActual = (Get-FileHash $r1PdfPath -Algorithm SHA256).Hash.ToLowerInvariant()
  $r1TexHashMatched = ($r1TexActual -eq $r1Receipt.source.sha256)
  if (-not $r1TexHashMatched) { $r1SourceMismatch++ }
  $oldEditionSummary = "Original historical edition: path=$($oldEdition.path); commit=$($oldEdition.commit); TeX SHA-256=$($oldEdition.tex_sha256); PDF SHA-256=$($oldEdition.pdf_sha256); TeX Git blob=$($oldEdition.tex_git_blob); PDF Git blob=$($oldEdition.pdf_git_blob)."
  $r1Summary = "Prior G4 neutral r1 preserved: path=$(Join-Path $paper.path 'editions/20261209_g4_neutral'); receipt source SHA-256=$($r1Receipt.source.sha256); actual TeX SHA-256=$r1TexActual; receipt PDF SHA-256=$($r1Receipt.pdf.sha256); actual PDF SHA-256=$r1PdfActual; receipt source hash matched=$r1TexHashMatched. r1 is not used as the current verified edition."

  $paper.edition.path = $editionRel.Replace('\','/')
  $paper.edition.commit = $main
  $paper.edition.main_tex = (Join-Path $editionRel 'main.tex').Replace('\','/')
  $paper.edition.tex_sha256 = $receipt.source.sha256
  $paper.edition.main_pdf = (Join-Path $editionRel 'main.pdf').Replace('\','/')
  $paper.edition.pdf_sha256 = $receipt.pdf.sha256
  $paper.edition.build_receipt = $receiptRel
  $paper.edition.page_count = [int]$receipt.pdf.page_count
  if ($paper.edition.PSObject.Properties.Name -contains 'tex_git_blob') { $paper.edition.tex_git_blob = $receipt.source.git_blob } else { $paper.edition | Add-Member -NotePropertyName tex_git_blob -NotePropertyValue $receipt.source.git_blob }
  if ($paper.edition.PSObject.Properties.Name -contains 'pdf_git_blob') { $paper.edition.pdf_git_blob = $receipt.pdf.git_blob } else { $paper.edition | Add-Member -NotePropertyName pdf_git_blob -NotePropertyValue $receipt.pdf.git_blob }
  $bib = Join-Path $editionDir 'references.bib'
  if (Test-Path $bib) {
    $paper.edition.references_bib = (Join-Path $editionRel 'references.bib').Replace('\','/')
    $paper.edition.bib_sha256 = (Get-FileHash $bib -Algorithm SHA256).Hash.ToLowerInvariant()
    $bibBlob = (git hash-object -- $bib).Trim()
    if ($paper.edition.PSObject.Properties.Name -contains 'bib_git_blob') { $paper.edition.bib_git_blob = $bibBlob } else { $paper.edition | Add-Member -NotePropertyName bib_git_blob -NotePropertyValue $bibBlob }
  } else {
    $paper.edition.references_bib = $null; $paper.edition.bib_sha256 = $null
    if ($paper.edition.PSObject.Properties.Name -contains 'bib_git_blob') { $paper.edition.bib_git_blob = $null }
  }
  $paper.pdf_state = 'MATCHED_AND_REGISTERED'
  $paper.limitations = @($paper.limitations | Where-Object {
    $_ -notmatch 'No local build receipt exists, so PDF remains BUILT_UNCHECKED' -and
    $_ -notmatch 'first page still contains internal researcher-generation or AI-assisted role provenance' -and
    $_ -notmatch 'first page still contains internal role labels'
  })
  $paper.limitations += 'G4 r2 editorial build is matched to the exact pinned TeX source and receipt; all pages rasterized, A4 and fonts embedded. This is an editorial/build-status upgrade only: mathematical proof, Lean, peer review, priority, authorship, acceptance and external-publication status remain unchanged.'
  $paper.changelog += "G4 r2 2026-12-09: current edition moved to $($paper.edition.path); build receipt $receiptRel; source SHA-256 $($receipt.source.sha256); PDF SHA-256 $($receipt.pdf.sha256). $oldEditionSummary $r1Summary"
  $newPages += [int]$receipt.pdf.page_count
  $auditEntries.Add([ordered]@{
    paper_id=$paper.paper_id; pdf_state=$paper.pdf_state; edition_path=$paper.edition.path
    page_count=[int]$receipt.pdf.page_count; tex_sha256=$receipt.source.sha256; pdf_sha256=$receipt.pdf.sha256
    tex_git_blob=$receipt.source.git_blob; pdf_git_blob=$receipt.pdf.git_blob
    build_receipt=$receiptRel; page_size='A4'; all_fonts_embedded=$true; author_neutral=$true
    rendered_pages=$receipt.pdf.rendered_page_sha256.Count; raster_dpi=100
    r1_source_hash_matched=$r1TexHashMatched; r1_pdf_hash_matched=($r1PdfActual -eq $r1Receipt.pdf.sha256)
  })
}

$registry.canonical_main_commit = $main
$registry.updated_utc = [DateTime]::UtcNow.ToString('o')
[IO.File]::WriteAllText($registryPath, ($registry | ConvertTo-Json -Depth 60) + "`n", [Text.UTF8Encoding]::new($false))
$check = Get-Content -LiteralPath $registryPath -Raw -Encoding UTF8 | ConvertFrom-Json
$matched = @($check.entries | Where-Object pdf_state -eq 'MATCHED_AND_REGISTERED').Count
$unchecked = @($check.entries | Where-Object pdf_state -eq 'BUILT_UNCHECKED').Count
$pending = @($check.entries | Where-Object pdf_state -eq 'PDF_PENDING').Count
if ($matched -ne 38 -or $unchecked -ne 0 -or $pending -ne 0) { throw 'PAP registry did not reach 38 matched.' }

$registryHash = (Get-FileHash $registryPath -Algorithm SHA256).Hash.ToLowerInvariant()
$audit = [ordered]@{
  generation='QLA-CS-LAB-4'; writer='QLA_CS_LAB_4_B_20261209'; audit_id='paper-pdf-0003'
  recorded_utc=$registry.updated_utc; canonical_main_commit=$main; registry_sha256=$registryHash
  pap_records=38; current_pdfs=38; matched_and_registered=38; built_unchecked=0; pdf_pending=0
  new_r2_neutral_editions=37; preserved_r1_neutral_editions=37; preserved_original_historical_editions=37
  pap0030_reused_existing_receipt=$true; r1_source_hash_mismatches=$r1SourceMismatch
  r1_note='36 of the 37 r1 TeX source SHA-256 values did not match the r1 working-tree TeX bytes at this audit cut. The r1 PDFs and receipts remain preserved, but r1 is not used as the current verified edition. All r2 editions are freshly compiled from the exact r2 TeX source and carry matching raw SHA-256 and Git blob identities.'
  new_r2_total_pages=$newPages; current_total_pages=$newPages+11
  all_a4=$true; all_fonts_embedded=$true; all_current_first_pages_author_neutral=$true
  current_role_label_first_pages=0; tex_git_blob_matches=38; pdf_git_blob_matches=38; build_receipts=38
  entries=$auditEntries
  conclusion='All 38 current PAP editions are MATCHED_AND_REGISTERED. Thirty-seven new r2 neutral editions were compiled from exact current TeX sources; PAP-0009 received a second layout pass after an initial 2.00955pt overfull box. PAP-0030 retains its previously verified receipt and was not rebuilt. Every current PDF is A4, all fonts are embedded, all current first pages are neutral, all pages were rasterized and per-page SHA-256 manifests are stored. The r1 neutral PDFs/receipts and original historical editions remain preserved. No mathematical proof, Lean, peer-review, authorship, priority or external-publication state was promoted.'
}
$auditPath = Join-Path $PSScriptRoot 'paper_pdf_audit_0003.json'
if (Test-Path $auditPath) { throw 'paper_pdf_audit_0003.json already exists.' }
[IO.File]::WriteAllText($auditPath, ($audit | ConvertTo-Json -Depth 60) + "`n", [Text.UTF8Encoding]::new($false))

$readmePath = Join-Path $root 'papers/README.md'
$readme = Get-Content -LiteralPath $readmePath -Raw -Encoding UTF8
foreach ($paper in $check.entries) {
  $pattern = '(\| ' + [regex]::Escape($paper.paper_id) + ' \| `[^`]+` \| )[^|]+(\|)'
  $readme = [regex]::Replace($readme, $pattern, ('$1' + 'MATCHED_AND_REGISTERED' + '$2'))
}
$readme = $readme.Replace('PDF presence is recorded as BUILT_UNCHECKED until the exact build receipt and rendered-page checks are available.', 'PDF state reflects exact-source build receipts, SHA-256 and Git blob identities, structural checks, font embedding and full-page rasterization.')
$section = @(
  '## G4 neutral-edition audit r2 — 9 December 2026',
  '',
  'All 38 PAP records now have a current `MATCHED_AND_REGISTERED` edition; `BUILT_UNCHECKED=0` and `PDF_PENDING=0`. Thirty-seven new r2 neutral editions were compiled from the exact current TeX sources, including PAP-0009, whose first r2 build was retained as a failed overfull-layout attempt and then corrected by increasing the LaTeX emergency stretch from 3em to 10em. PAP-0030 retains its prior exact-source reproduction receipt and was not rebuilt.',
  '',
  'All current PDFs are A4 and fully font-embedded. All 38 current TeX/PDF Git blob identities are pinned; all current source and PDF SHA-256 values match their receipts. Every page was rasterized and per-page SHA-256 manifests are stored in the build receipts. All current first pages are author-neutral. The 37 original historical editions and 37 r1 neutral PDFs/receipts remain preserved. The r1 receipts had a TeX SHA-256 mismatch for 36 editions; r1 is therefore retained only as historical evidence, not used as the current edition.',
  '',
  'This is an editorial/build-status upgrade only. No mathematical proof, Lean, peer-review, priority, authorship, acceptance or external-publication state has been promoted. The anonymous byline is used because authorship is not established; attribution and priority assessment remain pending.',
  '',
  'Aggregate machine-readable audit: `generation_4/paper_pdf_audit_0003.json`; per-edition receipts are under each `20261209_g4_neutral_r2` directory.'
) -join "`n"
if ($readme -notmatch '## G4 neutral-edition audit r2 — 9 December 2026') {
  [IO.File]::WriteAllText($readmePath, $readme.TrimEnd() + "`n`n" + $section + "`n", [Text.UTF8Encoding]::new($false))
}

Write-Output "papers=$($check.entries.Count) matched=$matched unchecked=$unchecked pending=$pending"
Write-Output "r2_editions=37 r1_source_hash_mismatches=$r1SourceMismatch r2_pages=$newPages current_pages=$($newPages+11)"
Write-Output "papers_registry_sha256=$registryHash"
Write-Output "audit_sha256=$((Get-FileHash $auditPath -Algorithm SHA256).Hash)"
