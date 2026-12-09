#!/usr/bin/env bash
set -euo pipefail
src=/mnt/c/Users/ymkad/agentes-locales/quant_local_AI/laboratory_control/researchers/QLA_CS_LAB_4_C_20261209/publication_worktree/formalizations/Scientific/Inference
check_dir=/tmp/qla-c4-register-arithmetic
mkdir -p "$check_dir/Scientific/Inference"
cp "$src/SharedRegisterInvariant.lean" "$check_dir/Scientific/Inference/SharedRegisterInvariant.lean"
cp "$src/ReverseHierarchyRegisterArithmetic.lean" "$check_dir/Scientific/Inference/ReverseHierarchyRegisterArithmetic.lean"
export LEAN_PATH="$check_dir"
export LEAN_NUM_THREADS=1
ulimit -c 0
ulimit -t 27
lean_bin=/home/ymkad/.elan/toolchains/leanprover--lean4---v4.33.1/bin/lean
cd "$check_dir"
sha256sum Scientific/Inference/SharedRegisterInvariant.lean Scientific/Inference/ReverseHierarchyRegisterArithmetic.lean
"$lean_bin" -j1 -M 768 -DwarningAsError=true -o Scientific/Inference/SharedRegisterInvariant.olean Scientific/Inference/SharedRegisterInvariant.lean
"$lean_bin" -j1 -M 768 -DwarningAsError=true -o Scientific/Inference/ReverseHierarchyRegisterArithmetic.olean Scientific/Inference/ReverseHierarchyRegisterArithmetic.lean