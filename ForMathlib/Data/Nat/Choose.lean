/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import Mathlib.Data.Nat.Choose.Vandermonde

/-!
# A product bound for binomial coefficients

The summand prescribed by one choice of counts is bounded by the full Vandermonde sum.
-/

@[expose] public section

/-- Choosing prescribed numbers from separate blocks gives at most as many choices as
choosing their sum from the union. -/
theorem Finset.prod_choose_le_choose_sum {ι : Type*} (s : Finset ι) (k d : ι → ℕ) :
    (∏ i ∈ s, (k i).choose (d i)) ≤ (∑ i ∈ s, k i).choose (∑ i ∈ s, d i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert x s hx ih =>
    rw [Finset.prod_insert hx, Finset.sum_insert hx, Finset.sum_insert hx]
    refine (Nat.mul_le_mul_left _ ih).trans ?_
    rw [Nat.add_choose_eq]
    exact Finset.single_le_sum
      (f := fun p : ℕ × ℕ ↦ (k x).choose p.1 * (∑ i ∈ s, k i).choose p.2)
      (fun _ _ ↦ Nat.zero_le _)
      (show (d x, ∑ i ∈ s, d i) ∈ Finset.antidiagonal _ from Finset.mem_antidiagonal.2 rfl)
