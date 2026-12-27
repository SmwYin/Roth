/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/

import ForMathlib.RingTheory.Polynomial.Wronskian

/-!
# Univariate Wronskians

The family determinant is now `Polynomial.hasseWronskian`. The names below preserve the
original `Roth` interface while distinguishing it from the binary `Polynomial.wronskian`.
-/

namespace Roth

export Matrix (det_choose_eq)
export Polynomial (sum_natDegree_update_lt)

noncomputable abbrev wronskian {R : Type*} [CommRing R] {l : ℕ} (φ : Fin l → Polynomial R) :=
  Polynomial.hasseWronskian φ

alias coeff_wronskian_sum_natDegree_sub := Polynomial.coeff_hasseWronskian_sum_natDegree_sub
alias wronskian_update_sub_smul := Polynomial.hasseWronskian_update_sub_smul
alias wronskian_ne_zero_of_natDegree_injective :=
  Polynomial.hasseWronskian_ne_zero_of_natDegree_injective

theorem wronskian_ne_zero_of_linearIndependent {K : Type*} [CommRing K] [IsDomain K] [CharZero K]
    {l : ℕ} {φ : Fin l → Polynomial K} (h : LinearIndependent K φ) : wronskian φ ≠ 0 :=
  Polynomial.hasseWronskian_ne_zero_of_linearIndependent h

theorem linearIndependent_update_sub_smul {K V ι : Type*} [Ring K] [AddCommGroup V] [Module K V]
    [DecidableEq ι] {φ : ι → V} {ν ν' : ι} (h : ν ≠ ν') (c : K) (hφ : LinearIndependent K φ) :
    LinearIndependent K (Function.update φ ν' (φ ν' - c • φ ν)) := by
  convert (linearIndependent_add_smul_iff (v := φ) (c := Pi.single ν' (-c)) (i := ν)
    (by simp [h])).2 hφ using 1
  simp +contextual [Function.update_eq_iff, sub_eq_add_neg]

end Roth
