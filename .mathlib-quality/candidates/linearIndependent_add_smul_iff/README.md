# Generalize `linearIndependent_add_smul_iff` to additively cancellative semirings

The standalone Lean file moved to [XYin.ForMathlib.LinearAlgebra.LinearIndependent.AddSmul](../../../../XYin/XYin/ForMathlib/LinearAlgebra/LinearIndependent/AddSmul.lean).
Roth keeps the proposed mathlib patch and these review notes. Its build is independent of XYin.

The [patch](mathlib.patch) moves the existing theorem into the semiring section of
[`Mathlib/LinearAlgebra/LinearIndependent/Defs.lean`](https://github.com/leanprover-community/mathlib4/blob/5ed2965256430c3649e86755f9576b54eca72435/Mathlib/LinearAlgebra/LinearIndependent/Defs.lean#L751-L754).
It keeps the name and conclusion, with no new imports. The assumptions become
`[Semiring R] [IsCancelAdd R] [AddCommMonoid M] [Module R M]`.
The [standalone proof](../../../../XYin/XYin/ForMathlib/LinearAlgebra/LinearIndependent/AddSmul.lean#L31) uses the namespace
`LinearIndependentCandidate` to coexist with the pinned theorem.

## Proof and sharpness

Fix `i` with `c i = 0`. Put `w j = v j + c j • v i` and write `L` for linear combination.
Then `L w x = L v x + (L c x) • v i`. Adding any coefficient at `i` leaves `L c x` unchanged.
To recover independence of `v` from that of `w`, take `L v x = L v y`. Add `L c y` at index `i` of `x` and
`L c x` at index `i` of `y`. The resulting combinations of `w` agree. Injectivity for `w`
equates the modified coefficient vectors. Applying `L c` makes the added terms equal,
so cancellation in the coefficients finishes the proof.

The [two-coordinate check](../../../../XYin/XYin/ForMathlib/LinearAlgebra/LinearIndependent/AddSmul.lean#L95) shows why the scalar hypothesis is sharp.
The standard pair in `R × R` is independent over any semiring. After adding the first
vector to the second, its coefficient map is `(a, b) ↦ (a + b, b)`. Injectivity of
this map is equivalent to `IsCancelAdd R`. Over the naturals it is injective and misses
`(0, 1)`, so a proof using an inverse linear map would require a stronger hypothesis.

## Verification

The patch was prepared against mathlib `5ed2965256430c3649e86755f9576b54eca72435`
with Lean `v4.34.0`. It also applies to XYin's mathlib `v4.35.0`.
Run these checks from the Roth root with the repositories in sibling directories.

```sh
candidate="$PWD/.mathlib-quality/candidates/linearIndependent_add_smul_iff"
git -C .lake/packages/mathlib apply --check "$candidate/mathlib.patch"
(cd ../XYin && lake build XYin.ForMathlib.LinearAlgebra.LinearIndependent.AddSmul)
```

The patched source compiled in a temporary copy. The natural-scalar and ring subtraction
examples also passed against the replacement theorem. The independent proof, standard
pair and cancellation equivalence use only the standard Lean axioms.

For submission, recheck the patch against the target mathlib revision and build the
downstream use in [`Mathlib.RingTheory.LocalRing.Module`](https://github.com/leanprover-community/mathlib4/blob/5ed2965256430c3649e86755f9576b54eca72435/Mathlib/RingTheory/LocalRing/Module.lean#L279).
The local checks covered the changed module and examples. The full mathlib build is pending.
