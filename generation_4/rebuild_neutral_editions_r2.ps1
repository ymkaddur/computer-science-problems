$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$registry = Get-Content -LiteralPath (Join-Path $root 'papers/registry.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$results = New-Object 'System.Collections.Generic.List[object]'
$epoch = [DateTimeOffset]::new(2026,12,9,22,0,0,[TimeSpan]::Zero).ToUnixTimeSeconds()
$env:SOURCE_DATE_EPOCH = [string]$epoch
$env:FORCE_SOURCE_DATE = '1'
$engine = (& pdflatex --version | Select-Object -First 1)

foreach ($paper in $registry.entries | Where-Object paper_id -ne 'PAP-0030') {
  $id = $paper.paper_id
  $sourceDir = Join-Path $root (Join-Path $paper.path 'editions/20261209_g4_neutral')
  $sourceTex = Join-Path $sourceDir 'main.tex'
  $targetRel = Join-Path $paper.path 'editions/20261209_g4_neutral_r2'
  $targetDir = Join-Path $root $targetRel
  if (-not (Test-Path -LiteralPath $sourceTex)) { throw "Missing neutral TeX source for $id" }
  if (Test-Path -LiteralPath (Join-Path $targetDir 'build_receipt.json')) {
    $existing = Get-Content -LiteralPath (Join-Path $targetDir 'build_receipt.json') -Raw -Encoding UTF8 | ConvertFrom-Json
    $actual = (Get-FileHash (Join-Path $targetDir 'main.pdf') -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($actual -eq $existing.pdf.sha256) { $results.Add([pscustomobject]@{paper_id=$id;status='ALREADY_VERIFIED';pages=$existing.pdf.page_count;reason='existing r2 receipt hash matches'}); continue }
    throw "Existing r2 receipt hash mismatch for $id"
  }
  if (Test-Path -LiteralPath $targetDir) {
    $resolvedTarget = (Resolve-Path -LiteralPath $targetDir).Path
    $resolvedPapers = (Resolve-Path -LiteralPath (Join-Path $root 'papers')).Path
    if (-not $resolvedTarget.StartsWith($resolvedPapers,[StringComparison]::OrdinalIgnoreCase) -or (Split-Path $resolvedTarget -Leaf) -ne '20261209_g4_neutral_r2') { throw "Refusing to replace non-r2 directory for $id" }
    Remove-Item -LiteralPath $resolvedTarget -Recurse -Force
  }
  New-Item -ItemType Directory -Force -Path $targetDir | Out-Null
  $status = 'BUILD_FAILED'; $reason = ''; $exitCodes = @(); $pdfHash = ''; $texHash = ''; $pages = 0
  try {
    $files = Get-ChildItem -LiteralPath $sourceDir -Recurse -File | Where-Object {
      $_.FullName -notmatch '[\\/]rendered_pages[\\/]' -and
      $_.Name -notmatch '^(main\.(pdf|aux|log|out|toc|fls|fdb_latexmk|bbl|blg|bcf|run\.xml|synctex|xdv)|build_receipt\.json)$' -and
      $_.Name -notmatch '\.synctex\.gz$'
    }
    foreach ($file in $files) {
      $relative = $file.FullName.Substring($sourceDir.Length).TrimStart('\','/')
      $dest = Join-Path $targetDir $relative
      New-Item -ItemType Directory -Force -Path (Split-Path $dest -Parent) | Out-Null
      Copy-Item -LiteralPath $file.FullName -Destination $dest
    }
    if (-not (Test-Path (Join-Path $targetDir 'main.tex'))) { Copy-Item -LiteralPath $sourceTex -Destination (Join-Path $targetDir 'main.tex') }
    $texPath = Join-Path $targetDir 'main.tex'
    $tex = Get-Content -LiteralPath $texPath -Raw -Encoding UTF8
    if ($id -eq 'PAP-0009') { $tex = $tex.Replace('emergencystretch}{3em','emergencystretch}{10em') }
    if ($tex -match 'Researcher [A-F]|AI-assisted|Generation [23]') { throw "Internal role/generation label remains in TeX for $id" }
    if ($tex -notmatch '(?m)^\s*\\author\{Anonymous working manuscript') { throw "Neutral byline missing for $id" }
    $texHash = (Get-FileHash $texPath -Algorithm SHA256).Hash.ToLowerInvariant()
    $texBlob = (git hash-object -- $texPath).Trim()

    Push-Location $targetDir
    try {
      $p1 = & pdflatex --disable-installer -interaction=nonstopmode -halt-on-error -file-line-error main.tex 2>&1
      $e1 = $LASTEXITCODE; $exitCodes += $e1
      if ($e1 -ne 0) { throw 'pdflatex pass 1 failed' }
      $biberExit = $null; $bibtexExit = $null
      if (Test-Path 'main.bcf') {
        $biber = & biber --quiet main 2>&1
        $biberExit = $LASTEXITCODE
        if ($biberExit -ne 0) { throw 'biber failed' }
      } elseif ((Select-String -LiteralPath 'main.aux' -Pattern '\\bibdata\{' -Quiet) -and (Get-Command bibtex -ErrorAction SilentlyContinue)) {
        $bibtex = & bibtex main 2>&1
        $bibtexExit = $LASTEXITCODE
        if ($bibtexExit -ne 0) { throw 'bibtex failed' }
      }
      $p2 = & pdflatex --disable-installer -interaction=nonstopmode -halt-on-error -file-line-error main.tex 2>&1
      $e2 = $LASTEXITCODE; $exitCodes += $e2
      if ($e2 -ne 0) { throw 'pdflatex pass 2 failed' }
      $p3 = & pdflatex --disable-installer -interaction=nonstopmode -halt-on-error -file-line-error main.tex 2>&1
      $e3 = $LASTEXITCODE; $exitCodes += $e3
      if ($e3 -ne 0) { throw 'pdflatex pass 3 failed' }

      $pdfPath = Join-Path $targetDir 'main.pdf'
      if (-not (Test-Path $pdfPath)) { throw 'PDF missing after successful compilation' }
      $info = @(pdfinfo $pdfPath)
      if ($LASTEXITCODE -ne 0) { throw 'pdfinfo failed' }
      $pages = [int](($info | Where-Object { $_ -match '^Pages:' } | Select-Object -First 1) -replace '^Pages:\s*','')
      $pageSize = $info | Where-Object { $_ -match '^Page size:' } | Select-Object -First 1
      if ($pages -le 0 -or $pageSize -notmatch 'A4') { throw 'PDF is not valid A4' }
      $fonts = @(pdffonts $pdfPath | Select-Object -Skip 2 | Where-Object { $_ -match '\S' })
      $unembedded = @($fonts | Where-Object { $_ -notmatch '\byes\b' }).Count
      if ($fonts.Count -eq 0 -or $unembedded -gt 0) { throw 'Missing or unembedded fonts' }
      $first = (& pdftotext -f 1 -l 1 -layout $pdfPath -) -join ' '
      if ($first -match 'Researcher [A-F]|AI-assisted|Generation [23]') { throw 'First-page neutrality check failed' }
      $allText = (& pdftotext -layout -nopgbrk $pdfPath -) -join ' '
      if ($allText -match 'Researcher [A-F]|AI-assisted|Generation [23]') { throw 'Full-PDF neutrality check failed' }
      $log = Get-Content -LiteralPath 'main.log' -Raw
      if ($log -match 'undefined references|Citation .* undefined|Reference .* undefined|There were undefined references') { throw 'Unresolved citation/reference' }
      $overfull = ([regex]::Matches($log, 'Overfull \\hbox')).Count
      if ($overfull -gt 0) { throw "Overfull hbox count $overfull" }

      $renderDir = Join-Path $targetDir 'rendered_pages'
      New-Item -ItemType Directory -Force -Path $renderDir | Out-Null
      & pdftoppm -r 100 -png $pdfPath (Join-Path $renderDir 'page') | Out-Null
      if ($LASTEXITCODE -ne 0) { throw 'pdftoppm failed' }
      $images = @(Get-ChildItem -LiteralPath $renderDir -Filter '*.png' | Sort-Object Name)
      if ($images.Count -ne $pages) { throw 'Rasterized page count mismatch' }
      $imageHashes = @($images | ForEach-Object { (Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant() })
      Remove-Item -LiteralPath $renderDir -Recurse -Force

      $pdfHash = (Get-FileHash $pdfPath -Algorithm SHA256).Hash.ToLowerInvariant()
      $pdfBlob = (git hash-object -- $pdfPath).Trim()
      $logHash = (Get-FileHash 'main.log' -Algorithm SHA256).Hash.ToLowerInvariant()
      $textBytes = [Text.UTF8Encoding]::new($false).GetBytes($allText)
      $sha = [Security.Cryptography.SHA256]::Create()
      $textHash = ([BitConverter]::ToString($sha.ComputeHash($textBytes))).Replace('-','').ToLowerInvariant()
      $receipt = [ordered]@{
        paper_id=$id; edition='20261209_g4_neutral_r2'; status='MATCHED_AND_REGISTERED'; built_utc=[DateTime]::UtcNow.ToString('o')
        source=@{path=(Join-Path $targetRel 'main.tex').Replace('\','/');sha256=$texHash;git_blob=$texBlob;previous_neutral_source_sha256=((Get-FileHash $sourceTex -Algorithm SHA256).Hash.ToLowerInvariant())}
        build=@{engine=$engine;command='pdflatex --disable-installer -interaction=nonstopmode -halt-on-error -file-line-error main.tex x3; optional Biber/BibTeX; package installation disabled';exit_codes=$exitCodes;bibtex_exit=$bibtexExit;biber_exit=$biberExit;source_date_epoch=$epoch;package_installation='DISABLED';log_sha256=$logHash;lean_or_math_state='unchanged'}
        pdf=@{path=(Join-Path $targetRel 'main.pdf').Replace('\','/');sha256=$pdfHash;git_blob=$pdfBlob;bytes=(Get-Item $pdfPath).Length;page_count=$pages;page_size='A4';font_count=$fonts.Count;unembedded_font_count=$unembedded;extracted_text_sha256=$textHash;rendered_page_sha256=$imageHashes;rendered_dpi=100}
        checks=@{pdfinfo=$true;pdffonts=$true;all_fonts_embedded=$true;first_page_author_neutral=$true;role_labels_absent_from_all_pdf_text=$true;unresolved_references=0;overfull_hbox_count=0;all_pages_rasterized=$true;page_count_matches=$true}
        note='Rebuilt r2 from the current neutral TeX source because the earlier neutral-edition receipt SHA-256 did not match its source snapshot. Earlier neutral PDF/receipt preserved at the prior edition path; original historical edition also preserved.'
      }
      [IO.File]::WriteAllText((Join-Path $targetDir 'build_receipt.json'), ($receipt | ConvertTo-Json -Depth 30) + "`n", [Text.UTF8Encoding]::new($false))
      $status='MATCHED_AND_REGISTERED'; $reason=''
    } finally { Pop-Location }
  } catch {
    $reason=$_.Exception.Message
    $status='BUILD_FAILED'
  }
  $results.Add([pscustomobject]@{paper_id=$id;status=$status;pages=$pages;tex_sha256=$texHash;pdf_sha256=$pdfHash;reason=$reason})
  Write-Output "$id $status pages=$pages $reason"
}
$csv = Join-Path $PSScriptRoot 'neutral_r2_build_results.csv'
$results | Export-Csv -NoTypeInformation -Encoding UTF8 $csv
Write-Output "TOTAL=$($results.Count)"
Write-Output "MATCHED=$(@($results | Where-Object { $_.status -eq 'MATCHED_AND_REGISTERED' -or $_.status -eq 'ALREADY_VERIFIED' }).Count)"
Write-Output "FAILED=$(@($results | Where-Object status -eq 'BUILD_FAILED').Count)"
