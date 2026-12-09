$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$papers = Join-Path $root 'papers'
$receipts = @(Get-ChildItem -LiteralPath $papers -Recurse -File -Filter 'build_receipt.json' | Where-Object FullName -match '20261209_g4_neutral')
if ($receipts.Count -ne 37) { throw "Expected 37 neutral build receipts, found $($receipts.Count)." }
$rows = @()
foreach ($file in $receipts) {
  $receipt = Get-Content -LiteralPath $file.FullName -Raw -Encoding UTF8 | ConvertFrom-Json
  $dir = $file.Directory.FullName
  $tex = Join-Path $dir 'main.tex'
  $pdf = Join-Path $dir 'main.pdf'
  if (-not (Test-Path $tex) -or -not (Test-Path $pdf)) { throw "Missing source or PDF for $($receipt.paper_id)." }
  $texHash = (Get-FileHash $tex -Algorithm SHA256).Hash.ToLowerInvariant()
  $pdfHash = (Get-FileHash $pdf -Algorithm SHA256).Hash.ToLowerInvariant()
  if ($texHash -ne $receipt.source.sha256 -or $pdfHash -ne $receipt.pdf.sha256) { throw "Hash mismatch for $($receipt.paper_id)." }
  $info = @(pdfinfo $pdf)
  if ($LASTEXITCODE -ne 0) { throw "pdfinfo failed for $($receipt.paper_id)." }
  $pages = [int](($info | Where-Object { $_ -match '^Pages:' } | Select-Object -First 1) -replace '^Pages:\s*','')
  $pageSize = $info | Where-Object { $_ -match '^Page size:' } | Select-Object -First 1
  if ($pages -ne $receipt.pdf.page_count -or $pageSize -notmatch 'A4') { throw "Page count or A4 mismatch for $($receipt.paper_id)." }
  $fontRows = @(pdffonts $pdf | Select-Object -Skip 2 | Where-Object { $_ -match '\S' })
  $unembedded = @($fontRows | Where-Object { $_ -notmatch '\byes\b' }).Count
  if ($unembedded -gt 0 -or $fontRows.Count -ne $receipt.pdf.font_count) { throw "Font embedding mismatch for $($receipt.paper_id)." }
  $first = (& pdftotext -f 1 -l 1 -layout $pdf -) -join ' '
  if ($first -match 'Researcher [A-F]|AI-assisted|Generation [23]') { throw "Non-neutral first page for $($receipt.paper_id)." }
  $allText = (& pdftotext -layout -nopgbrk $pdf -) -join ' '
  if ($allText -match 'Researcher [A-F]|AI-assisted|Generation [23]') { throw "Internal role label remains in PDF for $($receipt.paper_id)." }
  $renderDir = Join-Path $dir 'rendered_pages'
  if (-not (Test-Path $renderDir)) { New-Item -ItemType Directory -Force -Path $renderDir | Out-Null }
  $images = @(Get-ChildItem -LiteralPath $renderDir -Filter '*.png' | Sort-Object Name)
  if ($images.Count -ne $pages) {
    Get-ChildItem -LiteralPath $renderDir -File -Filter '*.png' | Remove-Item -Force
    & pdftoppm -r 100 -png $pdf (Join-Path $renderDir 'page') | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "Rasterization failed for $($receipt.paper_id)." }
    $images = @(Get-ChildItem -LiteralPath $renderDir -Filter '*.png' | Sort-Object Name)
  }
  if ($images.Count -ne $pages) { throw "Rendered page count mismatch for $($receipt.paper_id)." }
  $imageHashes = @($images | ForEach-Object { (Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant() })
  $receipt.pdf | Add-Member -NotePropertyName rendered_page_sha256 -NotePropertyValue $imageHashes -Force
  $receipt.pdf | Add-Member -NotePropertyName rendered_dpi -NotePropertyValue 100 -Force
  $receipt.checks | Add-Member -NotePropertyName all_pages_rasterized -NotePropertyValue $true -Force
  $receipt.checks | Add-Member -NotePropertyName role_labels_absent_from_all_pdf_text -NotePropertyValue $true -Force
  $receipt.checks | Add-Member -NotePropertyName all_fonts_embedded -NotePropertyValue $true -Force
  [IO.File]::WriteAllText($file.FullName, ($receipt | ConvertTo-Json -Depth 30) + "`n", [Text.UTF8Encoding]::new($false))
  $rows += [pscustomobject]@{paper_id=$receipt.paper_id;pages=$pages;fonts=$fontRows.Count;unembedded=$unembedded;source_sha256=$texHash;pdf_sha256=$pdfHash;source_git_blob=$receipt.source.git_blob;pdf_git_blob=$receipt.pdf.git_blob;rendered_pages=$images.Count;first_page_neutral=$true;all_text_neutral=$true;status='MATCHED_AND_REGISTERED'}
}
$rows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot 'neutral_edition_audit.csv')
Write-Output "neutral_editions=$($rows.Count)"
Write-Output "total_pages=$(($rows | Measure-Object pages -Sum).Sum)"
Write-Output "fully_embedded=$( @($rows | Where-Object unembedded -eq 0).Count )"
Write-Output "rendered_pages=$(($rows | Measure-Object rendered_pages -Sum).Sum)"
Write-Output 'NEUTRAL EDITION AUDIT PASS'
