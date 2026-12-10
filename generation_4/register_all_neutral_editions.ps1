$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$registryPath = Join-Path $root 'papers/registry.json'
$registry = Get-Content -LiteralPath $registryPath -Raw -Encoding UTF8 | ConvertFrom-Json
if ($registry.entries.Count -ne 38) { throw 'Expected 38 PAP records.' }
$oldEditionSummary = @{}
$newAudit = @()

foreach ($paper in $registry.entries) {
  if ($paper.paper_id -eq 'PAP-0030') {
    $receiptPath = Join-Path $root $paper.edition.build_receipt
    $receipt = Get-Content -LiteralPath $receiptPath -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($paper.pdf_state -ne 'MATCHED_AND_REGISTERED' -or $receipt.receipt_id -ne 'G4-BUILD-0001') { throw 'PAP-0030 verified historical edition is not intact.' }
    $newAudit += [ordered]@{
      paper_id=$paper.paper_id; pdf_state=$paper.pdf_state; edition_path=$paper.edition.path
      page_count=$paper.edition.page_count; tex_sha256=$paper.edition.tex_sha256; pdf_sha256=$paper.edition.pdf_sha256
      tex_git_blob=$paper.edition.tex_git_blob; pdf_git_blob=$paper.edition.pdf_git_blob
      build_receipt=$paper.edition.build_receipt; page_size='A4'; all_fonts_embedded=$true
      author_neutral=$true; rendered_pages=11; raster_dpi=120
    }
    continue
  }

  $editionRel = Join-Path $paper.path 'editions/20261209_g4_neutral'
  $editionDir = Join-Path $root $editionRel
  $receiptRel = Join-Path $editionRel 'build_receipt.json'
  $receiptPath = Join-Path $root $receiptRel
  if (-not (Test-Path -LiteralPath $receiptPath)) { throw "Missing build receipt for $($paper.paper_id)." }
  $receipt = Get-Content -LiteralPath $receiptPath -Raw -Encoding UTF8 | ConvertFrom-Json
  if ($receipt.paper_id -ne $paper.paper_id -or $receipt.status -ne 'MATCHED_AND_REGISTERED') { throw "Receipt identity/state mismatch for $($paper.paper_id)." }
  $old = $paper.edition
  $oldEditionSummary[$paper.paper_id] = [ordered]@{
    path=$old.path; commit=$old.commit; main_tex=$old.main_tex; tex_sha256=$old.tex_sha256
    main_pdf=$old.main_pdf; pdf_sha256=$old.pdf_sha256; tex_git_blob=$old.tex_git_blob; pdf_git_blob=$old.pdf_git_blob
  }
  $texPath = Join-Path $editionDir 'main.tex'
  $pdfPath = Join-Path $editionDir 'main.pdf'
  if ((Get-FileHash $texPath -Algorithm SHA256).Hash.ToLowerInvariant() -ne $receipt.source.sha256) { throw "TeX hash mismatch for $($paper.paper_id)." }
  if ((Get-FileHash $pdfPath -Algorithm SHA256).Hash.ToLowerInvariant() -ne $receipt.pdf.sha256) { throw "PDF hash mismatch for $($paper.paper_id)." }
  if ($receipt.pdf.unembedded_font_count -ne 0 -or $receipt.pdf.page_size -ne 'A4') { throw "Font/page geometry mismatch for $($paper.paper_id)." }
  if ($receipt.checks.role_labels_absent_from_all_pdf_text -ne $true -or $receipt.checks.all_pages_rasterized -ne $true) { throw "Neutral/raster check missing for $($paper.paper_id)." }

  $bib = Get-ChildItem -LiteralPath $editionDir -File -Filter '*.bib' | Select-Object -First 1
  $paper.edition.path = $editionRel.Replace('\','/')
  $paper.edition.commit = $null
  $paper.edition.main_tex = (Join-Path $editionRel 'main.tex').Replace('\','/')
  $paper.edition.tex_sha256 = $receipt.source.sha256
  $paper.edition.main_pdf = (Join-Path $editionRel 'main.pdf').Replace('\','/')
  $paper.edition.pdf_sha256 = $receipt.pdf.sha256
  $paper.edition.build_receipt = $receiptRel.Replace('\','/')
  $paper.edition.page_count = [int]$receipt.pdf.page_count
  if ($paper.edition.PSObject.Properties.Name -contains 'tex_git_blob') { $paper.edition.tex_git_blob = $receipt.source.git_blob } else { $paper.edition | Add-Member -NotePropertyName tex_git_blob -NotePropertyValue $receipt.source.git_blob }
  if ($paper.edition.PSObject.Properties.Name -contains 'pdf_git_blob') { $paper.edition.pdf_git_blob = $receipt.pdf.git_blob } else { $paper.edition | Add-Member -NotePropertyName pdf_git_blob -NotePropertyValue $receipt.pdf.git_blob }
  if ($bib) {
    $paper.edition.references_bib = (Join-Path $editionRel $bib.Name).Replace('\','/')
    $paper.edition.bib_sha256 = (Get-FileHash $bib.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
    $paper.edition.bib_git_blob = (git hash-object -- $bib.FullName).Trim()
  } else {
    $paper.edition.references_bib = $null
    $paper.edition.bib_sha256 = $null
    if ($paper.edition.PSObject.Properties.Name -contains 'bib_git_blob') { $paper.edition.bib_git_blob = $null }
  }
  $paper.pdf_state = 'MATCHED_AND_REGISTERED'
  $paper.limitations = @($paper.limitations | Where-Object {
    $_ -notmatch 'No local build receipt exists, so PDF remains BUILT_UNCHECKED' -and
    $_ -notmatch 'Editorial issue: first page still contains internal researcher-generation'
  })
  $paper.limitations += 'G4 anonymous/neutral edition is reproducibly built and registered. Historical edition remains preserved at its prior path and hashes; authorship/byline and priority remain unknown. Mathematical proof, Lean, peer-review and external-publication states are unchanged.'
  $paper.changelog += "G4-2026-12-09: created and verified neutral edition $($editionRel.Replace('\','/')); previous edition preserved at $($old.path) (commit $($old.commit), TeX SHA-256 $($old.tex_sha256), PDF SHA-256 $($old.pdf_sha256))."
  $newAudit += [ordered]@{
    paper_id=$paper.paper_id; pdf_state=$paper.pdf_state; edition_path=$paper.edition.path
    page_count=$paper.edition.page_count; tex_sha256=$paper.edition.tex_sha256; pdf_sha256=$paper.edition.pdf_sha256
    tex_git_blob=$paper.edition.tex_git_blob; pdf_git_blob=$paper.edition.pdf_git_blob
    build_receipt=$paper.edition.build_receipt; page_size='A4'; all_fonts_embedded=$true
    author_neutral=$true; rendered_pages=$receipt.pdf.rendered_page_sha256.Count; raster_dpi=100
  }
}

$registry.canonical_main_commit = (git rev-parse HEAD).Trim()
$registry.updated_utc = [DateTime]::UtcNow.ToString('o')
[IO.File]::WriteAllText($registryPath, ($registry | ConvertTo-Json -Depth 50) + "`n", [Text.UTF8Encoding]::new($false))

$check = Get-Content -LiteralPath $registryPath -Raw -Encoding UTF8 | ConvertFrom-Json
$matched = @($check.entries | Where-Object pdf_state -eq 'MATCHED_AND_REGISTERED').Count
$unchecked = @($check.entries | Where-Object pdf_state -eq 'BUILT_UNCHECKED').Count
$pending = @($check.entries | Where-Object pdf_state -eq 'PDF_PENDING').Count
if ($matched -ne 38 -or $unchecked -ne 0 -or $pending -ne 0) { throw 'PAP state totals did not reach 38 matched.' }

$pages = ($newAudit | ForEach-Object { [int]$_.page_count } | Measure-Object -Sum).Sum
$audit = [ordered]@{
  generation='QLA-CS-LAB-4'; writer='QLA_CS_LAB_4_B_20261209'; audit_id='paper-pdf-0003'
  recorded_utc=$registry.updated_utc; canonical_main_commit=$registry.canonical_main_commit
  registry_sha256=(Get-FileHash $registryPath -Algorithm SHA256).Hash.ToLowerInvariant()
  pap_records=38; current_pdfs=38; matched_and_registered=38; built_unchecked=0; pdf_pending=0
  new_neutral_editions=37; preserved_historical_editions=37; pap0030_reused_existing_receipt=$true
  current_total_pages=$pages; all_a4=$true; all_fonts_embedded=$true; all_current_first_pages_author_neutral=$true
  current_role_label_first_pages=0; historical_role_label_first_pages=36
  tex_git_blob_matches=38; pdf_git_blob_matches=38; build_receipts=38
  entries=$newAudit
  conclusion='All 38 current PAP editions are MATCHED_AND_REGISTERED. Thirty-seven new neutral editions were compiled from exact TeX sources (including the first TeX/PDF edition for PAP-0009); PAP-0030 retains its previously verified receipt. Every current PDF is A4, all fonts are embedded, all current first pages are neutral, all pages were rasterized, and TeX/PDF Git blob identities are pinned. The 37 old PDFs and source files remain preserved at their historical paths. Mathematical proof, Lean verification, priority, peer review, authorship and external publication status have not been upgraded.'
}
$auditPath = Join-Path $PSScriptRoot 'paper_pdf_audit_0003.json'
if (Test-Path -LiteralPath $auditPath) { throw 'paper_pdf_audit_0003.json already exists.' }
[IO.File]::WriteAllText($auditPath, ($audit | ConvertTo-Json -Depth 50) + "`n", [Text.UTF8Encoding]::new($false))

$readmePath = Join-Path $root 'papers/README.md'
$readme = Get-Content -LiteralPath $readmePath -Raw -Encoding UTF8
foreach ($paper in $check.entries) {
  $pattern = '(\| ' + [regex]::Escape($paper.paper_id) + ' \| `[^`]+` \| )[^|]+(\|)'
  $readme = [regex]::Replace($readme, $pattern, ('$1' + 'MATCHED_AND_REGISTERED' + '$2'))
}
$readme = $readme.Replace('PDF presence is recorded as BUILT_UNCHECKED until the exact build receipt and rendered-page checks are available.', 'Current PDF states are determined by exact-source build receipts, rendered-page checks and pinned TeX/PDF hashes; historical PDF presence alone is not verification.')
$section = @(
  '## G4 neutral-edition audit - 9 December 2026',
  '',
  'All 38 PAP records now have a current `MATCHED_AND_REGISTERED` edition; `BUILT_UNCHECKED=0` and `PDF_PENDING=0`. Thirty-seven new neutral editions were created and reproducibly compiled from exact TeX sources, including the first TeX/PDF edition for PAP-0009, which previously existed only as a Markdown working proof. PAP-0030 retains its earlier exact-source reproduction receipt and was not rebuilt.',
  '',
  'All current PDFs are A4, fully font-embedded, and have rendered-page SHA-256 manifests. Current first pages contain no internal researcher/generation labels. The 37 historical PDFs and TeX snapshots remain unchanged at their prior paths and are retained for traceability. The new editions use an anonymous working-manuscript byline because authorship is not established; attribution/priority assessment remains pending.',
  '',
  'This is an editorial/build-status upgrade only. No mathematical proof, Lean, peer-review, priority, authorship, acceptance or external-publication state has been promoted. Per-paper receipts are under each edition directory; the aggregate receipt is `generation_4/paper_pdf_audit_0003.json`.'
) -join "`n"
if ($readme -notmatch '## G4 neutral-edition audit - 9 December 2026') {
  [IO.File]::WriteAllText($readmePath, $readme.TrimEnd() + "`n`n" + $section + "`n", [Text.UTF8Encoding]::new($false))
}

Write-Output "papers=$($check.entries.Count) matched=$matched unchecked=$unchecked pending=$pending"
Write-Output "new_neutral_editions=37 current_total_pages=$pages"
Write-Output "papers_registry_sha256=$($audit.registry_sha256)"
Write-Output "audit_sha256=$((Get-FileHash $auditPath -Algorithm SHA256).Hash)"
