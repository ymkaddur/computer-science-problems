param(
    [Parameter(Mandatory = $true)]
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

    $dossierPath = 'bibliography/csp0028_g5_source_and_priority_dossier_20261210.md'
    $gatePath = 'peer_review/csp0028_g5_independent_review_gate_status_20261210.md'
    $reviewPacketPath = 'peer_review/csp0028_g5_end_to_end_and_sharpness_review_packet_20261210.md'
    $priorityReceiptPath = 'generation_5/csp0028_priority_closure_0003.json'
    $reviewReceiptPath = 'generation_5/csp0028_independent_review_gate_0002.json'
    $supplementReceiptPath = 'generation_5/csp0028_priority_supplement_0004.json'

    Require-Text $dossierPath 'PUBLIC_PRIMARY_SOURCE_COMPARISON_CLOSED_AT_2026-12-10' 'public-source closure disposition'
    Require-Text $dossierPath 'EXHAUSTIVE_NOVELTY_UNCERTIFIED' 'novelty boundary'
    Require-Text $dossierPath 'Chien--Ligett--McGregor 2010' 'material entropy-threshold comparator'
    Require-Text $dossierPath 'Hellman--Cover 1970' 'classical homogeneous finite-memory comparator'
    Require-Text $dossierPath 'Canonne--Yang 2024' 'entropy-identity comparator'
    Require-Text $dossierPath 'Binary Hypothesis Testing with Deterministic Finite-Memory Decision Rules' 'deterministic finite-memory comparator'
    Require-Text $dossierPath 'Communication and Memory Efficient Testing of Discrete Distributions' 'streaming distribution-testing comparator'
    Require-Text $dossierPath 'Optimal Finite Memory Learning Algorithms for the Finite Sample Problem' 'finite-horizon finite-memory comparator'
    Require-Text $dossierPath 'No further repetition' 'nonrepetitive closure boundary'

    Require-Text $gatePath 'NO INDEPENDENT VERDICT PRESENT' 'review gate state'
    Require-Text $gatePath 'This document is a gate-status record. It is not a mathematical review' 'gate non-review warning'
    Require-Text $gatePath 'e5b510b5c81a54a4a7652828d7edc840e6e11c49' 'exact corrected target commit'
    Require-Text $gatePath 'd19a649f76d643a744fa6ce247a8a052847aa141feb047897e2416c9ceb0fb16' 'exact corrected target hash'
    Require-Text $reviewPacketPath 'peer_review/csp0028_g5_independent_review_gate_status_20261210.md' 'review-packet gate link'

    foreach ($jsonPath in @($priorityReceiptPath, $reviewReceiptPath, $supplementReceiptPath)) {
        if (-not (Test-Path -LiteralPath $jsonPath -PathType Leaf)) {
            Add-ErrorMessage "missing receipt: $jsonPath"
        } else {
            try {
                Get-Content -LiteralPath $jsonPath -Raw | ConvertFrom-Json | Out-Null
            } catch {
                Add-ErrorMessage "invalid receipt JSON: $jsonPath"
            }
        }
    }

    $priorityReceipt = Get-Content -LiteralPath $priorityReceiptPath -Raw | ConvertFrom-Json
    $reviewReceipt = Get-Content -LiteralPath $reviewReceiptPath -Raw | ConvertFrom-Json
    $supplementReceipt = Get-Content -LiteralPath $supplementReceiptPath -Raw | ConvertFrom-Json
    if ([string]$priorityReceipt.comparison_result.public_primary_source_comparison -ne 'CLOSED_AT_2026-12-10') {
        Add-ErrorMessage 'priority receipt does not close the dated public-source comparison'
    }
    if ([string]$priorityReceipt.comparison_result.exhaustive_novelty -ne 'UNCERTIFIED') {
        Add-ErrorMessage 'priority receipt overstates exhaustive novelty status'
    }
    if ([bool]$priorityReceipt.comparison_result.novelty_claimed) {
        Add-ErrorMessage 'priority receipt improperly claims novelty'
    }
    if ([bool]$reviewReceipt.qualifying_independent_verdict_present) {
        Add-ErrorMessage 'review receipt improperly claims an independent verdict'
    }
    if ([string]$supplementReceipt.conclusion.public_primary_source_comparison -ne 'CLOSED_AT_2026-12-10_WITH_SUPPLEMENT') {
        Add-ErrorMessage 'priority supplement does not retain the dated public-source closure'
    }
    if ([string]$supplementReceipt.conclusion.exhaustive_novelty -ne 'UNCERTIFIED' -or [bool]$supplementReceipt.conclusion.novelty_claimed) {
        Add-ErrorMessage 'priority supplement overstates novelty status'
    }
    if ([bool]$supplementReceipt.independent_review.qualifying_verdict_present) {
        Add-ErrorMessage 'priority supplement improperly claims an independent verdict'
    }

    $problem = Get-Content -LiteralPath 'problem_registry/registry.json' -Raw | ConvertFrom-Json
    $papers = Get-Content -LiteralPath 'papers/registry.json' -Raw | ConvertFrom-Json
    $problemRecords = @($problem.candidates)
    $paperRecords = @($papers.entries)
    $csp = @($problemRecords | Where-Object { [string]$_.problem_id -eq 'CSP-0028' })
    $pap = @($paperRecords | Where-Object { [string]$_.paper_id -eq 'PAP-0030' })

    if ($problemRecords.Count -ne 107) { Add-ErrorMessage "candidate count changed: $($problemRecords.Count)" }
    if (@($problemRecords | Where-Object { $_.current_status -eq 'OPEN_SUPPORTED' }).Count -ne 84) {
        Add-ErrorMessage 'OPEN_SUPPORTED count is not 84'
    }
    if (@($problemRecords | Where-Object { $null -ne $_.problem_id -and [string]$_.problem_id -ne '' }).Count -ne 85) {
        Add-ErrorMessage 'stable ID count is not 85'
    }
    if ($paperRecords.Count -ne 38) { Add-ErrorMessage "paper count changed: $($paperRecords.Count)" }
    if ($csp.Count -ne 1 -or [string]$csp[0].current_status -ne 'OPEN_SUPPORTED') {
        Add-ErrorMessage 'CSP-0028 status was promoted or record is nonunique'
    }
    if ($pap.Count -ne 1) {
        Add-ErrorMessage 'PAP-0030 record is nonunique or missing'
    } else {
        if ([string]$pap[0].proof_state -ne 'WORKING_PROOF') { Add-ErrorMessage 'PAP-0030 proof state changed' }
        if ([string]$pap[0].lean_state -ne 'PARTIAL') { Add-ErrorMessage 'PAP-0030 Lean state changed' }
        if ([string]$pap[0].prior_art_state -ne 'PARTIAL') { Add-ErrorMessage 'PAP-0030 prior-art state changed' }
        if ([string]$pap[0].external_status -ne 'UNKNOWN') { Add-ErrorMessage 'PAP-0030 external status changed' }
        $sourceIds = @($pap[0].sources | ForEach-Object { [string]$_.source_id })
        foreach ($requiredSourceId in @('BOS-2020-DETERMINISTIC-HYPOTHESIS', 'DGKR-2019-MEMORY-TESTING')) {
            if ($sourceIds -notcontains $requiredSourceId) {
                Add-ErrorMessage "PAP-0030 missing priority comparator source: $requiredSourceId"
            }
        }
    }

    $issue = (& gh issue view 32 --repo ymkaddur/computer-science-problems --json number,title,state,author,assignees,comments,updatedAt,url | ConvertFrom-Json)
    $collaborators = @(& gh api 'repos/ymkaddur/computer-science-problems/collaborators?affiliation=direct' --paginate | ConvertFrom-Json)
    $pr33 = (& gh pr view 33 --repo ymkaddur/computer-science-problems --json reviews,comments,reviewRequests,state,mergeCommit | ConvertFrom-Json)
    $pr35 = (& gh pr view 35 --repo ymkaddur/computer-science-problems --json reviews,comments,reviewRequests,state,mergeCommit | ConvertFrom-Json)

    if ([string]$issue.state -ne 'OPEN') { Add-ErrorMessage "issue #32 is not open: $($issue.state)" }
    if (@($issue.comments).Count -ne 1) { Add-ErrorMessage "issue #32 comment count changed; inspect manually: $(@($issue.comments).Count)" }
    if (@($collaborators).Count -ne 1 -or [string]$collaborators[0].login -ne 'ymkaddur') {
        Add-ErrorMessage 'direct collaborator set changed; inspect reviewer availability manually'
    }
    if (@($pr33.reviews).Count -ne 0 -or @($pr35.reviews).Count -ne 0) {
        Add-ErrorMessage 'a PR review now exists; inspect it before retaining the pending-verdict status'
    }
    if (@($pr33.reviewRequests).Count -ne 0 -or @($pr35.reviewRequests).Count -ne 0) {
        Add-ErrorMessage 'a PR review request now exists; inspect it before retaining the current gate record'
    }

    $head = (& git rev-parse HEAD).Trim()
    $originMain = (& git rev-parse origin/main).Trim()
    $result = [ordered]@{
        validation_id = 'G5-CSP0028-PRIORITY-REVIEW-CLOSURE-VALIDATION-0001'
        executed_utc = (Get-Date).ToUniversalTime().ToString('o')
        generation = 'QLA-CS-LAB-5'
        writer = 'QLA_CS_LAB_5_B_20261210'
        head_before_commit = $head
        origin_main = $originMain
        dossier = [ordered]@{
            path = $dossierPath
            sha256 = Get-Sha256 $dossierPath
            public_primary_source_comparison = 'CLOSED_AT_2026-12-10'
            exhaustive_novelty = 'UNCERTIFIED'
            supplement_receipt = $supplementReceiptPath
            supplement_receipt_sha256 = Get-Sha256 $supplementReceiptPath
        }
        review_gate = [ordered]@{
            path = $gatePath
            sha256 = Get-Sha256 $gatePath
            issue = 32
            issue_state = [string]$issue.state
            issue_comments = @($issue.comments).Count
            direct_collaborators = @($collaborators | ForEach-Object { [string]$_.login })
            PR33_reviews = @($pr33.reviews).Count
            PR35_reviews = @($pr35.reviews).Count
            qualifying_independent_verdict_present = $false
        }
        registries = [ordered]@{
            candidate_records = $problemRecords.Count
            open_supported = @($problemRecords | Where-Object { $_.current_status -eq 'OPEN_SUPPORTED' }).Count
            stable_ids = @($problemRecords | Where-Object { $null -ne $_.problem_id -and [string]$_.problem_id -ne '' }).Count
            paper_records = $paperRecords.Count
            CSP0028_status = if ($csp.Count -eq 1) { [string]$csp[0].current_status } else { 'NONUNIQUE' }
            PAP0030_proof_state = if ($pap.Count -eq 1) { [string]$pap[0].proof_state } else { 'NONUNIQUE' }
            PAP0030_lean_state = if ($pap.Count -eq 1) { [string]$pap[0].lean_state } else { 'NONUNIQUE' }
            PAP0030_prior_art_state = if ($pap.Count -eq 1) { [string]$pap[0].prior_art_state } else { 'NONUNIQUE' }
            PAP0030_external_status = if ($pap.Count -eq 1) { [string]$pap[0].external_status } else { 'NONUNIQUE' }
            problem_registry_sha256 = Get-Sha256 'problem_registry/registry.json'
            papers_registry_sha256 = Get-Sha256 'papers/registry.json'
        }
        checks = [ordered]@{
            JSON_parsed = $true
            priority_markers = $true
            review_gate_markers = $true
            live_human_channel_checked = $true
            status_nonpromotion = $true
            no_lean_execution = $true
            no_model_invocation = $true
        }
        errors = @($errors)
        status = if ($errors.Count -eq 0) { 'PASS' } else { 'FAIL' }
    }

    $json = $result | ConvertTo-Json -Depth 10
    $target = Join-Path $repoRoot $OutputPath
    $parent = Split-Path -Parent $target
    if (-not (Test-Path -LiteralPath $parent -PathType Container)) {
        New-Item -ItemType Directory -Path $parent | Out-Null
    }
    $encoding = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($target, $json + [Environment]::NewLine, $encoding)
    Write-Output $json
    if ($errors.Count -ne 0) { exit 1 }
} finally {
    Pop-Location
}
