$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$id = 'PAP-0009'
$dir = Join-Path $root 'papers/deterministic_expander_uniformity/editions/20261209_g4_neutral_r2'
$texPath = Join-Path $dir 'main.tex'
$pdfPath = Join-Path $dir 'main.pdf'
$logPath = Join-Path $dir 'main.log'
if (-not (Test-Path $texPath) -or -not (Test-Path $pdfPath) -or -not (Test-Path $logPath)) { throw 'PAP-0009 failed first r2 build is not present.' }
$attemptDir = Join-Path $dir 'build_attempts/0001_overfull_hbox'
if (Test-Path $attemptDir) { throw 'PAP-0009 build-attempt archive already exists.' }
New-Item -ItemType Directory -Force -Path $attemptDir | Out-Null
foreach ($file in @('main.tex','main.pdf','main.log')) { Copy-Item -LiteralPath (Join-Path $dir $file) -Destination (Join-Path $attemptDir $file) }
$oldAttempt = [ordered]@{
  attempt='0001'; status='BUILD_FAILED_OVERFULL_HBOX'; source_sha256=(Get-FileHash (Join-Path $attemptDir 'main.tex') -Algorithm SHA256).Hash.ToLowerInvariant()
  pdf_sha256=(Get-FileHash (Join-Path $attemptDir 'main.pdf') -Algorithm SHA256).Hash.ToLowerInvariant()
  log_sha256=(Get-FileHash (Join-Path $attemptDir 'main.log') -Algorithm SHA256).Hash.ToLowerInvariant()
  pdflatex_exit_codes=@(0,0,0); overfull_hbox_count=1; largest_overfull_pt=2.00955
  note='The first r2 build compiled but failed the professional-layout gate due to a 2.00955pt overfull box in the long TV-to-Q paragraph. Preserved here; no MATCHED_AND_REGISTERED credit.'
}
[IO.File]::WriteAllText((Join-Path $attemptDir 'attempt_receipt.json'), ($oldAttempt | ConvertTo-Json -Depth 10) + "`n", [Text.UTF8Encoding]::new($false))

$tex = [IO.File]::ReadAllText($texPath)
$tex = [regex]::Replace($tex, '(\\emergencystretch\}\{)3em(\})', { param($m) $m.Groups[1].Value + '10em' + $m.Groups[2].Value }, 1)
if ($tex -notmatch '\\emergencystretch\}\{10em\}') { throw 'Failed to set PAP-0009 emergencystretch to 10em.' }
[IO.File]::WriteAllText($texPath, $tex, [Text.UTF8Encoding]::new($false))
$texHash = (Get-FileHash $texPath -Algorithm SHA256).Hash.ToLowerInvariant()
$texBlob = (git hash-object -- $texPath).Trim()
$env:SOURCE_DATE_EPOCH = [string]([DateTimeOffset]::new(2026,12,9,22,0,0,[TimeSpan]::Zero).ToUnixTimeSeconds())
$env:FORCE_SOURCE_DATE = '1'
$engine = (& pdflatex --version | Select-Object -First 1)
$exitCodes = @()
Push-Location $dir
try {
  foreach ($i in 1..3) {
    $out = & pdflatex --disable-installer -interaction=nonstopmode -halt-on-error -file-line-error main.tex 2>&1
    $exit = $LASTEXITCODE; $exitCodes += $exit
    if ($exit -ne 0) { $out | Select-Object -Last 60; throw "PAP-0009 pdflatex pass $i failed." }
  }
  $info = @(pdfinfo $pdfPath)
  if ($LASTEXITCODE -ne 0) { throw 'pdfinfo failed' }
  $pages = [int](($info | Where-Object { $_ -match '^Pages:' } | Select-Object -First 1) -replace '^Pages:\s*','')
  $pageSize = $info | Where-Object { $_ -match '^Page size:' } | Select-Object -First 1
  if ($pages -ne 5 -or $pageSize -notmatch 'A4') { throw 'PAP-0009 page count/A4 check failed' }
  $fonts = @(pdffonts $pdfPath | Select-Object -Skip 2 | Where-Object { $_ -match '\S' })
  $unembedded = @($fonts | Where-Object { $_ -notmatch '\byes\b' }).Count
  if ($fonts.Count -eq 0 -or $unembedded -gt 0) { throw 'PAP-0009 font embedding check failed' }
  $first = (& pdftotext -f 1 -l 1 -layout $pdfPath -) -join ' '
  $allText = (& pdftotext -layout -nopgbrk $pdfPath -) -join ' '
  if ($first -match 'Researcher [A-F]|AI-assisted|Generation [23]' -or $allText -match 'Researcher [A-F]|AI-assisted|Generation [23]') { throw 'PAP-0009 neutral byline/text check failed' }
  $log = Get-Content -LiteralPath $logPath -Raw
  $overfull = ([regex]::Matches($log, 'Overfull \\hbox')).Count
  if ($overfull -ne 0) { throw "PAP-0009 still has $overfull overfull hboxes" }
  if ($log -match 'undefined references|Citation .* undefined|Reference .* undefined') { throw 'PAP-0009 unresolved references' }
  $renderDir = Join-Path $dir 'rendered_pages'
  New-Item -ItemType Directory -Force -Path $renderDir | Out-Null
  & pdftoppm -r 100 -png $pdfPath (Join-Path $renderDir 'page') | Out-Null
  if ($LASTEXITCODE -ne 0) { throw 'PAP-0009 pdftoppm failed' }
  $images = @(Get-ChildItem -LiteralPath $renderDir -Filter '*.png' | Sort-Object Name)
  if ($images.Count -ne $pages) { throw 'PAP-0009 raster page count mismatch' }
  $imageHashes = @($images | ForEach-Object { (Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant() })
  Remove-Item -LiteralPath $renderDir -Recurse -Force
  $pdfHash = (Get-FileHash $pdfPath -Algorithm SHA256).Hash.ToLowerInvariant()
  $pdfBlob = (git hash-object -- $pdfPath).Trim()
  $receipt = [ordered]@{
    paper_id=$id; edition='20261209_g4_neutral_r2'; status='MATCHED_AND_REGISTERED'; built_utc=[DateTime]::UtcNow.ToString('o')
    source=@{path='papers/deterministic_expander_uniformity/editions/20261209_g4_neutral_r2/main.tex';sha256=$texHash;git_blob=$texBlob;previous_neutral_source_sha256=$oldAttempt.source_sha256}
    build=@{engine=$engine;command='pdflatex --disable-installer -interaction=nonstopmode -halt-on-error -file-line-error main.tex x3; package installation disabled';exit_codes=$exitCodes;source_date_epoch=$env:SOURCE_DATE_EPOCH;package_installation='DISABLED';log_sha256=(Get-FileHash $logPath -Algorithm SHA256).Hash.ToLowerInvariant()}
    pdf=@{path='papers/deterministic_expander_uniformity/editions/20261209_g4_neutral_r2/main.pdf';sha256=$pdfHash;git_blob=$pdfBlob;bytes=(Get-Item $pdfPath).Length;page_count=$pages;page_size='A4';font_count=$fonts.Count;unembedded_font_count=$unembedded;rendered_page_sha256=$imageHashes;rendered_dpi=100}
    checks=@{pdfinfo=$true;pdffonts=$true;all_fonts_embedded=$true;first_page_author_neutral=$true;role_labels_absent_from_all_pdf_text=$true;unresolved_references=0;overfull_hbox_count=0;all_pages_rasterized=$true;page_count_matches=$true}
    note='r2 source adjusts only the LaTeX emergency stretch from 3em to 10em to remove a 2pt overfull box; mathematical content and byline are unchanged. Failed first build preserved under build_attempts/0001_overfull_hbox.'
  }
  [IO.File]::WriteAllText((Join-Path $dir 'build_receipt.json'), ($receipt | ConvertTo-Json -Depth 30) + "`n", [Text.UTF8Encoding]::new($false))
  Write-Output "PAP-0009 MATCHED_AND_REGISTERED pages=$pages source_sha256=$texHash pdf_sha256=$pdfHash"
} finally { Pop-Location }
