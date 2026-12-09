$ErrorActionPreference = 'Stop'
$edition = $PSScriptRoot
$repoRoot = (Resolve-Path (Join-Path $edition '../../../..')).Path
$texPath = Join-Path $edition 'main.tex'
$rootTexPath = Join-Path $repoRoot 'papers/reverse_hierarchical_entropy/main.tex'
$raw = [IO.File]::ReadAllText($texPath)
$rootRaw = [IO.File]::ReadAllText($rootTexPath)
$issues = [System.Collections.Generic.List[string]]::new()
$clean = [System.Text.StringBuilder]::new()
foreach ($line in ($raw -split "`n")) {
  $escaped = $false; $cut = $line.Length
  for ($i = 0; $i -lt $line.Length; $i++) {
    if ($line[$i] -eq '%' -and -not $escaped) { $cut = $i; break }
    if ($line[$i] -eq [char]92 -and -not $escaped) { $escaped = $true } else { $escaped = $false }
  }
  [void]$clean.AppendLine($line.Substring(0,$cut))
}
$body = $clean.ToString()
$depth = 0
for ($i = 0; $i -lt $body.Length; $i++) {
  if ($body[$i] -eq '{' -or $body[$i] -eq '}') {
    $slashes = 0; $j = $i - 1
    while ($j -ge 0 -and $body[$j] -eq [char]92) { $slashes++; $j-- }
    if (($slashes % 2) -eq 1) { continue }
    if ($body[$i] -eq '{') { $depth++ } else { $depth--; if ($depth -lt 0) { $issues.Add("unmatched closing brace at offset $i"); $depth = 0 } }
  }
}
if ($depth -ne 0) { $issues.Add("unclosed braces remaining: $depth") }
$stack = [System.Collections.Generic.List[string]]::new()
foreach ($m in [regex]::Matches($body,'\\(begin|end)\s*\{([^}]+)\}')) {
  $kind = $m.Groups[1].Value; $name = $m.Groups[2].Value.Trim()
  if ($kind -eq 'begin') { $stack.Add($name) }
  elseif ($stack.Count -eq 0) { $issues.Add("end without begin: $name") }
  else { $last = $stack[$stack.Count-1]; if ($last -ne $name) { $issues.Add("environment mismatch: expected end{$last}, got end{$name}"); $stack.RemoveAt($stack.Count-1) } else { $stack.RemoveAt($stack.Count-1) } }
}
foreach ($name in $stack) { $issues.Add("unclosed environment: $name") }
$labels = [System.Collections.Generic.HashSet[string]]::new()
foreach ($m in [regex]::Matches($body,'\\label\s*\{([^}]+)\}')) { if (-not $labels.Add($m.Groups[1].Value.Trim())) { $issues.Add("duplicate label: $($m.Groups[1].Value.Trim())") } }
$refs = [System.Collections.Generic.HashSet[string]]::new()
foreach ($m in [regex]::Matches($body,'\\(?:ref|eqref|autoref|cref)\s*\{([^}]+)\}')) { [void]$refs.Add($m.Groups[1].Value.Trim()) }
foreach ($ref in $refs) { if (-not $labels.Contains($ref)) { $issues.Add("unresolved reference: $ref") } }
$bib = [System.Collections.Generic.HashSet[string]]::new()
foreach ($m in [regex]::Matches($body,'\\bibitem(?:\[[^]]*\])?\s*\{([^}]+)\}')) { [void]$bib.Add($m.Groups[1].Value.Trim()) }
$cites = [System.Collections.Generic.HashSet[string]]::new()
foreach ($m in [regex]::Matches($body,'\\cite(?:\[[^]]*\])?(?:\[[^]]*\])?\s*\{([^}]+)\}')) { foreach ($key in $m.Groups[1].Value.Split(',')) { [void]$cites.Add($key.Trim()) } }
foreach ($cite in $cites) { if (-not $bib.Contains($cite)) { $issues.Add("missing bibliography item: $cite") } }
$sourceSha = (Get-FileHash $texPath -Algorithm SHA256).Hash.ToLowerInvariant()
$rootSha = (Get-FileHash $rootTexPath -Algorithm SHA256).Hash.ToLowerInvariant()
$copyMatch = ($sourceSha -eq $rootSha)
if (-not $copyMatch) { $issues.Add('edition main.tex does not match root working main.tex') }
$authorNeutral = [regex]::IsMatch($body,'\\author\s*\{\s*\}')
if (-not $authorNeutral) { $issues.Add('author-neutral empty author field not found') }
$report = [ordered]@{checked_utc=[DateTime]::UtcNow.ToString('o');version='G4-C1';source_path='papers/reverse_hierarchical_entropy/editions/20261209_g4_c1/main.tex';source_sha256=$sourceSha;root_source_sha256=$rootSha;source_copy_match=$copyMatch;brace_balance=($depth -eq 0);environment_balance=($stack.Count -eq 0);label_count=$labels.Count;reference_count=$refs.Count;bibliography_item_count=$bib.Count;citation_count=$cites.Count;author_neutral=$authorNeutral;issues=@($issues);status=$(if($issues.Count -eq 0){'STATIC_CHECK_PASSED_NOT_A_TEX_BUILD'}else{'STATIC_CHECK_FAILED'});pdf_created=$false;build_receipt_created=$false}
$out = Join-Path $edition 'tex_static_check.json'
[IO.File]::WriteAllText($out,($report|ConvertTo-Json -Depth 10),[Text.UTF8Encoding]::new($false))
$report | ConvertTo-Json -Depth 10