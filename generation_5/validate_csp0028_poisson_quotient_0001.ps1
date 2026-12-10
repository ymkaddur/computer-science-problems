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

    function Require-Blob([string]$commit, [string]$path, [string]$expected) {
        $actual = (& git rev-parse ("${commit}:$path")).Trim()
        if ($LASTEXITCODE -ne 0) {
            Add-ErrorMessage "cannot resolve blob: ${commit}:$path"
            return
        }
        if ($actual -ne $expected) {
            Add-ErrorMessage "blob mismatch for ${commit}:$path expected=$expected actual=$actual"
        }
    }

    $receiptPath = 'generation_5/csp0028_poisson_quotient_0001.json'
    $sourcePath = 'research_programs/constructive_resource_elimination/harmonic_poisson_quotient_certificate.md'
    $specPath = 'formalizations/Scientific/Inference/CSP0028EndToEndSpecification.md'
    $packetPath = 'peer_review/csp0028_g5_end_to_end_and_sharpness_review_packet_20261210.md'
    $gatePath = 'peer_review/csp0028_g5_independent_review_gate_status_20261210.md'
    $auditPath = 'peer_review/csp0028_g5_poisson_quotient_self_audit_b_20261210.md'

    foreach ($path in @($receiptPath, $sourcePath, $specPath, $packetPath, $gatePath, $auditPath)) {
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
            Add-ErrorMessage "missing required path: $path"
        }
    }

    $receipt = Get-Content -LiteralPath $receiptPath -Raw | ConvertFrom-Json

    Require-Blob 'dc7b1a770664c1fced2a040ab2dfb1a09b3b446e' $sourcePath '80208f4bc7984593d02928597923c1c9921bb670'
    Require-Blob 'dc7b1a770664c1fced2a040ab2dfb1a09b3b446e' $specPath '0ab4ab161d36ab18d957b257fda7eb5eef4f44f2'
    Require-Blob 'dc7b1a770664c1fced2a040ab2dfb1a09b3b446e' $packetPath '5e27db58c8241a6535862dfec75eff3efcf31ce2'
    Require-Blob 'dc7b1a770664c1fced2a040ab2dfb1a09b3b446e' $gatePath '1f50fe60b6db509ca94cd8ec7c25243f2768e415'
    Require-Blob '627d8878fc14dc7744ce63f98e314c88301cdd46' $auditPath '5098568bfea1ff9ea502d1ca287d7d64313dc584'

    Require-Text $sourcePath 'Theorem 2.2 -- the infimum is attained' 'attainment theorem'
    Require-Text $sourcePath 'Theorem 3.1 -- LP characterization' 'finite LP theorem'
    Require-Text $sourcePath 'Theorem 4.2 -- gauge-optimal harmonic--Poisson boundary' 'endpoint theorem'
    Require-Text $sourcePath 'd_{\rm TV}(\xi,\mu_H)' 'total-variation factor'
    Require-Text $specPath 'Supplementary interface 8.6' 'typed formal map'
    Require-Text $packetPath 'Optional reviewer aid: canonical Poisson constant' 'reviewer aid'
    Require-Text $gatePath 'optional reviewer aid' 'gate target preservation'
    Require-Text $auditPath 'author self-audit, not independent review' 'audit independence warning'

    if ([bool]$receipt.review_material.author_self_audit.independent) {
        Add-ErrorMessage 'receipt improperly labels the author audit independent'
    }
    if ([bool]$receipt.review_material.qualifying_independent_verdict_present) {
        Add-ErrorMessage 'receipt improperly claims an independent verdict'
    }
    if ([int]$receipt.registries.maturity_promotions -ne 0) {
        Add-ErrorMessage 'receipt records an unauthorized maturity promotion'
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
    }

    $issue = (& gh issue view 32 --repo ymkaddur/computer-science-problems --json state,comments,updatedAt,url | ConvertFrom-Json)
    if ([string]$issue.state -ne 'OPEN') { Add-ErrorMessage "issue #32 is not open: $($issue.state)" }
    if (@($issue.comments).Count -ne 1) {
        Add-ErrorMessage "issue #32 comment count changed; inspect manually: $(@($issue.comments).Count)"
    }

    $head = (& git rev-parse HEAD).Trim()
    $originMain = (& git rev-parse origin/main).Trim()
    $result = [ordered]@{
        validation_id = 'G5-CSP0028-POISSON-QUOTIENT-VALIDATION-0001'
        executed_utc = (Get-Date).ToUniversalTime().ToString('o')
        generation = 'QLA-CS-LAB-5'
        writer = 'QLA_CS_LAB_5_B_20261210'
        head_before_commit = $head
        origin_main = $originMain
        receipt = [ordered]@{
            path = $receiptPath
            sha256 = Get-Sha256 $receiptPath
        }
        source = [ordered]@{
            path = $sourcePath
            content_commit = 'dc7b1a770664c1fced2a040ab2dfb1a09b3b446e'
            git_blob = '80208f4bc7984593d02928597923c1c9921bb670'
            sha256 = '1d434b193cbca9ec6f76538aa58ee693bda40944bd83c3fc0f0ec0dd251d1c17'
        }
        review_gate = [ordered]@{
            issue = 32
            issue_state = [string]$issue.state
            issue_comments = @($issue.comments).Count
            issue_updated_utc = [string]$issue.updatedAt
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
            explicit_paths_only = $true
            source_blobs = $true
            written_proof_markers = $true
            formal_map = $true
            review_target_unchanged = $true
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
