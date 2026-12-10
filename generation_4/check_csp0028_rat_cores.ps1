$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$moduleRoot = Join-Path $repoRoot 'formalizations/Scientific/Inference'
$modules = @(
    'FinitePacketListSumCore',
    'FinitePacketRatCore',
    'FinitePacketRatAbsCore',
    'FinitePacketOccupationRatCore'
)
foreach ($module in $modules) {
    $sourcePath = Join-Path $moduleRoot ($module + '.lean')
    $receiptPath = Join-Path $moduleRoot ($module + '.receipt.json')
    if (-not (Test-Path $sourcePath -PathType Leaf) -or -not (Test-Path $receiptPath -PathType Leaf)) {
        throw "Missing source or receipt for $module"
    }
    $receipt = Get-Content -LiteralPath $receiptPath -Raw -Encoding UTF8 | ConvertFrom-Json
    $sourceHash = (Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($sourceHash -ne $receipt.source_sha256) { throw "Source hash mismatch for $module" }
    if ($receipt.exit_code -ne 0 -or -not $receipt.lease_acquired_and_released) { throw "No successful bounded lease receipt for $module" }
    if ($receipt.lean_toolchain -ne 'leanprover/lean4:v4.33.1' -or
        $receipt.mathlib_revision -ne '0df444a360eaa60ab8c11dca51a86af692955474' -or
        $receipt.mathlib_imports) { throw "Toolchain/dependency mismatch for $module" }
    $logPath = Join-Path $repoRoot $receipt.log
    if (-not (Test-Path $logPath -PathType Leaf)) { throw "Missing exact Lean log for $module" }
    $logHash = (Get-FileHash -LiteralPath $logPath -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($logHash -ne $receipt.log_sha256) { throw "Lean log hash mismatch for $module" }
    foreach ($declaration in $receipt.axioms.PSObject.Properties) {
        if (@($declaration.Value | Where-Object { $_ -eq 'sorryAx' }).Count -gt 0) {
            throw "sorryAx dependency in $module.$($declaration.Name)"
        }
    }
    if ($module -ne 'FinitePacketListSumCore' -and -not $receipt.sorryAx_absent) {
        throw "Receipt does not explicitly exclude sorryAx for $module"
    }
    Write-Output "$module PASS source=$sourceHash log=$logHash"
}
