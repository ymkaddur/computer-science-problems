#!/usr/bin/env bash
set -euo pipefail
src=/mnt/c/Users/ymkad/agentes-locales/quant_local_AI/laboratory_control/researchers/QLA_CS_LAB_4_C_20261209/publication_worktree/formalizations/reverse_hierarchical_entropy
check_dir=/tmp/qla-c4-pmf-kernel
mkdir -p "$check_dir"
cp "$src/EntropyTrialMachine.lean" "$check_dir/EntropyTrialMachine.lean"
cp "$src/EntropyTrialCounterInvariant.lean" "$check_dir/EntropyTrialCounterInvariant.lean"
cp "$src/EntropyTrialPMF.lean" "$check_dir/EntropyTrialPMF.lean"
mapfile -t lean_libs < <(find /home/ymkad/oma-fc/.lake -type d -path '*/build/lib/lean' | sort)
if [[ ${#lean_libs[@]} -eq 0 ]]; then echo 'missing prebuilt Lean libraries' >&2; exit 66; fi
lean_path="$check_dir:$(IFS=:; printf '%s' "${lean_libs[*]}")"
export LEAN_PATH="$lean_path"
export LEAN_NUM_THREADS=1
ulimit -c 0
ulimit -t 27
lean_bin=/home/ymkad/.elan/toolchains/leanprover--lean4---v4.33.1/bin/lean
cd "$check_dir"
sha256sum EntropyTrialMachine.lean EntropyTrialCounterInvariant.lean EntropyTrialPMF.lean
"$lean_bin" -j1 -M 768 -DwarningAsError=true -o EntropyTrialMachine.olean EntropyTrialMachine.lean
"$lean_bin" -j1 -M 768 -DwarningAsError=true -o EntropyTrialCounterInvariant.olean EntropyTrialCounterInvariant.lean
"$lean_bin" -j1 -M 768 -DwarningAsError=true EntropyTrialPMF.lean