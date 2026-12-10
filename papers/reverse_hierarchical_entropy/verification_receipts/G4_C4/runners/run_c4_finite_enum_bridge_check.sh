#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 3 ]]; then echo 'expected three SHA-256 values' >&2; exit 64; fi
root=/mnt/c/Users/ymkad/agentes-locales/quant_local_AI/laboratory_control/researchers/QLA_CS_LAB_4_C_20261209/publication_worktree_mainbase
src_enum="$root/formalizations/Scientific/Inference/FiniteEnumCore.lean"
src_machine="$root/formalizations/reverse_hierarchical_entropy/EntropyTrialMachine.lean"
src_bridge="$root/formalizations/reverse_hierarchical_entropy/ReverseHierarchyCounterBridge.lean"
for pair in "$src_enum:$1" "$src_machine:$2" "$src_bridge:$3"; do f=${pair%%:*}; expected=${pair##*:}; actual=$(sha256sum "$f"|cut -d' ' -f1); [[ "$actual" == "$expected" ]] || { echo "source hash mismatch: $f" >&2; exit 65; }; done
check_dir=/tmp/qla-c4-finite-enum-bridge
machine_dir=/tmp/qla-c4-trial-core
mkdir -p "$check_dir"
[[ -f "$machine_dir/EntropyTrialMachine.olean" ]] || { echo 'missing prior checked EntropyTrialMachine.olean' >&2; exit 66; }
cp "$src_enum" "$check_dir/FiniteEnumCore.lean"
cp "$src_bridge" "$check_dir/ReverseHierarchyCounterBridge.lean"
cp "$machine_dir/EntropyTrialMachine.olean" "$check_dir/EntropyTrialMachine.olean"
export LEAN_PATH="$check_dir"
export LEAN_NUM_THREADS=1
ulimit -c 0
ulimit -t 27
cd "$check_dir"
out=/mnt/c/Users/ymkad/agentes-locales/quant_local_AI/laboratory_control/researchers/QLA_CS_LAB_4_C_20261209/finite_enum_bridge_lean_output.txt
set +e
/home/ymkad/.elan/toolchains/leanprover--lean4---v4.33.1/bin/lean -j1 -M 768 -DwarningAsError=true -o FiniteEnumCore.olean FiniteEnumCore.lean > "$out" 2>&1
code=$?
if [[ $code -eq 0 ]]; then /home/ymkad/.elan/toolchains/leanprover--lean4---v4.33.1/bin/lean -j1 -M 768 -DwarningAsError=true -o ReverseHierarchyCounterBridge.olean ReverseHierarchyCounterBridge.lean >> "$out" 2>&1; code=$?; fi
set -e
printf '\nexit_code=%s\n' "$code" >> "$out"
cat "$out"
exit "$code"