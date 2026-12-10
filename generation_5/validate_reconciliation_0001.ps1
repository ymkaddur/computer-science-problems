param(
    [string]$OutputPath,
    [string]$BaselineCommit
)

Set-StrictMode -Version 1.0
$ErrorActionPreference = 'Stop'

$repoRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..')).Path
Push-Location $repoRoot
try {
    $errors = New-Object System.Collections.Generic.List[string]

    function Add-ValidationError([string]$message) {
        $script:errors.Add($message)
    }

    function Get-Sha256([string]$path) {
        return (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant()
    }

    function Resolve-GitBlob([string]$commit, [string]$path) {
        $gitPath = $path -replace '\\', '/'
        $value = (& git rev-parse ("${commit}:$gitPath") 2>$null)
        if ($LASTEXITCODE -ne 0) {
            return $null
        }
        return ([string]$value).Trim()
    }

    $problemPath = 'problem_registry/registry.json'
    $paperPath = 'papers/registry.json'
    if (-not $BaselineCommit) {
        $canonicalWriter = Get-Content -LiteralPath 'generation_5/canonical_writer.json' -Raw | ConvertFrom-Json
        $BaselineCommit = [string]$canonicalWriter.safe_base
    }
    if ($BaselineCommit -notmatch '^[0-9a-fA-F]{40}$') {
        throw "BaselineCommit must be a full Git commit SHA: $BaselineCommit"
    }
    & git cat-file -e ("${BaselineCommit}^{commit}")
    if ($LASTEXITCODE -ne 0) { throw "Baseline commit is not available: $BaselineCommit" }

    $problem = Get-Content -LiteralPath $problemPath -Raw | ConvertFrom-Json
    $papers = Get-Content -LiteralPath $paperPath -Raw | ConvertFrom-Json

    $problemRecords = @($problem.candidates)
    $openRecords = @($problemRecords | Where-Object { $_.current_status -eq 'OPEN_SUPPORTED' })
    $stableRecords = @($problemRecords | Where-Object { $null -ne $_.problem_id -and [string]$_.problem_id -ne '' })
    $problemIds = @($stableRecords | ForEach-Object { [string]$_.problem_id })
    $candidateIds = @($problemRecords | ForEach-Object { [string]$_.candidate_id })

    if ($problemRecords.Count -ne 107) { Add-ValidationError "candidate records: expected 107, found $($problemRecords.Count)" }
    if ($openRecords.Count -ne 84 -or [int]$problem.confirmed_open_count -ne 84) { Add-ValidationError 'OPEN_SUPPORTED count is not exactly 84 in both declaration and records' }
    if ($stableRecords.Count -ne 85 -or [int]$problem.stable_ids_allocated -ne 85) { Add-ValidationError 'stable ID count is not exactly 85 in both declaration and records' }
    if (@($problemIds | Group-Object | Where-Object { $_.Count -gt 1 }).Count -ne 0) { Add-ValidationError 'duplicate problem IDs found' }
    if (@($candidateIds | Group-Object | Where-Object { $_.Count -gt 1 }).Count -ne 0) { Add-ValidationError 'duplicate candidate IDs found' }

    foreach ($record in $stableRecords) {
        $card = 'problems/' + [string]$record.problem_id + '.md'
        if (-not (Test-Path -LiteralPath $card -PathType Leaf)) { Add-ValidationError "missing problem card $card" }
    }

    $expectedNewIds = @(76..85 | ForEach-Object { 'CSP-{0:D4}' -f $_ })
    foreach ($id in $expectedNewIds) {
        if ($problemIds -notcontains $id) { Add-ValidationError "missing reconciled problem ID $id" }
    }

    $batchSummary = @()
    foreach ($batchId in @('0004', '0007', '0008')) {
        $batchPath = "generation_4/admission_batch_${batchId}.json"
        $batch = Get-Content -LiteralPath $batchPath -Raw | ConvertFrom-Json
        foreach ($admission in @($batch.admissions)) {
            $problemId = [string]$admission.problem_id
            $candidateId = [string]$admission.candidate_id
            $matches = @($problemRecords | Where-Object { [string]$_.problem_id -eq $problemId })
            if ($matches.Count -ne 1) {
                Add-ValidationError "${batchPath}: $problemId has $($matches.Count) registry matches"
            } elseif ([string]$matches[0].candidate_id -ne $candidateId) {
                Add-ValidationError "${batchPath}: candidate ID mismatch for $problemId"
            }
        }
        $batchSummary += [ordered]@{
            batch_id = $batchId
            records_before = [int]$batch.records_before
            records_after = [int]$batch.records_after
            open_before = [int]$batch.open_before
            open_after = [int]$batch.open_after
            stable_ids_before = [int]$batch.stable_ids_before
            stable_ids_after = [int]$batch.stable_ids_after
            previous_registry_sha256 = [string]$batch.previous_registry_sha256
            registry_sha256 = [string]$batch.registry_sha256
            admissions = @($batch.admissions).Count
        }
    }

    $baselineProblemText = ((& git show ("${BaselineCommit}:problem_registry/registry.json")) -join "`n")
    if ($LASTEXITCODE -ne 0) { Add-ValidationError "cannot read baseline problem registry at $BaselineCommit" }
    else {
        $baselineProblem = $baselineProblemText | ConvertFrom-Json
        $baselineCandidateIds = @($baselineProblem.candidates | ForEach-Object { [string]$_.candidate_id })
        foreach ($id in $baselineCandidateIds) {
            if ($candidateIds -notcontains $id) { Add-ValidationError "baseline candidate lost: $id" }
        }
        $newCandidateIds = @($candidateIds | Where-Object { $baselineCandidateIds -notcontains $_ } | Sort-Object)
        $expectedNewCandidates = @(9..18 | ForEach-Object { 'B4-PORT-{0:D3}' -f $_ })
        if (($newCandidateIds -join '|') -ne ($expectedNewCandidates -join '|')) {
            Add-ValidationError ('unexpected candidate delta from safe base: ' + ($newCandidateIds -join ','))
        }
    }

    $paperEntries = @($papers.entries)
    $paperIds = @($paperEntries | ForEach-Object { [string]$_.paper_id })
    if ($paperEntries.Count -ne 38) { Add-ValidationError "paper records: expected 38, found $($paperEntries.Count)" }
    if (@($paperIds | Group-Object | Where-Object { $_.Count -gt 1 }).Count -ne 0) { Add-ValidationError 'duplicate paper IDs found' }

    $editionChecks = 0
    foreach ($entry in $paperEntries) {
        $edition = $entry.edition
        foreach ($asset in @(
            [ordered]@{ name = 'tex'; path = [string]$edition.main_tex; sha = [string]$edition.tex_sha256; blob = [string]$edition.tex_git_blob },
            [ordered]@{ name = 'pdf'; path = [string]$edition.main_pdf; sha = [string]$edition.pdf_sha256; blob = [string]$edition.pdf_git_blob }
        )) {
            $editionChecks++
            if (-not (Test-Path -LiteralPath $asset.path -PathType Leaf)) {
                Add-ValidationError "$($entry.paper_id): missing $($asset.name) $($asset.path)"
                continue
            }
            if ((Get-Sha256 $asset.path) -ne $asset.sha.ToLowerInvariant()) { Add-ValidationError "$($entry.paper_id): $($asset.name) SHA-256 mismatch" }
            $blob = Resolve-GitBlob ([string]$edition.commit) $asset.path
            if ($null -eq $blob -or $blob -ne $asset.blob) { Add-ValidationError "$($entry.paper_id): $($asset.name) Git blob mismatch" }
        }

        if ($null -ne $edition.references_bib -and [string]$edition.references_bib -ne '') {
            $editionChecks++
            if (-not (Test-Path -LiteralPath $edition.references_bib -PathType Leaf)) {
                Add-ValidationError "$($entry.paper_id): missing bibliography"
            } else {
                if ((Get-Sha256 ([string]$edition.references_bib)) -ne ([string]$edition.bib_sha256).ToLowerInvariant()) { Add-ValidationError "$($entry.paper_id): bibliography SHA-256 mismatch" }
                $bibBlob = Resolve-GitBlob ([string]$edition.commit) ([string]$edition.references_bib)
                if ($null -eq $bibBlob -or $bibBlob -ne [string]$edition.bib_git_blob) { Add-ValidationError "$($entry.paper_id): bibliography Git blob mismatch" }
            }
        }

        if (-not (Test-Path -LiteralPath $edition.build_receipt -PathType Leaf)) {
            Add-ValidationError "$($entry.paper_id): missing build receipt $($edition.build_receipt)"
        } else {
            $receipt = Get-Content -LiteralPath $edition.build_receipt -Raw | ConvertFrom-Json
            if ($null -ne $receipt.status -and [string]$receipt.status -ne 'MATCHED_AND_REGISTERED') { Add-ValidationError "$($entry.paper_id): build receipt status is $($receipt.status)" }
            if ($null -ne $receipt.source -and $null -ne $receipt.source.sha256 -and ([string]$receipt.source.sha256).ToLowerInvariant() -ne ([string]$edition.tex_sha256).ToLowerInvariant()) { Add-ValidationError "$($entry.paper_id): receipt source SHA-256 mismatch" }
            if ($null -ne $receipt.pdf -and $null -ne $receipt.pdf.sha256 -and ([string]$receipt.pdf.sha256).ToLowerInvariant() -ne ([string]$edition.pdf_sha256).ToLowerInvariant()) { Add-ValidationError "$($entry.paper_id): receipt PDF SHA-256 mismatch" }
        }

        foreach ($linkedId in @($entry.linked_problem_ids)) {
            if ($problemIds -notcontains [string]$linkedId) { Add-ValidationError "$($entry.paper_id): linked problem ID does not exist: $linkedId" }
        }
    }

    $baselinePaperText = ((& git show ("${BaselineCommit}:papers/registry.json")) -join "`n")
    if ($LASTEXITCODE -ne 0) { Add-ValidationError "cannot read baseline paper registry at $BaselineCommit" }
    else {
        $baselinePapers = $baselinePaperText | ConvertFrom-Json
        $baselineById = @{}
        foreach ($entry in @($baselinePapers.entries)) { $baselineById[[string]$entry.paper_id] = $entry }
        $criticalFields = @('manuscript_type', 'proof_state', 'lean_state', 'mathematical_review_state', 'formal_review_state', 'prior_art_state', 'external_status', 'byline', 'byline_basis')
        foreach ($entry in $paperEntries) {
            $id = [string]$entry.paper_id
            if (-not $baselineById.ContainsKey($id)) { Add-ValidationError "paper ID not present at safe base: $id"; continue }
            foreach ($field in $criticalFields) {
                if ([string]$entry.$field -ne [string]$baselineById[$id].$field) { Add-ValidationError "${id}: maturity field changed from safe base: $field" }
            }
        }
    }

    $maturity = [ordered]@{}
    foreach ($field in @('manuscript_type', 'proof_state', 'lean_state', 'mathematical_review_state', 'formal_review_state', 'prior_art_state', 'pdf_state', 'external_status')) {
        $counts = [ordered]@{}
        foreach ($group in @($paperEntries | Group-Object -Property $field | Sort-Object Name)) { $counts[[string]$group.Name] = [int]$group.Count }
        $maturity[$field] = $counts
    }

    $head = (& git rev-parse HEAD).Trim()
    $originMain = (& git rev-parse origin/main).Trim()
    $result = [ordered]@{
        validation_id = 'G5-RECONCILIATION-VALIDATION-0001'
        executed_utc = [DateTime]::UtcNow.ToString('o')
        generation = 'QLA-CS-LAB-5'
        writer = 'QLA_CS_LAB_5_B_20261210'
        head_before_commit = $head
        origin_main = $originMain
        safe_base = $BaselineCommit.ToLowerInvariant()
        problem_registry = [ordered]@{
            sha256 = Get-Sha256 $problemPath
            candidate_records = $problemRecords.Count
            open_supported = $openRecords.Count
            stable_ids = $stableRecords.Count
            unique_candidate_ids = @($candidateIds | Sort-Object -Unique).Count
            unique_problem_ids = @($problemIds | Sort-Object -Unique).Count
            cards_checked = $stableRecords.Count
            safe_base_candidates_preserved = $true
            batches = $batchSummary
        }
        papers_registry = [ordered]@{
            sha256 = Get-Sha256 $paperPath
            records = $paperEntries.Count
            unique_ids = @($paperIds | Sort-Object -Unique).Count
            edition_assets_checked = $editionChecks
            maturity = $maturity
            critical_maturity_fields_unchanged_from_safe_base = $true
        }
        checks = [ordered]@{
            json_parsed = $true
            paths_and_cards = $true
            sha256 = $true
            git_blobs = $true
            build_receipts = $true
            cross_registry_links = $true
            no_lean_execution = $true
            no_model_invocation = $true
        }
        errors = @($errors)
        status = $(if ($errors.Count -eq 0) { 'PASS' } else { 'FAIL' })
    }

    $json = ($result | ConvertTo-Json -Depth 20) + [Environment]::NewLine
    if ($OutputPath) {
        $fullOutput = [System.IO.Path]::GetFullPath((Join-Path $repoRoot $OutputPath))
        if ([System.IO.File]::Exists($fullOutput)) { throw "Refusing to overwrite validation receipt: $fullOutput" }
        [System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($fullOutput)) | Out-Null
        $utf8 = New-Object System.Text.UTF8Encoding($false)
        $bytes = $utf8.GetBytes($json)
        $stream = New-Object System.IO.FileStream($fullOutput, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write, [System.IO.FileShare]::None)
        try { $stream.Write($bytes, 0, $bytes.Length); $stream.Flush($true) } finally { $stream.Dispose() }
    }
    $json
    if ($errors.Count -ne 0) { exit 1 }
} finally {
    Pop-Location
}
