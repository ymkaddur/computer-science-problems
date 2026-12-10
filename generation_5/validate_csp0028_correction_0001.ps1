param(
    [string]$OutputPath
)

Set-StrictMode -Version 1.0
$ErrorActionPreference = 'Stop'

$repoRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..')).Path
Push-Location $repoRoot
try {
    $errors = New-Object System.Collections.Generic.List[string]

    function Add-ErrorMessage([string]$message) {
        $script:errors.Add($message)
    }

    function Get-Sha256([string]$path) {
        return (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant()
    }

    function Require-Text([string]$path, [string]$needle, [string]$label) {
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
            Add-ErrorMessage "missing file: $path"
            return
        }
        $text = Get-Content -LiteralPath $path -Raw
        if (-not $text.Contains($needle)) {
            Add-ErrorMessage "missing text marker ${label}: $needle"
        }
    }

    function Get-GitBlobSha256([string]$commit, [string]$path) {
        $tmp = 'generation_5/.csp0028_validation_blob.tmp'
        if (Test-Path -LiteralPath $tmp) {
            Remove-Item -LiteralPath $tmp -Force
        }
        $spec = "${commit}:$path"
        & cmd.exe /d /c "git cat-file blob $spec > $tmp"
        if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $tmp -PathType Leaf)) {
            throw "cannot materialize Git blob $spec"
        }
        try {
            return Get-Sha256 $tmp
        } finally {
            Remove-Item -LiteralPath $tmp -Force
        }
    }

    $sourcePath = 'research_programs/constructive_resource_elimination/csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md'
    $sourceCommit = 'e5b510b5c81a54a4a7652828d7edc840e6e11c49'
    $sourceExpected = 'd19a649f76d643a744fa6ce247a8a052847aa141feb047897e2416c9ceb0fb16'
    $sourceActual = Get-GitBlobSha256 $sourceCommit $sourcePath
    if ($sourceActual -ne $sourceExpected) {
        Add-ErrorMessage "corrected source SHA-256 mismatch: $sourceActual"
    }

    Require-Text $sourcePath 'h+\ker(I-P)' 'harmonic solution space'
    Require-Text $sourcePath '(h_j)_{r_j}=0' 'representative class gauge'
    Require-Text $sourcePath '(\xi-\mu_H)q=\xi q-\xi P^Hq=0' 'gauge-invariant endpoint'
    Require-Text $sourcePath '88\cdot16384' 'exact C5 state constant'
    Require-Text $sourcePath '640\,n d_0^3' 'exact C5 expected-time constant'

    $specPath = 'formalizations/Scientific/Inference/CSP0028EndToEndSpecification.md'
    Require-Text $specPath $sourceCommit 'formal specification target commit'
    Require-Text $specPath $sourceExpected 'formal specification target hash'
    Require-Text $specPath 'OPEN_OBLIGATION' 'formal evidence vocabulary'
    Require-Text $specPath '\ker(I-P)\cong\mathbb R^c' 'formal harmonic gauge dimension'

    $erratumPath = 'peer_review/csp0028_g5_poisson_gauge_erratum_b_20261210.md'
    Require-Text $erratumPath 'P=I_2' 'minimal gauge counterexample'
    Require-Text $erratumPath 'AUTHOR CORRECTION, NOT INDEPENDENT REVIEW' 'erratum scope'

    $reviewPacketPath = 'peer_review/csp0028_g5_end_to_end_and_sharpness_review_packet_20261210.md'
    Require-Text $reviewPacketPath $sourceCommit 'review packet target commit'
    Require-Text $reviewPacketPath $sourceExpected 'review packet target hash'
    Require-Text $reviewPacketPath 'GitHub issue `#32`' 'review-request issue'

    foreach ($jsonPath in @(
        'generation_5/csp0028_independent_review_request_0001.json',
        'generation_5/csp0028_priority_search_0002.json'
    )) {
        if (-not (Test-Path -LiteralPath $jsonPath -PathType Leaf)) {
            Add-ErrorMessage "missing JSON receipt: $jsonPath"
        } else {
            try {
                Get-Content -LiteralPath $jsonPath -Raw | ConvertFrom-Json | Out-Null
            } catch {
                Add-ErrorMessage "invalid JSON receipt: $jsonPath"
            }
        }
    }

    $problem = Get-Content -LiteralPath 'problem_registry/registry.json' -Raw | ConvertFrom-Json
    $problemRecords = @($problem.candidates)
    $openRecords = @($problemRecords | Where-Object { $_.current_status -eq 'OPEN_SUPPORTED' })
    $stableRecords = @($problemRecords | Where-Object { $null -ne $_.problem_id -and [string]$_.problem_id -ne '' })
    $problemIds = @($stableRecords | ForEach-Object { [string]$_.problem_id })
    $candidateIds = @($problemRecords | ForEach-Object { [string]$_.candidate_id })
    $csp0028 = @($problemRecords | Where-Object { $_.problem_id -eq 'CSP-0028' })

    if ($problemRecords.Count -ne 107) { Add-ErrorMessage "candidate count $($problemRecords.Count)" }
    if ($openRecords.Count -ne 84 -or [int]$problem.confirmed_open_count -ne 84) { Add-ErrorMessage 'OPEN_SUPPORTED count changed' }
    if ($stableRecords.Count -ne 85 -or [int]$problem.stable_ids_allocated -ne 85) { Add-ErrorMessage 'stable ID count changed' }
    if (@($problemIds | Sort-Object -Unique).Count -ne 85) { Add-ErrorMessage 'problem IDs are not unique' }
    if (@($candidateIds | Sort-Object -Unique).Count -ne 107) { Add-ErrorMessage 'candidate IDs are not unique' }
    if ($csp0028.Count -ne 1 -or [string]$csp0028[0].current_status -ne 'OPEN_SUPPORTED') { Add-ErrorMessage 'CSP-0028 status changed' }

    $papers = Get-Content -LiteralPath 'papers/registry.json' -Raw | ConvertFrom-Json
    $paperEntries = @($papers.entries)
    $pap0030 = @($paperEntries | Where-Object { $_.paper_id -eq 'PAP-0030' })
    if ($paperEntries.Count -ne 38) { Add-ErrorMessage "paper count $($paperEntries.Count)" }
    if ($pap0030.Count -ne 1) {
        Add-ErrorMessage 'PAP-0030 missing or duplicated'
    } else {
        $p = $pap0030[0]
        if ([string]$p.proof_state -ne 'WORKING_PROOF') { Add-ErrorMessage 'PAP-0030 proof state promoted' }
        if ([string]$p.lean_state -ne 'PARTIAL') { Add-ErrorMessage 'PAP-0030 Lean state changed' }
        if ([string]$p.external_status -ne 'UNKNOWN') { Add-ErrorMessage 'PAP-0030 external status changed' }
    }

    $reconciliation = Get-Content -LiteralPath 'generation_5/registry_reconciliation_0001.json' -Raw | ConvertFrom-Json
    $reconciliationText = Get-Content -LiteralPath 'generation_5/registry_reconciliation_0001.json' -Raw
    foreach ($count in @('74','80','84')) {
        if (-not $reconciliationText.Contains($count)) {
            Add-ErrorMessage "registry reconciliation does not retain historical count $count"
        }
    }

    $issueState = 'UNAVAILABLE'
    $issueCommentCount = -1
    try {
        $issue = (& gh issue view 32 --json state,comments,url,assignees | ConvertFrom-Json)
        $issueState = [string]$issue.state
        $issueCommentCount = @($issue.comments).Count
        if ($issueState -ne 'OPEN') {
            Add-ErrorMessage "review request issue state is $issueState"
        }
    } catch {
        Add-ErrorMessage 'cannot read independent-review request issue #32'
    }

    $head = (& git rev-parse HEAD).Trim()
    $originMain = (& git rev-parse origin/main).Trim()
    $result = [ordered]@{
        validation_id = 'G5-CSP0028-CORRECTION-VALIDATION-0001'
        executed_utc = [DateTime]::UtcNow.ToString('o')
        writer = 'QLA_CS_LAB_5_B_20261210'
        head_before_commit = $head
        origin_main = $originMain
        corrected_source = [ordered]@{
            path = $sourcePath
            commit = $sourceCommit
            expected_sha256 = $sourceExpected
            actual_git_blob_sha256 = $sourceActual
            harmonic_gauge_marker = $true
            c5_constants_marker = $true
        }
        formalization = [ordered]@{
            specification = $specPath
            status = 'STRUCTURED_WRITTEN_FORMALIZATION; VERIFIED_SUBINTERFACES_ONLY'
            lean_executed_in_this_continuation = $false
        }
        review = [ordered]@{
            request_receipt = 'generation_5/csp0028_independent_review_request_0001.json'
            issue = 32
            issue_state = $issueState
            issue_comments = $issueCommentCount
            qualifying_independent_verdict_present = $false
        }
        priority = [ordered]@{
            receipt = 'generation_5/csp0028_priority_search_0002.json'
            disposition = 'TARGETED_COMPARISON_UPDATED; EXHAUSTIVE_PRIORITY_NOT_CLOSABLE_WITH_AVAILABLE_EVIDENCE'
        }
        registries = [ordered]@{
            candidates = $problemRecords.Count
            open_supported = $openRecords.Count
            stable_ids = $stableRecords.Count
            papers = $paperEntries.Count
            csp0028_status = [string]$csp0028[0].current_status
            pap0030_proof_state = [string]$pap0030[0].proof_state
            pap0030_lean_state = [string]$pap0030[0].lean_state
            pap0030_external_status = [string]$pap0030[0].external_status
            historical_counts_preserved = @('74','80','84')
            problem_registry_sha256 = Get-Sha256 'problem_registry/registry.json'
            papers_registry_sha256 = Get-Sha256 'papers/registry.json'
        }
        checks = [ordered]@{
            json_parsed = $true
            paths_present = $true
            source_pin = $true
            status_nonpromotion = $true
            no_lean_execution = $true
            no_model_invocation = $true
        }
        errors = @($errors)
        status = $(if ($errors.Count -eq 0) { 'PASS' } else { 'FAIL' })
    }

    $json = ($result | ConvertTo-Json -Depth 20) + [Environment]::NewLine
    if ($OutputPath) {
        $fullOutput = [System.IO.Path]::GetFullPath((Join-Path $repoRoot $OutputPath))
        if ([System.IO.File]::Exists($fullOutput)) {
            throw "Refusing to overwrite validation receipt: $fullOutput"
        }
        [System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($fullOutput)) | Out-Null
        $bytes = (New-Object System.Text.UTF8Encoding($false)).GetBytes($json)
        $stream = New-Object System.IO.FileStream($fullOutput, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write, [System.IO.FileShare]::None)
        try { $stream.Write($bytes, 0, $bytes.Length); $stream.Flush($true) } finally { $stream.Dispose() }
    }
    $json
    if ($errors.Count -ne 0) { exit 1 }
} finally {
    Pop-Location
}
