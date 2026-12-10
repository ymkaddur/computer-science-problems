$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$labRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..\..')).Path
$problemPath = Join-Path $repoRoot 'problem_registry/registry.json'
$paperPath = Join-Path $repoRoot 'papers/registry.json'
$problem = Get-Content -LiteralPath $problemPath -Raw -Encoding UTF8 | ConvertFrom-Json
$papers = Get-Content -LiteralPath $paperPath -Raw -Encoding UTF8 | ConvertFrom-Json

$open = @($problem.candidates | Where-Object current_status -eq 'OPEN_SUPPORTED').Count
$stable = @($problem.candidates | Where-Object problem_id | ForEach-Object problem_id | Sort-Object -Unique).Count
$unassigned = @($problem.candidates | Where-Object { -not $_.problem_id }).Count
if ($problem.candidates.Count -ne 107 -or $open -ne 84 -or $stable -ne 85 -or $unassigned -ne 22) {
    throw 'Problem-registry counts do not match the effective records.'
}

$papIds = @($papers.entries | ForEach-Object paper_id)
if ($papIds.Count -ne 38 -or @($papIds | Sort-Object -Unique).Count -ne 38) {
    throw 'PAP registry must contain 38 unique stable PAP IDs.'
}
if (@($papers.entries | Where-Object pdf_state -ne 'MATCHED_AND_REGISTERED').Count -ne 0) {
    throw 'A current PAP edition is not MATCHED_AND_REGISTERED.'
}

$paperChecks = @()
foreach ($entry in $papers.entries) {
    $edition = $entry.edition
    $texPath = Join-Path $repoRoot $edition.main_tex
    $pdfPath = Join-Path $repoRoot $edition.main_pdf
    $receiptPath = Join-Path $repoRoot $edition.build_receipt
    foreach ($path in @($texPath,$pdfPath,$receiptPath)) {
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing current-edition file: $path" }
    }
    $texSha = (Get-FileHash -LiteralPath $texPath -Algorithm SHA256).Hash.ToLowerInvariant()
    $pdfSha = (Get-FileHash -LiteralPath $pdfPath -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($texSha -ne $edition.tex_sha256 -or $pdfSha -ne $edition.pdf_sha256) {
        throw "Current-edition SHA-256 mismatch: $($entry.paper_id)"
    }
    $texBlob = (git -C $repoRoot hash-object $texPath).Trim()
    $pdfBlob = (git -C $repoRoot hash-object $pdfPath).Trim()
    if ($texBlob -ne $edition.tex_git_blob -or $pdfBlob -ne $edition.pdf_git_blob) {
        throw "Current-edition Git blob mismatch: $($entry.paper_id)"
    }
    $receipt = Get-Content -LiteralPath $receiptPath -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($entry.paper_id -eq 'PAP-0030') {
        if ($receipt.status -ne 'MATCHED_AND_REGISTERED' -or
            $receipt.source.local_sha256 -ne $texSha -or
            $receipt.published_pdf.sha256 -ne $pdfSha -or
            $receipt.reproduction_build.exit_codes.Count -lt 2 -or
            @($receipt.reproduction_build.exit_codes | Where-Object { $_ -ne 0 }).Count -ne 0 -or
            -not $receipt.comparison.rendered_page_images_identical -or
            -not $receipt.comparison.normalized_text_identical -or
            $receipt.comparison.page_count -ne $edition.page_count) {
            throw 'PAP-0030 exact-source reproduction receipt mismatch.'
        }
        $reproDir = Join-Path $labRoot 'generation_4/builds/PAP-0030-reproduction-0002'
        $reproPdf = Join-Path $reproDir 'main.pdf'
        $reproLog = Join-Path $reproDir 'main.log'
        if (-not (Test-Path $reproPdf -PathType Leaf) -or -not (Test-Path $reproLog -PathType Leaf)) {
            throw 'PAP-0030 reproduction PDF or log is not retained.'
        }
        if ((Get-FileHash $reproPdf -Algorithm SHA256).Hash.ToLowerInvariant() -ne $receipt.reproduction_build.artifact_sha256 -or
            (Get-FileHash $reproLog -Algorithm SHA256).Hash.ToLowerInvariant() -ne $receipt.reproduction_build.log_sha256) {
            throw 'PAP-0030 reproduction artifact/log hash mismatch.'
        }
        $paperChecks += [ordered]@{paper_id=$entry.paper_id;edition=$edition.path;status='VERIFIED';method='exact-source build receipt plus pixel-identical 11-page reproduction';tex_sha256=$texSha;pdf_sha256=$pdfSha;reproduction_pdf_sha256=$receipt.reproduction_build.artifact_sha256;reproduction_log_sha256=$receipt.reproduction_build.log_sha256}
    } else {
        if ($receipt.status -ne 'MATCHED_AND_REGISTERED' -or
            $receipt.source.sha256 -ne $texSha -or
            $receipt.pdf.sha256 -ne $pdfSha -or
            $receipt.build.exit_codes.Count -lt 2 -or
            @($receipt.build.exit_codes | Where-Object { $_ -ne 0 }).Count -ne 0 -or
            -not $receipt.checks.pdfinfo -or
            -not $receipt.checks.pdffonts -or
            -not $receipt.checks.all_fonts_embedded -or
            -not $receipt.checks.all_pages_rasterized -or
            $receipt.checks.unresolved_references -ne 0 -or
            $receipt.checks.overfull_hbox_count -ne 0 -or
            $receipt.pdf.page_count -ne $edition.page_count) {
            throw "R2 build receipt mismatch: $($entry.paper_id)"
        }
        $paperChecks += [ordered]@{paper_id=$entry.paper_id;edition=$edition.path;status='VERIFIED';method='exact TeX/PDF hashes, git blobs and bounded professional PDF build receipt';tex_sha256=$texSha;pdf_sha256=$pdfSha;build_receipt=$edition.build_receipt}
    }
}

$tracked = @(git -C $repoRoot ls-tree -r --name-only origin/main)
$r1Tex = @($tracked | Where-Object { $_ -match '/editions/20261209_g4_neutral/main\.tex$' }).Count
$r1Pdf = @($tracked | Where-Object { $_ -match '/editions/20261209_g4_neutral/main\.pdf$' }).Count
$r1Receipts = @($tracked | Where-Object { $_ -match '/editions/20261209_g4_neutral/build_receipt\.json$' }).Count
if ($r1Tex -ne 37 -or $r1Pdf -ne 37 -or $r1Receipts -ne 37) {
    throw "Historical R1 preservation check failed: TeX=$r1Tex PDF=$r1Pdf receipts=$r1Receipts"
}

$b2 = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'admission_batch_0002.json') -Raw | ConvertFrom-Json
$b3 = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'admission_batch_0003.json') -Raw | ConvertFrom-Json
$b4 = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'admission_batch_0004.json') -Raw | ConvertFrom-Json
$b7 = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'admission_batch_0007.json') -Raw | ConvertFrom-Json
$b8 = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'admission_batch_0008.json') -Raw | ConvertFrom-Json
$prior = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'portfolio_refresh_0007.json') -Raw | ConvertFrom-Json
$schemaPath = Join-Path $repoRoot 'PAPER_REGISTRY_SCHEMA.md'
if (-not (Test-Path $schemaPath -PathType Leaf)) { throw 'PAPER_REGISTRY_SCHEMA.md is missing.' }

$refresh = [ordered]@{
    generation='QLA-CS-LAB-4'
    writer='QLA_CS_LAB_4_B_20261209'
    refresh_id='0008'
    as_of_utc=[DateTime]::UtcNow.ToString('o')
    canonical_repository='ymkaddur/computer-science-problems'
    canonical_main_commit=(git -C $repoRoot rev-parse origin/main).Trim()
    baseline=$prior.baseline
    current=[ordered]@{
        registry_sha256=(Get-FileHash $problemPath -Algorithm SHA256).Hash.ToLowerInvariant()
        candidate_records=$problem.candidates.Count
        stable_ids=$stable
        open_supported=$open
        unassigned_candidates=$unassigned
    }
    admissions=[ordered]@{
        batch_0002=$b2.admissions.Count
        batch_0003=$b3.admissions.Count
        batch_0004=$b4.admissions.Count
        batch_0007=$b7.admissions.Count
        batch_0008=$b8.admissions.Count
        total=$b2.admissions.Count+$b3.admissions.Count+$b4.admissions.Count+$b7.admissions.Count+$b8.admissions.Count
    }
    actual_open_increase=$open-66
    papers=[ordered]@{
        registry_sha256=(Get-FileHash $paperPath -Algorithm SHA256).Hash.ToLowerInvariant()
        records=$papers.entries.Count
        unique_ids=@($papIds | Sort-Object -Unique).Count
        matched_and_registered=@($papers.entries | Where-Object pdf_state -eq 'MATCHED_AND_REGISTERED').Count
        r2_editions=@($papers.entries | Where-Object { $_.paper_id -ne 'PAP-0030' }).Count
        pap0030_working_preprint='PRESERVED; proof WORKING_PROOF; Lean PARTIAL; external status UNKNOWN'
        historical_r1_tex=$r1Tex
        historical_r1_pdf=$r1Pdf
        historical_r1_receipts=$r1Receipts
        verified_current_editions=$paperChecks.Count
        schema='PAPER_REGISTRY_SCHEMA.md'
        schema_sha256=(Get-FileHash $schemaPath -Algorithm SHA256).Hash.ToLowerInvariant()
        audit_receipt_sha256=(Get-FileHash (Join-Path $PSScriptRoot 'paper_pdf_audit_0003.json') -Algorithm SHA256).Hash.ToLowerInvariant()
    }
    maintenance=@(
        'Erdos #432 remains deferred: the objective is underspecified; the all-scales subpolynomial lower-bound claim is unrefereed and does not settle optimal growth.',
        'Erdos #892 remains deferred: both current open parts and the historical incomparable-input gcd convention are recorded; no stable ID allocated.',
        'CSP-0078 distinguishes the exact bounded-cost covering conjecture from the complementary Erdos-Ruzsa survivor question; the triple-log upper bound remains divergent and unrefereed.',
        'CSP-0079 records the three-parameter f(k,r,2) statement, flags the 1997 square-bracket ceiling/floor transcription, and records the unrefereed structured-family partial results.',
        'CSP-0080 records the tower upper bound and the finite computational F(2), F(3), F(4), F(5) results without treating them as asymptotic bounds.',
        'CSP-0081 is the Erdos-Tuza Problem 2 graph-classification question; the universal Problem 1 statement is known false.',
        'CSP-0082 through CSP-0085 add general-circuit PIT, one-way-function existence, total colouring, and list edge colouring; P versus NP and graph isomorphism were screened as duplicates.'
    )
    deferred=@(
        @{id='Erdos-432';reason='Density objective remains underspecified; latest all-scales subpolynomial lower-bound claim is unrefereed.'},
        @{id='Erdos-892';reason='Two open classification parts; historical gcd-free convention and scope require resolution.'},
        @{id='P versus NP';reason='Duplicate of CSP-0001.'},
        @{id='Graph Isomorphism in P';reason='Duplicate of CSP-0064.'},
        @{id='Strongly polynomial linear programming';reason='Public claimed resolution remains under independent review; not admitted or marked solved.'}
    )
    batch_0007_receipt_sha256=(Get-FileHash (Join-Path $PSScriptRoot 'admission_batch_0007.json') -Algorithm SHA256).Hash.ToLowerInvariant()
    batch_0008_receipt_sha256=(Get-FileHash (Join-Path $PSScriptRoot 'admission_batch_0008.json') -Algorithm SHA256).Hash.ToLowerInvariant()
    pap_checks=$paperChecks
    note='All counts and hashes are recomputed from the effective registry and edition files. Fourteen batch-0002/0003/0004/0007 admissions and four batch-0008 admissions yield eighteen total net admissions from the original 66 to 84. Editorial matching does not upgrade mathematical or formal maturity.'
}

$path = Join-Path $PSScriptRoot 'portfolio_refresh_0008.json'
if (Test-Path $path) { throw 'portfolio_refresh_0008.json already exists.' }
[IO.File]::WriteAllText($path, ($refresh | ConvertTo-Json -Depth 40) + [string][char]10, [Text.UTF8Encoding]::new($false))
Write-Output "baseline=66 current=$open increase=$($refresh.actual_open_increase) target=1000"
Write-Output "batches=$($b2.admissions.Count)+$($b3.admissions.Count)+$($b4.admissions.Count)+$($b7.admissions.Count)+$($b8.admissions.Count)"
Write-Output "papers=$($paperChecks.Count) r1=$r1Tex/$r1Pdf/$r1Receipts"
Write-Output "registry_sha256=$($refresh.current.registry_sha256)"
Write-Output "papers_registry_sha256=$($refresh.papers.registry_sha256)"
