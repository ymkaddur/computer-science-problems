# CSP-0003 coordinate-root quotient programme

This programme studies the deterministic rank-two generic matrix-completion oracle through the exact coordinate-root interpolation model.

The current G4 E result is the arbitrary-overlap three-exception formula in [`three_exception_affine_correction.md`](three_exception_affine_correction.md), with a full working manuscript in [`../../papers/three_exception_affine_correction/`](../../papers/three_exception_affine_correction/).

The result gives an exact affine-circuit representation of the coupled quotient rank, then absorbs the affine-motion correction into a second two-anchor-pair rank `r_Delta`, obtaining `dim(S_A intersect S_B)=r_A+r_B-r_Delta`. It also gives an `h=7` sparse repeated-coordinate rank-drop example, so the generic `(1,2)`-sparsity oracle cannot be applied directly to `r_G` or `r_Delta`. Neither repeated-coordinate rank has a deterministic polynomial-bit algorithm in this work. Four or more exceptional groups retain the exact generic-scalar/matroid-intersection reduction, with the exceptional quotient basis-formation oracle open.
