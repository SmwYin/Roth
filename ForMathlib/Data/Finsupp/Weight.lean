/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import Mathlib.Data.Finsupp.Weight
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.List.Indexes
import Mathlib.Data.Nat.Digits.Lemmas

/-!
# Positional weights on finitely supported functions

`Finsupp.injOn_weight_pow` gives uniqueness of base-`k` expansions with digits at distinct
natural positions. The proof uses `Finsupp.mapDomain` to fill gaps with zeros and
`Nat.ofDigits_inj_of_len_eq` to compare two expansions of the same length.
-/

@[expose] public section

namespace Finsupp

private theorem injOn_weight_nat_pow {k : ℕ} (hk : 1 < k) :
    Set.InjOn (weight (fun j : ℕ ↦ k ^ j) : (ℕ →₀ ℕ) →+ ℕ) {d | ∀ j, d j < k} := by
  intro a ha b hb he
  ext i
  obtain ⟨n, hs⟩ := Finset.exists_nat_subset_range (insert i (a.support ∪ b.support))
  simp only [Finset.insert_subset_iff, Finset.mem_range, Finset.union_subset_iff] at hs
  obtain ⟨hi, ha', hb'⟩ := hs
  have hsum (d : ℕ →₀ ℕ) (hd : d.support ⊆ Finset.range n) :
      Nat.ofDigits k (List.ofFn fun i : Fin n ↦ d i) = weight (fun j ↦ k ^ j) d := by
    rw [weight_apply, sum_of_support_subset _ hd _ (by simp), ← Fin.sum_univ_eq_sum_range]
    simp [Nat.ofDigits_eq_sum_mapIdx, List.mapIdx_eq_ofFn, Fin.sum_ofFn]
  have h := List.ofFn_injective (Nat.ofDigits_inj_of_len_eq hk (by simp)
    (List.forall_mem_ofFn_iff.2 fun i ↦ ha i)
    (List.forall_mem_ofFn_iff.2 fun i ↦ hb i)
    ((hsum a ha').trans (he.trans (hsum b hb').symm)))
  exact congrFun h ⟨i, hi⟩

/-- Weighting digits by powers of `k` at distinct positions is injective on finitely supported
functions with values less than `k`. This also holds for bases zero and one. -/
theorem injOn_weight_pow {σ : Type*} {e : σ → ℕ} (he : Function.Injective e) {k : ℕ} :
    Set.InjOn (weight (fun i ↦ k ^ e i) : (σ →₀ ℕ) →+ ℕ) {d | ∀ j, d j < k} := by
  intro a ha b hb h
  rcases le_or_gt k 1 with hk | hk
  · exact Finsupp.ext fun j ↦ (Nat.lt_one_iff.mp ((ha j).trans_le hk)).trans
      (Nat.lt_one_iff.mp ((hb j).trans_le hk)).symm
  have hlt (d : σ →₀ ℕ) (hd : ∀ i, d i < k) (j : ℕ) : d.mapDomain e j < k := by
    by_cases hj : j ∈ Set.range e
    · obtain ⟨i, rfl⟩ := hj
      rw [mapDomain_apply_of_injective he]
      exact hd i
    · rw [mapDomain_of_notMem_range _ _ hj]
      exact Nat.zero_lt_of_lt hk
  apply mapDomain_injective he
  refine injOn_weight_nat_pow hk (hlt a ha) (hlt b hb) ?_
  simpa [weight_apply, sum_mapDomain_index_inj he] using h

/-- A single weight separates any finite set of exponents, even over infinitely many variables. -/
theorem exists_injOn_weight {σ : Type*} (s : Finset (σ →₀ ℕ)) :
    ∃ w : σ → ℕ, Set.InjOn (weight w) (s : Set (σ →₀ ℕ)) := by
  classical
  let u := s.biUnion support
  let k := s.sup degree + 1
  let e := Fintype.equivFin u
  let w : σ → ℕ := fun i ↦ if hi : i ∈ u then k ^ (e ⟨i, hi⟩ : ℕ) else 0
  have hu {d : σ →₀ ℕ} (hd : d ∈ s) : ∀ i ∈ d.support, i ∈ u :=
    fun i hi ↦ Finset.mem_biUnion.mpr ⟨d, hd, hi⟩
  have hdigit {d : σ →₀ ℕ} (hd : d ∈ s) (i : u) : d i < k :=
    Nat.lt_succ_of_le ((le_degree _ _).trans (Finset.le_sup (f := degree) hd))
  have hw {d : σ →₀ ℕ} (hd : d ∈ s) :
      weight (fun i : u ↦ k ^ (e i : ℕ)) (d.subtypeDomain (· ∈ u)) = weight w d := by
    simpa [w, weight_apply] using
      (sum_subtypeDomain_index (h := fun i (n : ℕ) ↦ n • w i) (hu hd))
  refine ⟨w, fun _ ha _ hb he ↦ (subtypeDomain_eq_iff (hu ha) (hu hb)).mp ?_⟩
  apply injOn_weight_pow (Fin.val_injective.comp e.injective) (k := k)
  · exact hdigit ha
  · exact hdigit hb
  · exact (hw ha).trans (he.trans (hw hb).symm)

end Finsupp
