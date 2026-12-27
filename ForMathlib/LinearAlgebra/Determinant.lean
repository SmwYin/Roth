/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import Mathlib.Algebra.Module.Torsion.Free
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Nondegenerate
import Mathlib.LinearAlgebra.Matrix.ToLin

/-!
# Determinants of families of linear maps

A family `D` of linear maps with values in a commutative algebra defines an alternating
map on tuples of vectors. This covers both univariate and multivariate Wronskians.
The update lemmas describe column operations. The vanishing criteria apply even when
the target has zero divisors.
-/

@[expose] public section

namespace AlternatingMap

variable {R M N ι : Type*} [Semiring R] [AddCommMonoid M] [Module R M]
    [AddCommMonoid N] [Module R N] [DecidableEq ι]

/-- Replacing one entry by a linear combination of the others gives zero. -/
theorem map_update_eq_zero_of_mem_span (F : M [⋀^ι]→ₗ[R] N) (v : ι → M)
    {j : ι} {x : M} (hx : x ∈ Submodule.span R (v '' {j}ᶜ)) :
    F (Function.update v j x) = 0 := by
  have h : Submodule.span R (v '' {j}ᶜ) ≤
      LinearMap.ker (F.toMultilinearMap.toLinearMap v j) := by
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨i, hi, rfl⟩
    exact F.map_update_self v (show i ≠ j from hi).symm
  exact h hx

/-- Adding a linear combination of the other entries leaves an alternating map unchanged. -/
theorem map_update_add_of_mem_span (F : M [⋀^ι]→ₗ[R] N) (v : ι → M)
    {j : ι} {x : M} (hx : x ∈ Submodule.span R (v '' {j}ᶜ)) :
    F (Function.update v j (v j + x)) = F v := by
  rw [F.map_update_add, map_update_eq_zero_of_mem_span F v hx, add_zero, Function.update_eq_self]

end AlternatingMap

/-- A non-zero-divisor remains a non-zero-divisor in a torsion-free algebra. -/
theorem algebraMap_mem_nonZeroDivisors_of_isTorsionFree {R A : Type*} [CommRing R]
    [CommSemiring A] [Algebra R A] [Module.IsTorsionFree R A] {r : R}
    (hr : r ∈ nonZeroDivisors R) : algebraMap R A r ∈ nonZeroDivisors A :=
  mem_nonZeroDivisors_iff_left.mpr fun p hp ↦
    (isRegular_iff_mem_nonZeroDivisors.mpr hr).smul_eq_zero_iff_right.mp
      ((Algebra.smul_def _ p).trans hp)

namespace Matrix

variable {R A M ι : Type*} [CommSemiring R] [CommRing A] [Algebra R A]
    [AddCommMonoid M] [Module R M] [Fintype ι] [DecidableEq ι]

/-- The alternating map sending vectors `v j` to the determinant of the matrix `D i (v j)`. -/
noncomputable def detAlternating (D : ι → M →ₗ[R] A) : M [⋀^ι]→ₗ[R] A :=
  let d := Matrix.detRowAlternating (R := A) (n := ι)
  let e : (ι → A) [⋀^ι]→ₗ[R] A :=
    { d.toMultilinearMap.restrictScalars R with map_eq_zero_of_eq' := d.map_eq_zero_of_eq' }
  e.compLinearMap (LinearMap.pi D)

theorem detAlternating_apply (D : ι → M →ₗ[R] A) (f : ι → M) :
    detAlternating D f = (Matrix.of fun i j ↦ D i (f j)).det :=
  Matrix.det_transpose (Matrix.of fun i j ↦ D i (f j))

/-- A regular determinant implies independence, by injectivity of matrix multiplication. -/
theorem det_notMem_nonZeroDivisors_of_not_linearIndependent [FaithfulSMul R A]
    (D : ι → M →ₗ[R] A) {v : ι → M} (h : ¬ LinearIndependent R v) :
    (of fun i j ↦ D i (v j)).det ∉ nonZeroDivisors A :=
  fun hd ↦ h (LinearIndependent.of_comp (LinearMap.pi D)
    ((mulVec_injective_iff.mp (mulVec_injective_of_det_mem_nonZeroDivisors
      (M := of fun i j ↦ D i (v j)) hd)).restrict_scalars' R))

/-- A relation with a regular coefficient in the target forces the determinant to vanish. -/
theorem det_eq_zero_of_linear_relation (D : ι → M →ₗ[R] A) {v : ι → M} {c : ι → R}
    (h : ∑ i, c i • v i = 0) {i : ι} (hi : algebraMap R A (c i) ∈ nonZeroDivisors A) :
    (of fun i j ↦ D i (v j)).det = 0 := by
  refine det_eq_zero_of_mulVec_eq_zero_of_mem_nonZeroDivisors
    (v := algebraMap R A ∘ c) ?_ (i := i) hi
  ext j : 1
  simpa only [mulVec, dotProduct, of_apply, Function.comp_apply, map_sum, map_smul, map_zero,
    Pi.zero_apply, Algebra.smul_def, mul_comm] using congrArg (D j) h

/-- For semiring scalars, regular differences of distinct scalar images suffice for
linear dependence to force vanishing. -/
theorem det_eq_zero_of_regular_scalar_differences
    (hreg : ∀ r s : R, r ≠ s → algebraMap R A r - algebraMap R A s ∈ nonZeroDivisors A)
    (D : ι → M →ₗ[R] A) {v : ι → M} (h : ¬ LinearIndependent R v) :
    (Matrix.of fun i j ↦ D i (v j)).det = 0 := by
  obtain ⟨f, g, he, hne⟩ := Function.not_injective_iff.mp
    (linearIndependent_iff_injective_fintypeLinearCombination.not.mp h)
  obtain ⟨k, hk⟩ := Function.ne_iff.mp hne
  refine det_eq_zero_of_mulVec_eq_zero_of_mem_nonZeroDivisors
    (v := (algebraMap R A ∘ f) - (algebraMap R A ∘ g)) ?_ (i := k) (hreg _ _ hk)
  rw [mulVec_sub, sub_eq_zero]
  ext i
  simpa only [Fintype.linearCombination_apply, map_sum, map_smul, Algebra.smul_def,
    mulVec, dotProduct, of_apply, Function.comp_apply, mul_comm] using congrArg (D i) he

end Matrix
