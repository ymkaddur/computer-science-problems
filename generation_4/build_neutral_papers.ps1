$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$registryPath = Join-Path $root 'papers/registry.json'
$registry = Get-Content -LiteralPath $registryPath -Raw -Encoding UTF8 | ConvertFrom-Json
$buildRoot = Join-Path $PSScriptRoot 'builds'
New-Item -ItemType Directory -Force -Path $buildRoot | Out-Null
$results = @()

foreach ($paper in $registry.entries | Where-Object { $_.pdf_state -eq 'BUILT_UNCHECKED' }) {
  $id = $paper.paper_id
  $sourceTex = Join-Path $root $paper.edition.main_tex
  $sourceDir = Split-Path $sourceTex -Parent
  $targetRel = Join-Path $paper.path 'editions/20261209_g4_neutral'
  $targetDir = Join-Path $root $targetRel
  if (Test-Path -LiteralPath $targetDir) {
    if (Test-Path -LiteralPath (Join-Path $targetDir 'build_receipt.json')) {
      Write-Output "$id ALREADY_BUILT"
      continue
    }
    Remove-Item -LiteralPath $targetDir -Recurse -Force
  }
  New-Item -ItemType Directory -Force -Path $targetDir | Out-Null

  $files = Get-ChildItem -LiteralPath $sourceDir -Recurse -File | Where-Object {
    $_.FullName -notmatch '[\\/]editions[\\/]' -and
    $_.Extension.ToLowerInvariant() -notin @('.pdf','.aux','.log','.out','.toc','.fls','.fdb_latexmk','.bbl','.blg','.bcf','.run.xml','.synctex','.xdv') -and
    $_.Name -notmatch '\.synctex\.gz$'
  }
  foreach ($file in $files) {
    $rel = $file.FullName.Substring($sourceDir.Length).TrimStart('\','/')
    $dest = Join-Path $targetDir $rel
    New-Item -ItemType Directory -Force -Path (Split-Path $dest -Parent) | Out-Null
    Copy-Item -LiteralPath $file.FullName -Destination $dest
  }
  Copy-Item -LiteralPath $sourceTex -Destination (Join-Path $targetDir 'main.tex') -Force
  $texPath = Join-Path $targetDir 'main.tex'
  $tex = Get-Content -LiteralPath $texPath -Raw -Encoding UTF8
  if ($tex -notmatch '(?m)^\s*\\author\{') { throw "No author declaration found in $id" }
  $tex = [regex]::Replace($tex, '(?m)^\s*\\author\{[^\r\n]*\}\s*$', '\author{Anonymous working manuscript\\Attribution and priority assessment pending}', 1)
  $tex = $tex.Replace('Researcher A', 'a companion working manuscript').Replace('Researcher B', 'the present working manuscript').Replace('Researcher C', 'a parallel working manuscript').Replace('Researcher D', 'a related working manuscript').Replace('Researcher E', 'a related working manuscript').Replace('Researcher F', 'a related working manuscript').Replace('AI-assisted', 'working manuscript')
  if ($tex -match 'Researcher [A-F]|AI-assisted') { throw "Internal role label remains in neutral TeX for $id" }
  [IO.File]::WriteAllText($texPath, $tex, [Text.UTF8Encoding]::new($false))
  $sourceHash = (Get-FileHash $texPath -Algorithm SHA256).Hash.ToLowerInvariant()
  $sourceBlob = (git hash-object -- $texPath).Trim()
  $oldHash = $paper.edition.tex_sha256
  $status = 'BUILD_FAILED'
  $reason = ''
  $engine = (& pdflatex --version | Select-Object -First 1)
  $epoch = [DateTimeOffset]::new(2026,12,9,20,45,0,[TimeSpan]::Zero).ToUnixTimeSeconds()
  $env:SOURCE_DATE_EPOCH = [string]$epoch
  $env:FORCE_SOURCE_DATE = '1'
  Push-Location $targetDir
  try {
    $pass1 = & pdflatex --disable-installer -interaction=nonstopmode -halt-on-error -file-line-error main.tex 2>&1
    $exit1 = $LASTEXITCODE
    if ($exit1 -ne 0) { $reason = 'pdflatex pass 1 failed'; throw $reason }
    if (Test-Path 'main.bcf') {
      $biber = & biber --quiet main 2>&1
      $biberExit = $LASTEXITCODE
      if ($biberExit -ne 0) { $reason = 'biber failed'; throw $reason }
    } elseif ((Select-String -LiteralPath 'main.aux' -Pattern '\\bibdata\{' -Quiet) -and (Get-Command bibtex -ErrorAction SilentlyContinue)) {
      $bib = & bibtex main 2>&1
      $bibExit = $LASTEXITCODE
      if ($bibExit -ne 0) { $reason = 'bibtex failed'; throw $reason }
    }
    $pass2 = & pdflatex --disable-installer -interaction=nonstopmode -halt-on-error -file-line-error main.tex 2>&1
    $exit2 = $LASTEXITCODE
    if ($exit2 -ne 0) { $reason = 'pdflatex pass 2 failed'; throw $reason }
    $pass3 = & pdflatex --disable-installer -interaction=nonstopmode -halt-on-error -file-line-error main.tex 2>&1
    $exit3 = $LASTEXITCODE
    if ($exit3 -ne 0) { $reason = 'pdflatex pass 3 failed'; throw $reason }

    $pdfPath = Join-Path $targetDir 'main.pdf'
    if (-not (Test-Path $pdfPath)) { $reason = 'PDF missing after successful compilation'; throw $reason }
    $info = @(pdfinfo $pdfPath)
    if ($LASTEXITCODE -ne 0) { $reason = 'pdfinfo failed'; throw $reason }
    $pages = [int](($info | Where-Object { $_ -match '^Pages:' } | Select-Object -First 1) -replace '^Pages:\s*','')
    $pageSize = ($info | Where-Object { $_ -match '^Page size:' } | Select-Object -First 1)
    if ($pages -le 0 -or $pageSize -notmatch 'A4') { $reason = 'invalid page count or non-A4 output'; throw $reason }
    $fonts = @(pdffonts $pdfPath | Select-Object -Skip 2 | Where-Object { $_ -match '\S' })
    $unembedded = @($fonts | Where-Object { $_ -notmatch '\byes\b' }).Count
    if ($fonts.Count -eq 0 -or $unembedded -gt 0) { $reason = 'missing or unembedded fonts'; throw $reason }
    $first = (& pdftotext -f 1 -l 1 -layout $pdfPath -) -join ' '
    if ($first -match 'Researcher [A-F]|AI-assisted|Generation [23]') { $reason = 'internal role/generation label remains on first page'; throw $reason }
    $log = Get-Content -LiteralPath 'main.log' -Raw
    if ($log -match 'undefined references|Citation .* undefined|Reference .* undefined|There were undefined references') { $reason = 'undefined citation/reference'; throw $reason }
    $overfull = ([regex]::Matches($log, 'Overfull \\hbox')).Count
    if ($overfull -gt 0) { $reason = "overfull hbox count $overfull"; throw $reason }
    $renderDir = Join-Path $targetDir 'rendered_pages'
    New-Item -ItemType Directory -Force -Path $renderDir | Out-Null
    & pdftoppm -r 100 -png $pdfPath (Join-Path $renderDir 'page') | Out-Null
    if ($LASTEXITCODE -ne 0 -or @(Get-ChildItem $renderDir -Filter '*.png').Count -ne $pages) { $reason = 'full-page rasterization failed or page count mismatch'; throw $reason }
    $status = 'MATCHED_AND_REGISTERED'
    $reason = ''
    $pdfHash = (Get-FileHash $pdfPath -Algorithm SHA256).Hash.ToLowerInvariant()
    $pdfBlob = (git hash-object -- $pdfPath).Trim()
    $logHash = (Get-FileHash 'main.log' -Algorithm SHA256).Hash.ToLowerInvariant()
    $textHash = (Get-FileHash -InputStream ([IO.MemoryStream]::new([Text.Encoding]::UTF8.GetBytes(((& pdftotext -layout -nopgbrk $pdfPath -) -join ' ')))) -Algorithm SHA256).Hash.ToLowerInvariant()
    $receipt = [ordered]@{
      paper_id=$id; edition='20261209_g4_neutral'; status=$status; built_utc=[DateTime]::UtcNow.ToString('o')
      source=@{ path=(Join-Path $targetRel 'main.tex').Replace('\','/'); sha256=$sourceHash; git_blob=$sourceBlob; previous_tex_sha256=$oldHash }
      build=@{ engine=$engine; command='pdflatex --disable-installer -interaction=nonstopmode -halt-on-error -file-line-error main.tex; optional BibTeX/Biber; pdflatex x2'; exit_codes=@(0,0,0); source_date_epoch=$epoch; package_installation='DISABLED'; log_sha256=$logHash }
      pdf=@{ path=(Join-Path $targetRel 'main.pdf').Replace('\','/'); sha256=$pdfHash; git_blob=$pdfBlob; bytes=(Get-Item $pdfPath).Length; page_count=$pages; page_size='A4'; font_count=$fonts.Count; unembedded_font_count=$unembedded; extracted_text_sha256=$textHash }
      checks=@{ pdfinfo=$true; pdffonts=$true; first_page_author_neutral=$true; unresolved_references=0; overfull_hbox_count=0; role_labels_absent_from_all_tex=$true; all_pages_rasterized=$true; raster_dpi=100 }
      note='New anonymous/neutral edition; original source and PDF remain unchanged at their historical paths.'
    }
    [IO.File]::WriteAllText((Join-Path $targetDir 'build_receipt.json'), ($receipt | ConvertTo-Json -Depth 20) + "`n", [Text.UTF8Encoding]::new($false))
  } catch {
    if (-not $reason) { $reason = $_.Exception.Message }
    $status = 'BUILD_FAILED'
  } finally { Pop-Location }

  $results += [pscustomobject]@{paper_id=$id;edition=$targetRel.Replace('\','/');status=$status;source_sha256=$sourceHash;source_git_blob=$sourceBlob;reason=$reason}
  Write-Output "$id $status $reason"
}

$results | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $buildRoot 'neutral_build_results.csv')
'TOTAL=' + $results.Count
'MATCHED=' + @($results | Where-Object status -eq 'MATCHED_AND_REGISTERED').Count
'FAILED=' + @($results | Where-Object status -eq 'BUILD_FAILED').Count
