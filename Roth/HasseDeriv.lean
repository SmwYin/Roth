/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/

import ForMathlib.Algebra.MvPolynomial.HasseDeriv

/-!
# Multivariate Hasse derivatives

This module preserves the original import path for the multivariate Hasse derivative API.
-/

namespace MvPolynomial

variable {σ R : Type*} [CommSemiring R]

theorem hasseCoeff_eq_prod [Fintype σ] (d k : σ →₀ ℕ) : k.choose d = ∏ j, (k j).choose (d j) :=
  k.choose_eq_prod_of_support_subset d (Finset.subset_univ _)

theorem hasseCoeff_single_add {i : σ} {n : ℕ} {k' : σ →₀ ℕ} (hi : k' i = 0) (d : σ →₀ ℕ) :
    (Finsupp.single i n + k').choose d = n.choose (d i) * k'.choose (d.erase i) := by
  rw [Finsupp.choose_single_add_left, hi, add_zero]

theorem hasseCoeff_mul_hasseCoeff (f d e : σ →₀ ℕ) :
    (f + d).choose d * (f + d + e).choose e =
      (d + e).choose d * (f + (d + e)).choose (d + e) := by
  rw [← add_assoc]
  simpa only [add_tsub_cancel_right] using (f + d + e).choose_tsub_mul_choose d e

theorem hasseDeriv_zero_apply (P : MvPolynomial σ R) : hasseDeriv 0 P = P := by simp

end MvPolynomial
