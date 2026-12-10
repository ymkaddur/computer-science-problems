$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$sourceDir = Join-Path $root 'papers/reverse_hierarchical_entropy/editions/20261209'
$buildDir = Join-Path $PSScriptRoot 'builds/PAP-0030-reproduction-0005'
$oldReceipt = Get-Content -LiteralPath (Join-Path $sourceDir 'build_receipt_g4_0001.json') -Raw -Encoding UTF8 | ConvertFrom-Json
if (Test-Path $buildDir) { throw 'PAP-0030 reproduction-0003 directory already exists.' }
$source = Join-Path $sourceDir 'main.tex'
$publishedPdf = Join-Path $sourceDir 'main.pdf'
if ((git hash-object -- $source).Trim() -ne $oldReceipt.source.git_blob) { throw 'Pinned TeX Git blob mismatch.' }
if ((git hash-object -- $publishedPdf).Trim() -ne $oldReceipt.published_pdf.git_blob) { throw 'Published PDF Git blob mismatch.' }
if ((Get-FileHash $source -Algorithm SHA256).Hash.ToLowerInvariant() -ne $oldReceipt.source.local_sha256) { throw 'Pinned TeX working-byte SHA-256 mismatch.' }
if ((Get-FileHash $publishedPdf -Algorithm SHA256).Hash.ToLowerInvariant() -ne $oldReceipt.published_pdf.sha256) { throw 'Published PDF SHA-256 mismatch.' }
New-Item -ItemType Directory -Force -Path $buildDir | Out-Null
Copy-Item -LiteralPath $source -Destination (Join-Path $buildDir 'main.tex')
$epoch = [int64]$oldReceipt.reproduction_build.source_date_epoch
$env:SOURCE_DATE_EPOCH = [string]$epoch
$env:FORCE_SOURCE_DATE = '1'
$engine = (& pdflatex --version | Select-Object -First 1)
$exitCodes = @()
Push-Location $buildDir
try {
  foreach ($pass in 1..2) {
    & pdflatex --disable-installer -interaction=nonstopmode -halt-on-error -file-line-error main.tex 2>&1 | Out-File -FilePath ("pdflatex-pass-$pass.stdout.log") -Encoding utf8
    $code = $LASTEXITCODE; $exitCodes += $code
    if ($code -ne 0) { throw "PAP-0030 reproduction pass $pass failed with exit $code." }
  }
  $pdf = Join-Path $buildDir 'main.pdf'
  $info = @(pdfinfo $pdf)
  if ($LASTEXITCODE -ne 0) { throw 'pdfinfo failed' }
  $pages = [int](($info | Where-Object { $_ -match '^Pages:' } | Select-Object -First 1) -replace '^Pages:\s*','')
  $size = $info | Where-Object { $_ -match '^Page size:' } | Select-Object -First 1
  if ($pages -ne 11 -or $size -notmatch 'A4') { throw 'PAP-0030 page count or A4 check failed.' }
  $fonts = @(pdffonts $pdf | Select-Object -Skip 2 | Where-Object { $_ -match '\S' })
  $unembedded = @($fonts | Where-Object { $_ -notmatch '\byes\b' }).Count
  if ($fonts.Count -ne 17 -or $unembedded -ne 0) { throw 'PAP-0030 font embedding check failed.' }
  $renderDir = Join-Path $buildDir 'rendered_pages'
  New-Item -ItemType Directory -Force -Path $renderDir | Out-Null
  & pdftoppm -r 120 -png $pdf (Join-Path $renderDir 'page') | Out-Null
  if ($LASTEXITCODE -ne 0) { throw 'pdftoppm failed' }
  $images = @(Get-ChildItem -LiteralPath $renderDir -Filter '*.png' | Sort-Object Name)
  if ($images.Count -ne $pages) { throw 'Rendered page count mismatch.' }
  $imageHashes = @($images | ForEach-Object { (Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant() })
  if (($imageHashes -join ',') -ne ($oldReceipt.comparison.page_image_sha256 -join ',')) { throw 'Rendered page hashes differ from the previously audited 120 dpi pages.' }
  $text = (& pdftotext -layout -nopgbrk $pdf -) -join [Environment]::NewLine
  $publishedText = (& pdftotext -layout -nopgbrk $publishedPdf -) -join [Environment]::NewLine
  if ($text -ne $publishedText) { throw 'Normalized PDF text differs from published PDF.' }
  $logPath = Join-Path $buildDir 'main.log'
  $log = Get-Content -LiteralPath $logPath -Raw
  $undefined = ([regex]::Matches($log,'undefined references|Citation .* undefined|Reference .* undefined')).Count
  $overfull = ([regex]::Matches($log,'Overfull \\hbox')).Count
  if ($undefined -ne 0 -or $overfull -ne 0) { throw 'Unresolved reference or overfull box found.' }
  $pdfHash = (Get-FileHash $pdf -Algorithm SHA256).Hash.ToLowerInvariant()
  $receipt = [ordered]@{
    paper_id='PAP-0030'; receipt_id='G4-BUILD-0002'; status='MATCHED_AND_REGISTERED'
    source=@{path='papers/reverse_hierarchical_entropy/editions/20261209/main.tex';git_blob=$oldReceipt.source.git_blob;working_sha256=$oldReceipt.source.local_sha256;published_source_sha256=$oldReceipt.source.published_source_sha256}
    published_pdf=@{path='papers/reverse_hierarchical_entropy/editions/20261209/main.pdf';git_blob=$oldReceipt.published_pdf.git_blob;sha256=$oldReceipt.published_pdf.sha256}
    reproduction_build=@{artifact='generation_4/builds/PAP-0030-reproduction-0005/main.pdf';artifact_sha256=$pdfHash;artifact_bytes=(Get-Item $pdf).Length;log='generation_4/builds/PAP-0030-reproduction-0005/main.log';log_sha256=(Get-FileHash $logPath -Algorithm SHA256).Hash.ToLowerInvariant();exit_codes=$exitCodes;engine=$engine;source_date_epoch=$epoch;package_installation='DISABLED';command='pdflatex --disable-installer -interaction=nonstopmode -halt-on-error -file-line-error main.tex (run twice)'}
    comparison=@{page_count=$pages;page_size='A4';fonts=$fonts.Count;unembedded_fonts=$unembedded;raster_dpi=120;page_image_sha256=$imageHashes;rendered_page_images_identical=$true;normalized_text_identical=$true;byte_identical=($pdfHash -eq $oldReceipt.reproduction_build.artifact_sha256)}
    diagnostics=@{undefined_reference_or_citation_count=$undefined;overfull_hbox_count=$overfull;underfull_hbox_count=([regex]::Matches($log,'Underfull \\hbox')).Count}
    note='Independent G4 reproduction of the exact pinned PAP-0030 TeX source. Historical TeX/PDF edition is untouched. The previously referenced reproduction-0002 artifact was absent from the current worktree; reproduction-0003 and 0004 are preserved as failed audit-script attempts; this receipt provides a present, independently hashed reproduction-0005 artifact.'
  }
  [IO.File]::WriteAllText((Join-Path $buildDir 'receipt.json'),($receipt|ConvertTo-Json -Depth 30)+[Environment]::NewLine,[Text.UTF8Encoding]::new($false))
  Remove-Item -LiteralPath $renderDir -Recurse -Force
  Write-Output "PAP-0030 REPRODUCED pages=$pages pdf_sha256=$pdfHash exit_codes=$($exitCodes -join ',')"
} finally { Pop-Location }
