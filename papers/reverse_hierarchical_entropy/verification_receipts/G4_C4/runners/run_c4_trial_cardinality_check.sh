#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 2 ]]; then echo 'expected two SHA-256 values' >&2; exit 64; fi
src=/mnt/c/Users/ymkad/agentes-locales/quant_local_AI/laboratory_control/researchers/QLA_CS_LAB_4_C_20261209/publication_worktree_mainbase/formalizations/reverse_hierarchical_entropy
check_dir=/tmp/qla-c4-cardinality
mkdir -p "$check_dir"
files=(EntropyTrialMachine.lean EntropyTrialCardinality.lean)
source_paths=("$src/EntropyTrialMachine.lean" "$src/EntropyTrialCardinality.lean")
expected_hashes=("$1" "$2")
for i in 0 1; do
  actual=$(sha256sum "${source_paths[$i]}" | cut -d' ' -f1)
  if [[ "$actual" != "${expected_hashes[$i]}" ]]; then echo "source hash mismatch for ${files[$i]}: actual=$actual" >&2; exit 65; fi
  cp "${source_paths[$i]}" "$check_dir/${files[$i]}"
done
mapfile -t lean_libs < <(find /home/ymkad/oma-fc/.lake -type d -path '*/build/lib/lean' | sort)
if [[ ${#lean_libs[@]} -eq 0 ]]; then echo 'missing prebuilt Lean libraries' >&2; exit 66; fi
export LEAN_PATH="$check_dir:$(IFS=:; printf '%s' "${lean_libs[*]}")"
export LEAN_NUM_THREADS=1
ulimit -c 0
ulimit -t 27
lean_bin=/home/ymkad/.elan/toolchains/leanprover--lean4---v4.33.1/bin/lean
cd "$check_dir"
sha256sum "${files[@]}"
"$lean_bin" -j1 -M 768 -DwarningAsError=true -o EntropyTrialMachine.olean EntropyTrialMachine.lean
"$lean_bin" -j1 -M 768 -DwarningAsError=true EntropyTrialCardinality.lean