/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import Mathlib.Data.Finsupp.Weight
public import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Choose.Bounds
import ForMathlib.Data.Nat.Choose

/-!
# Multi-index binomial coefficients

`k.choose d` counts the ways to choose `d i` elements from each of the disjoint blocks of size
`k i`. Only the support of `d` contributes to the product, so the index type can be infinite.
-/

@[expose] public section

namespace Finsupp

variable {σ : Type*}

/-- The multi-index binomial coefficient, with the upper index first as in `Nat.choose`. -/
def choose (k d : σ →₀ ℕ) : ℕ := d.prod fun i ↦ (k i).choose

/-- The coefficient vanishes exactly when some coordinate of `d` exceeds that of `k`. -/
theorem choose_eq_zero_iff (k d : σ →₀ ℕ) : k.choose d = 0 ↔ ¬d ≤ k := by
  simp [choose, prod_eq_zero_iff, Nat.choose_eq_zero_iff, le_iff]

/-- There is one way to choose no elements. -/
@[simp]
theorem choose_zero_right (k : σ →₀ ℕ) : k.choose 0 = 1 := by
  simp [choose]

/-- A lower index supported at one coordinate gives an ordinary binomial coefficient. -/
@[simp]
theorem choose_single_right (k : σ →₀ ℕ) (i : σ) (n : ℕ) :
    k.choose (single i n) = (k i).choose n := by
  simp [choose]

/-- Enlarge the product to any finite set containing the support of the lower index. -/
theorem choose_eq_prod_of_support_subset (k d : σ →₀ ℕ) {s : Finset σ} (h : d.support ⊆ s) :
    k.choose d = ∏ i ∈ s, (k i).choose (d i) :=
  d.prod_of_support_subset h _ fun _ _ ↦ Nat.choose_zero_right _

/-- Split off the factor at `i`, allowing a nonzero residual entry `k i`. -/
theorem choose_single_add_left {i : σ} {n : ℕ} {k : σ →₀ ℕ} (d : σ →₀ ℕ) :
    (single i n + k).choose d = (n + k i).choose (d i) * k.choose (d.erase i) := by
  classical
  rw [choose, ← mul_prod_erase' d i _ (by simp), choose]
  congr 1
  · simp
  · refine prod_congr fun j hj ↦ ?_
    rw [support_erase] at hj
    simp [single_eq_of_ne (Finset.ne_of_mem_erase hj)]

/-- Pascal's rule in one coordinate of the upper index. -/
theorem choose_add_single_left (k d : σ →₀ ℕ) (i : σ) :
    (k + single i 1).choose d =
      k.choose d + if d i = 0 then 0 else k.choose (d - single i 1) := by
  have he : (d - single i 1).erase i = d.erase i := by
    ext j
    by_cases h : j = i <;> simp [h]
  rw [← single_add_erase i k, add_right_comm, ← single_add]
  simp only [choose_single_add_left, erase_same, add_zero, he]
  cases hd : d i with
  | zero => simp [hd]
  | succ n => simp [hd, Nat.choose_succ_succ', ← add_mul, add_comm ((k i).choose n)]

/-- Choosing `e` and then `d` from the remainder amounts to choosing their union
and then distinguishing the elements of `d`. This extends `Nat.choose_mul`. -/
theorem choose_tsub_mul_choose (k d e : σ →₀ ℕ) :
    (k - e).choose d * k.choose e = (d + e).choose d * k.choose (d + e) := by
  classical
  have hd : d.support ⊆ d.support ∪ e.support := Finset.subset_union_left
  rw [choose_eq_prod_of_support_subset _ _ hd,
    choose_eq_prod_of_support_subset _ _ Finset.subset_union_right,
    choose_eq_prod_of_support_subset _ _ hd, choose_eq_prod_of_support_subset _ _ support_add,
    ← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
  exact Finset.prod_congr rfl fun i _ ↦ by
    simpa [mul_comm, ← Nat.choose_symm_add (a := d i) (b := e i)] using
      (Nat.choose_mul (n := k i) (k := d i + e i) (s := e i)
        (Nat.le_add_left (e i) (d i))).symm

/-- Forgetting the prescribed number of choices in each block gives an upper bound. -/
theorem choose_le_choose_degree (k d : σ →₀ ℕ) :
    k.choose d ≤ k.degree.choose d.degree :=
  (Finset.prod_choose_le_choose_sum d.support k d).trans <|
    Nat.choose_le_choose _ <|
      Finset.sum_le_sum_of_ne_zero fun _ _ hj ↦ mem_support_iff.2 hj

/-- The multi-index binomial coefficient is bounded by the number of all subsets. -/
theorem choose_le_two_pow (k d : σ →₀ ℕ) : k.choose d ≤ 2 ^ k.degree :=
  (k.choose_le_choose_degree d).trans (Nat.choose_le_two_pow _ _)

end Finsupp
