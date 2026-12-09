param()
$ErrorActionPreference = 'Stop'
$owner = 'QLA_CS_LAB_4_C_20261209'
$root = $PSScriptRoot
$controlRoot = 'C:/Users/ymkad/agentes-locales/quant_local_AI/laboratory_control'
$leasePath = Join-Path $controlRoot 'generation_2/compute_lease.json'
$worktree = Join-Path $root 'publication_worktree'
$files = @(
  'formalizations/reverse_hierarchical_entropy/SharedRegisterInvariant.lean',
  'formalizations/reverse_hierarchical_entropy/EntropyTrialMachine.lean',
  'formalizations/reverse_hierarchical_entropy/EntropyTrialCounterInvariant.lean',
  'formalizations/reverse_hierarchical_entropy/ReverseHierarchyCounterBridge.lean'
)
$hashes = [ordered]@{}
foreach ($file in $files) {
  $full = Join-Path $worktree $file
  $hashes[$file] = (Get-FileHash -LiteralPath $full -Algorithm SHA256).Hash.ToLowerInvariant()
}
$nonce = [guid]::NewGuid().ToString()
$lease = [ordered]@{
  owner = $owner
  owner_nonce = $nonce
  purpose = 'CSP-0008 bounded kernel check: generic trial counter invariant, triangular/rectangular embedding, shared-register arithmetic'
  branch = 'research/c4-csp0008-principal-20261209'
  worktree = $worktree
  sources = $hashes
  acquired_utc = [DateTime]::UtcNow.ToString('o')
  wall_seconds = 28
  cpu_seconds = 27
  memory_bytes = 805306368
  memory_swap_bytes = 0
  threads = 1
  pids = 32
  warning_as_error = $true
  controller = 'systemd-user-cgroup-v2'
}
$stream = $null
try {
  $stream = [IO.File]::Open($leasePath, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
} catch [IO.IOException] {
  throw 'Shared compute lease is occupied. No Lean process was started.'
}
try {
  $bytes = [Text.UTF8Encoding]::new($false).GetBytes(($lease | ConvertTo-Json -Depth 8) + "`n")
  $stream.Write($bytes, 0, $bytes.Length)
  $stream.Flush($true)
} finally { $stream.Dispose() }
$observed = $false
$code = 125
try {
  $unixScript = '/mnt/c/Users/ymkad/agentes-locales/quant_local_AI/laboratory_control/researchers/QLA_CS_LAB_4_C_20261209/run_c4_counter_bridge_check.sh'
  $unit = 'qla-c4-counter-' + [guid]::NewGuid().ToString('N')
  $hashArgs = ($files | ForEach-Object { $hashes[$_] }) -join ' '
  & wsl.exe -d Ubuntu-24.04 -- bash --noprofile --norc -c "systemctl --user is-system-running >/dev/null && systemd-run --user --wait --collect --pipe --quiet --unit=$unit -p MemoryMax=805306368 -p MemorySwapMax=0 -p TasksMax=32 --setenv=LEAN_NUM_THREADS=1 /usr/bin/timeout --signal=TERM --kill-after=1s 28s bash $unixScript $hashArgs"
  $code = $LASTEXITCODE
  $observed = $true
  Write-Output "observed_exit_code=$code"
} finally {
  if ($observed) {
    if (-not (Test-Path -LiteralPath $leasePath)) { throw 'Owned lease disappeared before release.' }
    $current = Get-Content -LiteralPath $leasePath -Raw | ConvertFrom-Json
    if ($current.owner -ne $owner -or $current.owner_nonce -ne $nonce) { throw 'Lease ownership changed; refusing release.' }
    Remove-Item -LiteralPath $leasePath -Force
    Write-Output 'own_lease_released_after_observed_exit=true'
  } else {
    Write-Output 'exit_unconfirmed_lease_preserved=true'
  }
}
exit $code
