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

    $sourcePath = 'research_programs/constructive_resource_elimination/harmonic_poisson_dual_certificate.md'
    $specPath = 'formalizations/Scientific/Inference/CSP0028EndToEndSpecification.md'
    $auditPath = 'peer_review/csp0028_g5_poisson_dual_self_audit_b_20261210.md'
    $receiptPath = 'generation_5/csp0028_poisson_dual_0001.json'

    Require-Text $sourcePath 'Theorem 3.1 -- annihilator dual' 'annihilator dual theorem'
    Require-Text $sourcePath 'Corollary 4.1 -- residual dual' 'row-space residual dual'
    Require-Text $sourcePath 'Theorem 5.1 -- equal-absorption fibre diameter' 'absorption fibre theorem'
    Require-Text $sourcePath 'Zero forcing' 'degenerate zero-forcing case'
    Require-Text $specPath 'Supplementary interface 8.7' 'formal specification dual interface'
    Require-Text $auditPath 'author self-audit, not independent review' 'audit independence boundary'

    try {
        $receipt = Get-Content -LiteralPath $receiptPath -Raw | ConvertFrom-Json
    } catch {
        Add-ErrorMessage "invalid receipt JSON: $receiptPath"
        $receipt = $null
    }

    if ($null -ne $receipt) {
        if ([string]$receipt.source.sha256 -ne (Get-Sha256 $sourcePath)) {
            Add-ErrorMessage 'dual source SHA-256 does not match receipt'
        }
        if ([string]$receipt.formal_specification.sha256 -ne (Get-Sha256 $specPath)) {
            Add-ErrorMessage 'formal specification SHA-256 does not match receipt'
        }
        if ([string]$receipt.author_audit.sha256 -ne (Get-Sha256 $auditPath)) {
            Add-ErrorMessage 'author audit SHA-256 does not match receipt'
        }
        if ([bool]$receipt.author_audit.independent) {
            Add-ErrorMessage 'author audit improperly marked independent'
        }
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
    }

    $issue = (& gh issue view 32 --repo ymkaddur/computer-science-problems --json number,state,updatedAt,comments | ConvertFrom-Json)
    $qualifyingVerdict = $false
    if (@($issue.comments).Count -gt 1) {
        Add-ErrorMessage 'issue #32 has new comments; inspect manually before retaining pending-review status'
    }

    $head = (& git rev-parse HEAD).Trim()
    $originMain = (& git rev-parse origin/main).Trim()
    $result = [ordered]@{
        validation_id = 'G5-CSP0028-POISSON-DUAL-VALIDATION-0001'
        executed_utc = (Get-Date).ToUniversalTime().ToString('o')
        generation = 'QLA-CS-LAB-5'
        writer = 'QLA_CS_LAB_5_B_20261210'
        head_before_commit = $head
        origin_main = $originMain
        source = [ordered]@{
            path = $sourcePath
            sha256 = Get-Sha256 $sourcePath
        }
        receipt = [ordered]@{
            path = $receiptPath
            sha256 = Get-Sha256 $receiptPath
        }
        review_gate = [ordered]@{
            issue = 32
            issue_state = [string]$issue.state
            issue_comments = @($issue.comments).Count
            qualifying_independent_verdict_present = $qualifyingVerdict
        }
        registries = [ordered]@{
            candidate_records = $problemRecords.Count
            open_supported = @($problemRecords | Where-Object { $_.current_status -eq 'OPEN_SUPPORTED' }).Count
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
            explicit_paths_only = $true
            written_proof_markers = $true
            formal_map = $true
            author_audit_not_independent = $true
            live_human_channel_checked = $true
            status_nonpromotion = $true
            no_lean_execution = $true
            no_model_invocation = $true
            no_recursive_broad_search = $true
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
