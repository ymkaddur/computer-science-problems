param(
    [string]$Source = (Join-Path $PSScriptRoot 'main.tex'),
    [string]$Output = (Join-Path $PSScriptRoot 'tex_static_check.json')
)

$ErrorActionPreference = 'Stop'
$text = Get-Content -LiteralPath $Source -Raw

function Captures([string]$Pattern) {
    return @([regex]::Matches($text, $Pattern) | ForEach-Object { $_.Groups[1].Value })
}

$openBraces = ([regex]::Matches($text, '(?<!\\)\{')).Count
$closeBraces = ([regex]::Matches($text, '(?<!\\)\}')).Count
$beginEnvironments = Captures '\\begin\{([^}]+)\}'
$endEnvironments = Captures '\\end\{([^}]+)\}'
$labels = Captures '\\label\{([^}]+)\}'
$references = Captures '\\(?:eqref|ref|autoref)\{([^}]+)\}'
$bibliographyKeys = Captures '\\bibitem(?:\[[^\]]*\])?\{([^}]+)\}'

$citationKeys = @()
foreach ($raw in (Captures '\\cite(?:\[[^\]]*\])?\{([^}]+)\}')) {
    $citationKeys += @($raw.Split(',') | ForEach-Object { $_.Trim() } | Where-Object { $_ })
}

$duplicateLabels = @($labels | Group-Object | Where-Object Count -gt 1 | ForEach-Object Name)
$missingReferences = @($references | Sort-Object -Unique | Where-Object { $_ -notin $labels })
$missingCitations = @($citationKeys | Sort-Object -Unique | Where-Object { $_ -notin $bibliographyKeys })

$beginCounts = @{}
$endCounts = @{}
foreach ($name in $beginEnvironments) { $beginCounts[$name] = 1 + [int]($beginCounts[$name]) }
foreach ($name in $endEnvironments) { $endCounts[$name] = 1 + [int]($endCounts[$name]) }
$environmentNames = @($beginCounts.Keys + $endCounts.Keys | Sort-Object -Unique)
$environmentMismatches = @(
    foreach ($name in $environmentNames) {
        $begin = [int]($beginCounts[$name])
        $end = [int]($endCounts[$name])
        if ($begin -ne $end) {
            [ordered]@{ environment = $name; begin = $begin; end = $end }
        }
    }
)

$checks = [ordered]@{
    document_class_present = $text.Contains('\documentclass')
    document_environment_present = ($text.Contains('\begin{document}') -and $text.Contains('\end{document}'))
    braces_balanced = ($openBraces -eq $closeBraces)
    environments_balanced = ($environmentMismatches.Count -eq 0)
    labels_unique = ($duplicateLabels.Count -eq 0)
    references_resolve = ($missingReferences.Count -eq 0)
    citations_resolve = ($missingCitations.Count -eq 0)
}

$passed = -not ($checks.Values -contains $false)
$result = [ordered]@{
    checked_utc = [DateTime]::UtcNow.ToString('o')
    source = [IO.Path]::GetFileName($Source)
    source_sha256 = (Get-FileHash -LiteralPath $Source -Algorithm SHA256).Hash.ToLowerInvariant()
    source_bytes = (Get-Item -LiteralPath $Source).Length
    source_lines = @(Get-Content -LiteralPath $Source).Count
    passed = $passed
    checks = $checks
    counts = [ordered]@{
        open_braces = $openBraces
        close_braces = $closeBraces
        environments = $beginEnvironments.Count
        labels = $labels.Count
        references = $references.Count
        citations = $citationKeys.Count
        bibliography_items = $bibliographyKeys.Count
    }
    duplicate_labels = $duplicateLabels
    missing_references = $missingReferences
    missing_citations = $missingCitations
    environment_mismatches = $environmentMismatches
}

[IO.File]::WriteAllText(
    $Output,
    (($result | ConvertTo-Json -Depth 8) + "`n"),
    [Text.UTF8Encoding]::new($false)
)

$result | ConvertTo-Json -Depth 8
if (-not $passed) { exit 1 }
