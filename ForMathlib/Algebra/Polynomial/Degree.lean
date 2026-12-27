/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import Mathlib.Algebra.Polynomial.BigOperators

/-!
# Polynomial degree bounds for products and elimination

Compute coefficients at the sum of individual degree bounds, then characterize when
subtracting a multiple of one polynomial from another lowers the sum of degrees.
-/

@[expose] public section

open scoped Polynomial

namespace Polynomial

/-- For an ordered product of polynomials, the coefficient at the sum of individual degree
bounds is the ordered product of the coefficients at those bounds. The coefficients need
not commute. -/
theorem coeff_list_prod_of_natDegree_le' {R ι : Type*} [Semiring R] (l : List ι)
    (f : ι → R[X]) (n : ι → ℕ) (h : ∀ i ∈ l, (f i).natDegree ≤ n i) :
    (l.map f).prod.coeff (l.map n).sum = (l.map fun i ↦ (f i).coeff (n i)).prod := by
  induction l with
  | nil => simp
  | cons i l ih =>
    simp only [List.mem_cons, forall_eq_or_imp] at h
    have hdeg : (l.map f).prod.natDegree ≤ (l.map n).sum := by
      refine (natDegree_list_prod_le _).trans ?_
      rw [List.map_map]
      exact List.sum_le_sum h.2
    simp only [List.map_cons, List.prod_cons, List.sum_cons]
    rw [coeff_mul_add_eq_of_natDegree_le h.1 hdeg, ih h.2]

/-- For a multiset of indices, the coefficient at the sum of individual degree bounds is
the product of the corresponding coefficients, counting each index with its multiplicity. -/
theorem coeff_multiset_prod_of_natDegree_le' {R ι : Type*} [CommSemiring R] (t : Multiset ι)
    (f : ι → R[X]) (n : ι → ℕ) (h : ∀ i ∈ t, (f i).natDegree ≤ n i) :
    (t.map f).prod.coeff (t.map n).sum = (t.map fun i ↦ (f i).coeff (n i)).prod := by
  induction t using Quotient.inductionOn
  simpa using coeff_list_prod_of_natDegree_le' _ f n h

/-- The coefficient of `∏ i ∈ s, f i` in degree `∑ i ∈ s, n i` is `∏ i ∈ s, (f i).coeff (n i)`
when each `f i` has degree at most `n i`. `Polynomial.coeff_prod_of_natDegree_le` is the case of a
constant bound. -/
theorem coeff_prod_of_natDegree_le' {R ι : Type*} [CommSemiring R] (s : Finset ι) (f : ι → R[X])
    (n : ι → ℕ) (h : ∀ i ∈ s, (f i).natDegree ≤ n i) :
    (∏ i ∈ s, f i).coeff (∑ i ∈ s, n i) = ∏ i ∈ s, (f i).coeff (n i) :=
  coeff_multiset_prod_of_natDegree_le' s.val f n h

section Ring

variable {R ι : Type*} [Ring R] [Fintype ι] [DecidableEq ι]

/-- For equal degrees, cancellation lowers the natural degree exactly when the original
degree is positive and the leading terms cancel. -/
theorem natDegree_sub_C_mul_lt_iff {p q : R[X]} (c : R)
    (hd : p.natDegree = q.natDegree) :
    (q - C c * p).natDegree < q.natDegree ↔
      0 < q.natDegree ∧ q.leadingCoeff = c * p.leadingCoeff := by
  have hc : (q - C c * p).coeff q.natDegree = 0 ↔ q.leadingCoeff = c * p.leadingCoeff := by
    rw [coeff_sub, coeff_C_mul, sub_eq_zero, leadingCoeff, leadingCoeff, hd]
  refine ⟨fun h ↦ ⟨(Nat.zero_le _).trans_lt h,
    hc.mp (coeff_eq_zero_of_natDegree_lt h)⟩, ?_⟩
  rintro ⟨hpos, h⟩
  have hle := (natDegree_sub_le q (C c * p)).trans (max_le le_rfl
    ((natDegree_C_mul_le c p).trans hd.le))
  refine hle.lt_of_ne fun he ↦ ?_
  have hz : q - C c * p = 0 := leadingCoeff_eq_zero.mp (by
    rw [leadingCoeff, he]
    exact hc.mpr h)
  exact hpos.ne (by simpa [hz] using he)

/-- The change in the degree sum is determined by the one column being updated. -/
theorem sum_natDegree_update_lt_iff {φ : ι → R[X]} {i j : ι} (c : R)
    (hd : (φ i).natDegree = (φ j).natDegree) :
    (∑ k, (Function.update φ j (φ j - C c * φ i) k).natDegree) < ∑ k, (φ k).natDegree ↔
      0 < (φ j).natDegree ∧ (φ j).leadingCoeff = c * (φ i).leadingCoeff := by
  rw [← natDegree_sub_C_mul_lt_iff c hd]
  rw [← Finset.sum_erase_add _ _ (Finset.mem_univ j),
      ← Finset.sum_erase_add _ (fun k ↦ (φ k).natDegree) (Finset.mem_univ j)]
  rw [Finset.sum_congr (s₂ := Finset.univ.erase j) (g := fun k ↦ (φ k).natDegree)
    rfl (fun k hk ↦ by rw [Function.update_of_ne (Finset.mem_erase.mp hk).1]),
    Function.update_self, add_lt_add_iff_left]

end Ring

section DivisionRing

variable {K : Type*} [DivisionRing K]

/-- Cancelling a leading term strictly lowers the sum of the degrees whenever the new
polynomial is nonzero. -/
theorem sum_natDegree_update_lt {ι : Type*} [Fintype ι] [DecidableEq ι] {φ : ι → K[X]} {ν ν' : ι}
    (hp : φ ν ≠ 0) (hne : φ ν' - C ((φ ν').leadingCoeff / (φ ν).leadingCoeff) * φ ν ≠ 0)
    (hdeg : (φ ν).natDegree = (φ ν').natDegree) : ∑ ρ, (Function.update φ ν'
      (φ ν' - C ((φ ν').leadingCoeff / (φ ν).leadingCoeff) * φ ν) ρ).natDegree
      < ∑ ρ, (φ ρ).natDegree := by
  have htop := div_mul_cancel₀ (φ ν').leadingCoeff (leadingCoeff_ne_zero.mpr hp)
  refine (sum_natDegree_update_lt_iff _ hdeg).mpr ⟨Nat.pos_of_ne_zero fun hz ↦ hne ?_, htop.symm⟩
  have hp' := eq_C_of_natDegree_eq_zero (hdeg.trans hz)
  have hq' := eq_C_of_natDegree_eq_zero hz
  apply sub_eq_zero.mpr
  simp only [leadingCoeff, hdeg, hz] at htop ⊢
  rw [show φ ν = C ((φ ν).coeff 0) from hp', ← map_mul, coeff_C_zero, htop]
  exact hq'

end DivisionRing

end Polynomial
