#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 4 ]]; then echo 'expected four SHA-256 values' >&2; exit 64; fi
src=/mnt/c/Users/ymkad/agentes-locales/quant_local_AI/laboratory_control/researchers/QLA_CS_LAB_4_C_20261209/publication_worktree/formalizations/reverse_hierarchical_entropy
check_dir=/tmp/qla-c4-counter-bridge
mkdir -p "$check_dir"
files=(SharedRegisterInvariant.lean EntropyTrialMachine.lean EntropyTrialCounterInvariant.lean ReverseHierarchyCounterBridge.lean)
source_paths=("$src/SharedRegisterInvariant.lean" "$src/EntropyTrialMachine.lean" "$src/EntropyTrialCounterInvariant.lean" "$src/ReverseHierarchyCounterBridge.lean")
expected_hashes=("$1" "$2" "$3" "$4")
for i in 0 1 2 3; do
  actual=$(sha256sum "${source_paths[$i]}" | cut -d' ' -f1)
  if [[ "$actual" != "${expected_hashes[$i]}" ]]; then
    echo "source hash mismatch for ${files[$i]}: actual=$actual" >&2
    exit 65
  fi
  cp "${source_paths[$i]}" "$check_dir/${files[$i]}"
done
cd /home/ymkad/oma-fc
base_path="$(find /home/ymkad/oma-fc/.lake -type d -path '*/build/lib/lean' | sort | paste -sd: -)"
export LEAN_PATH="$check_dir:$base_path"
export LEAN_NUM_THREADS=1
ulimit -c 0
ulimit -t 27
lean_bin=/home/ymkad/.elan/toolchains/leanprover--lean4---v4.33.1/bin/lean
cd "$check_dir"
sha256sum "${files[@]}"
"$lean_bin" -j1 -M 768 -DwarningAsError=true -o SharedRegisterInvariant.olean SharedRegisterInvariant.lean
"$lean_bin" -j1 -M 768 -DwarningAsError=true -o EntropyTrialMachine.olean EntropyTrialMachine.lean
"$lean_bin" -j1 -M 768 -DwarningAsError=true -o EntropyTrialCounterInvariant.olean EntropyTrialCounterInvariant.lean
"$lean_bin" -j1 -M 768 -DwarningAsError=true ReverseHierarchyCounterBridge.lean