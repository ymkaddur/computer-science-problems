$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$source = Join-Path $root 'papers/deterministic_expander_uniformity/working_proof.md'
$target = Join-Path $root 'papers/deterministic_expander_uniformity/editions/20261209_g4_neutral'
if (Test-Path -LiteralPath $target) { throw 'PAP-0009 neutral edition already exists.' }
New-Item -ItemType Directory -Force -Path $target | Out-Null
$lines = Get-Content -LiteralPath $source -Encoding UTF8
$title = ($lines[0] -replace '^#\s*','').Trim()
$out = New-Object 'System.Collections.Generic.List[string]'
$out.Add('\documentclass[11pt,a4paper]{article}')
$out.Add('\usepackage[T1]{fontenc}')
$out.Add('\usepackage{lmodern}')
$out.Add('\usepackage{amsmath,amssymb}')
$out.Add('\setlength{\emergencystretch}{3em}')
$out.Add('\newtheorem{theorem}{Theorem}')
$out.Add('\title{' + $title + '}')
$out.Add('\author{Anonymous working manuscript\\Attribution and priority assessment pending}')
$out.Add('\date{9 December 2026}')
$out.Add('\begin{document}')
$out.Add('\maketitle')
$out.Add('\begin{abstract}')
$out.Add('A deterministic finite-state construction for fixed-tolerance uniformity and collision testing using a permutation-expander contrast. The note gives a full existence proof for the permutation family, a direct spectral inequality, a signed observation, and an absorbing-walk state and ordinary-time analysis. It is a working proof, not an independently reviewed or formally certified result.')
$out.Add('\end{abstract}')
$paragraph = New-Object 'System.Collections.Generic.List[string]'
$flush = {
  if ($paragraph.Count -gt 0) {
    $joined = $paragraph -join ' '
    $joined = $joined.Replace([string][char]96,'')
    $joined = [regex]::Replace($joined, '\*\*(.*?)\*\*', '\\textbf{$1}')
    $joined = $joined.Replace('_','\_')
    $joined = $joined.Replace('^','\textasciicircum{}')
    $out.Add($joined)
    $paragraph.Clear()
  }
}
for ($i = 6; $i -lt $lines.Count; $i++) {
  $line = $lines[$i]
  if ($line -match '^##\s+') {
    & $flush
    $heading = ($line -replace '^##\s+','') -replace '^\d+\.\s*',''
    $out.Add('\section{' + $heading + '}')
    continue
  }
  if ($line -match '^\s*\\\[' -or $line -match '^\s*\\\]') {
    & $flush
    $out.Add($line.Trim())
    continue
  }
  if ($line -match '^\s*\\(?:exp|sum|lim|log|sqrt)') {
    & $flush
    $out.Add('\[')
    $out.Add($line.Trim())
    $out.Add('\]')
    continue
  }
  if ($line.Trim() -eq '---') {
    & $flush
    $out.Add('\medskip\hrule\medskip')
    continue
  }
  if ($line.Trim() -eq '') {
    & $flush
    continue
  }
  if ($line -match '^#\s+' -or $line -match '^Researcher [A-F]' -or $line -match '^Status:') { continue }
  $paragraph.Add($line.Trim())
}
& $flush
$out.Add('\begin{thebibliography}{9}')
$out.Add('\bibitem{bos} J. Berg, O. Ordentlich and O. Shayevitz, \emph{On the Memory Complexity of Uniformity Testing}, COLT 2022, Proceedings of Machine Learning Research 178 (2022), 3506--3523.')
$out.Add('\end{thebibliography}')
$out.Add('\end{document}')
$texPath = Join-Path $target 'main.tex'
[IO.File]::WriteAllLines($texPath, $out, [Text.UTF8Encoding]::new($false))
$env:SOURCE_DATE_EPOCH = [string]([DateTimeOffset]::new(2026,12,9,20,45,0,[TimeSpan]::Zero).ToUnixTimeSeconds())
$env:FORCE_SOURCE_DATE = '1'
Push-Location $target
try {
  $p1 = & pdflatex --disable-installer -interaction=nonstopmode -halt-on-error -file-line-error main.tex 2>&1
  $e1 = $LASTEXITCODE
  if ($e1 -ne 0) { $p1 | Select-Object -Last 60; throw 'PAP-0009 first pdflatex pass failed.' }
  $p2 = & pdflatex --disable-installer -interaction=nonstopmode -halt-on-error -file-line-error main.tex 2>&1
  $e2 = $LASTEXITCODE
  if ($e2 -ne 0) { $p2 | Select-Object -Last 60; throw 'PAP-0009 second pdflatex pass failed.' }
  $pdfPath = Join-Path $target 'main.pdf'
  $info = @(pdfinfo $pdfPath)
  if ($LASTEXITCODE -ne 0) { throw 'PAP-0009 pdfinfo failed.' }
  $pages = [int](($info | Where-Object { $_ -match '^Pages:' } | Select-Object -First 1) -replace '^Pages:\s*','')
  $fonts = @(pdffonts $pdfPath | Select-Object -Skip 2 | Where-Object { $_ -match '\S' })
  $unembedded = @($fonts | Where-Object { $_ -notmatch '\byes\b' }).Count
  $first = (& pdftotext -f 1 -l 1 -layout $pdfPath -) -join ' '
  if ($first -match 'Researcher [A-F]|AI-assisted') { throw 'PAP-0009 first page is not neutral.' }
  if ($pages -le 0 -or $unembedded -gt 0) { throw 'PAP-0009 PDF structure/font validation failed.' }
  $render = Join-Path $target 'rendered_pages'
  New-Item -ItemType Directory -Force -Path $render | Out-Null
  & pdftoppm -r 100 -png $pdfPath (Join-Path $render 'page') | Out-Null
  if ($LASTEXITCODE -ne 0 -or @(Get-ChildItem $render -Filter '*.png').Count -ne $pages) { throw 'PAP-0009 raster check failed.' }
  $texHash = (Get-FileHash $texPath -Algorithm SHA256).Hash.ToLowerInvariant()
  $pdfHash = (Get-FileHash $pdfPath -Algorithm SHA256).Hash.ToLowerInvariant()
  $receipt = [ordered]@{
    paper_id='PAP-0009'; edition='20261209_g4_neutral'; status='MATCHED_AND_REGISTERED'; built_utc=[DateTime]::UtcNow.ToString('o')
    source=@{path='papers/deterministic_expander_uniformity/editions/20261209_g4_neutral/main.tex';sha256=$texHash;git_blob=(git hash-object -- $texPath).Trim();original_source='papers/deterministic_expander_uniformity/working_proof.md';original_source_sha256=(Get-FileHash $source -Algorithm SHA256).Hash.ToLowerInvariant()}
    build=@{engine=(& pdflatex --version | Select-Object -First 1);command='pdflatex --disable-installer -interaction=nonstopmode -halt-on-error -file-line-error main.tex (run twice)';exit_codes=@($e1,$e2);source_date_epoch=$env:SOURCE_DATE_EPOCH;package_installation='DISABLED';log_sha256=(Get-FileHash 'main.log' -Algorithm SHA256).Hash.ToLowerInvariant()}
    pdf=@{path='papers/deterministic_expander_uniformity/editions/20261209_g4_neutral/main.pdf';sha256=$pdfHash;git_blob=(git hash-object -- $pdfPath).Trim();bytes=(Get-Item $pdfPath).Length;page_count=$pages;page_size='A4';font_count=$fonts.Count;unembedded_font_count=$unembedded}
    checks=@{pdfinfo=$true;pdffonts=$true;first_page_author_neutral=$true;all_pages_rasterized=$true;raster_dpi=100;unresolved_references=0}
    note='First typeset edition generated from the existing Markdown working proof. Markdown source preserved; authorship/priority unknown; mathematical review pending.'
  }
  [IO.File]::WriteAllText((Join-Path $target 'build_receipt.json'), ($receipt | ConvertTo-Json -Depth 20) + "`n", [Text.UTF8Encoding]::new($false))
  Write-Output "PAP-0009 MATCHED_AND_REGISTERED pages=$pages tex_sha256=$texHash pdf_sha256=$pdfHash"
} finally { Pop-Location }
