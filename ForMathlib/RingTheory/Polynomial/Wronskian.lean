/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import Mathlib.Algebra.Polynomial.HasseDeriv
public import ForMathlib.Algebra.Polynomial.Degree
public import ForMathlib.LinearAlgebra.Determinant
public import ForMathlib.LinearAlgebra.Vandermonde
public import Mathlib.RingTheory.Polynomial.Wronskian
import Mathlib.Algebra.CharP.Algebra
import Mathlib.RingTheory.Localization.Module

/-!
# Hasse Wronskians of polynomials

The Hasse Wronskian of a family of polynomials is the determinant whose row of index
`i` consists of their `i`-th Hasse derivatives. It agrees with `Polynomial.wronskian` for
a pair of polynomials. In characteristic zero, this normalization divides the classical
Wronskian by the product of the factorials of the row indices.

In characteristic `p`, the criterion holds when all degrees are less than `p`. More generally
`Polynomial.hasseWronskian_eq_zero_iff_of_natDegree_lt` needs injectivity of the natural-number
cast only below a common strict degree bound.

Over a domain of characteristic zero, `Polynomial.hasseWronskian_eq_zero_iff` characterizes
linear dependence. To prove nonvanishing, we use elementary column operations to reduce to
polynomials of distinct degrees. The top coefficient then reduces to a Vandermonde determinant.
-/

@[expose] public section

open scoped Polynomial

/-- Subtracting a multiple of one vector from another preserves linear independence. -/
private theorem linearIndependent_update_sub_smul_iff {R V ι : Type*}
    [Ring R] [AddCommGroup V] [Module R V] [DecidableEq ι]
    {φ : ι → V} {i j : ι} (h : i ≠ j) (c : R) :
    LinearIndependent R (Function.update φ j (φ j - c • φ i)) ↔ LinearIndependent R φ := by
  convert linearIndependent_add_smul_iff (v := φ) (c := Pi.single j (-c)) (i := i)
    (by simp [h]) using 2
  simp +contextual [Function.update_eq_iff, sub_eq_add_neg]

namespace Polynomial

variable {l : ℕ}

section CommRing

variable {R : Type*} [CommRing R]

/-- The determinant of the Hasse derivatives of a family of polynomials, with derivative
orders indexing the rows and polynomials indexing the columns. -/
noncomputable def hasseWronskian (φ : Fin l → R[X]) : R[X] :=
  (Matrix.of fun μ ν : Fin l ↦ hasseDeriv μ (φ ν)).det

/-- The Hasse Wronskian as an alternating map on the polynomial family. -/
noncomputable def hasseWronskianAlternating (R : Type*) [CommRing R] (l : ℕ) :
    R[X] [⋀^Fin l]→ₗ[R] R[X] :=
  Matrix.detAlternating fun i : Fin l ↦ hasseDeriv (R := R) i

theorem hasseWronskianAlternating_apply (φ : Fin l → R[X]) :
    hasseWronskianAlternating R l φ = hasseWronskian φ :=
  Matrix.detAlternating_apply (fun i : Fin l ↦ hasseDeriv (R := R) i) φ

/-- Multiplication by row factorials gives the ordinary Wronskian in every characteristic. -/
theorem det_iterate_derivative (φ : Fin l → R[X]) :
    (Matrix.of fun μ ν : Fin l ↦ derivative^[μ.val] (φ ν)).det =
      (∏ μ : Fin l, (μ.val.factorial : R[X])) * hasseWronskian φ := by
  rw [hasseWronskian, ← Matrix.det_mul_column]
  congr 1
  ext i j : 1
  simpa [nsmul_eq_mul] using
    (congrFun (factorial_smul_hasseDeriv (R := R) i.val) (φ j)).symm

@[simp]
theorem hasseWronskian_fin_zero (φ : Fin 0 → R[X]) : hasseWronskian φ = 1 :=
  Matrix.det_isEmpty

@[simp]
theorem hasseWronskian_fin_one (φ : Fin 1 → R[X]) : hasseWronskian φ = φ 0 := by
  simp [hasseWronskian]

@[simp]
theorem wronskian_map {S : Type*} [CommRing S] (a b : R[X]) (f : R →+* S) :
    wronskian (a.map f) (b.map f) = (wronskian a b).map f := by
  simp [wronskian]

/-- The Hasse Wronskian of two polynomials agrees with their ordinary Wronskian. -/
@[simp]
theorem hasseWronskian_fin_two (φ : Fin 2 → R[X]) :
    hasseWronskian φ = wronskian (φ 0) (φ 1) := by
  simp [hasseWronskian, Matrix.det_fin_two, wronskian, mul_comm]

/-- The Hasse Wronskian commutes with change of coefficients. -/
@[simp]
theorem hasseWronskian_map {S : Type*} [CommRing S] (f : R →+* S) (φ : Fin l → R[X]) :
    hasseWronskian (fun i ↦ (φ i).map f) = (hasseWronskian φ).map f := by
  simp only [hasseWronskian, hasseDeriv_map]
  exact ((mapRingHom f).map_det _).symm

section

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Extract the coefficient at the sum of column degree bounds less the sum of row
orders. Orders and bounds may repeat, and the subtraction truncates at zero. -/
theorem coeff_det_hasseDeriv_of_natDegree_le (φ : ι → R[X]) (k n : ι → ℕ)
    (hn : ∀ i, (φ i).natDegree ≤ n i) :
    (Matrix.of fun i j ↦ hasseDeriv (k i) (φ j)).det.coeff ((∑ i, n i) - ∑ i, k i) =
      (∏ j, (φ j).coeff (n j)) * (Matrix.of fun i j ↦ ((n j).choose (k i) : R)).det := by
  have key (σ : Equiv.Perm ι) : (∏ i, hasseDeriv (k (σ i)) (φ i)).coeff
      ((∑ i, n i) - ∑ i, k i) =
      ∏ i, ((n i).choose (k (σ i)) : R) * (φ i).coeff (n i) := by
    by_cases h : ∀ i, k (σ i) ≤ n i
    · rw [← Equiv.sum_comp σ k, ← Finset.sum_tsub_distrib _ fun i _ ↦ h i,
        coeff_prod_of_natDegree_le' _ _ _ fun i _ ↦
          (natDegree_hasseDeriv_le _ _).trans (Nat.sub_le_sub_right (hn i) _)]
      refine Finset.prod_congr rfl fun i _ ↦ ?_
      rw [hasseDeriv_coeff, Nat.sub_add_cancel (h i)]
    · push Not at h
      obtain ⟨i, hi⟩ := h
      rw [Finset.prod_eq_zero (Finset.mem_univ i)
        (hasseDeriv_eq_zero_of_lt_natDegree _ _ ((hn i).trans_lt hi)), coeff_zero]
      exact (Finset.prod_eq_zero (Finset.mem_univ i) (by simp [Nat.choose_eq_zero_of_lt hi])).symm
  rw [Matrix.det_apply', Matrix.det_apply', finsetSum_coeff, Finset.mul_sum]
  refine Finset.sum_congr rfl fun σ _ ↦ ?_
  simp [coeff_intCast_mul, key, Finset.prod_mul_distrib, mul_comm, mul_left_comm, mul_assoc]

end

/-- The coefficient in the top possible degree is the product of the leading coefficients
times the binomial determinant of the degrees. The identity also holds for repeated degrees. -/
theorem coeff_hasseWronskian_sum_natDegree_sub (φ : Fin l → R[X]) :
    (hasseWronskian φ).coeff (∑ ν, (φ ν).natDegree - ∑ ν : Fin l, (ν : ℕ)) =
      (∏ ν, (φ ν).leadingCoeff) *
        (Matrix.of fun μ ν : Fin l ↦ ((φ ν).natDegree.choose μ : R)).det :=
  coeff_det_hasseDeriv_of_natDegree_le φ (fun i ↦ (i : ℕ)) (fun i ↦ (φ i).natDegree)
    (fun _ ↦ le_rfl)

/-- The Hasse Wronskian is invariant under elementary column additions. -/
theorem hasseWronskian_update_sub_smul {φ : Fin l → R[X]} {ν ν' : Fin l} (h : ν ≠ ν') (c : R) :
    hasseWronskian (Function.update φ ν' (φ ν' - C c * φ ν)) = hasseWronskian φ := by
  simpa only [hasseWronskianAlternating_apply, neg_smul, smul_eq_C_mul, sub_eq_add_neg] using
    (hasseWronskianAlternating R l).map_update_add_of_mem_span φ (j := ν') <|
      Submodule.smul_mem _ (-c) <| Submodule.subset_span ⟨ν, h, rfl⟩

/-- A dependent family cannot have a regular Hasse Wronskian. -/
theorem hasseWronskian_notMem_nonZeroDivisors {φ : Fin l → R[X]} (h : ¬ LinearIndependent R φ) :
    hasseWronskian φ ∉ nonZeroDivisors R[X] :=
  Matrix.det_notMem_nonZeroDivisors_of_not_linearIndependent
    (A := R[X]) (fun i : Fin l ↦ hasseDeriv i) h

/-- A relation with one regular coefficient forces the Hasse Wronskian to vanish. -/
theorem hasseWronskian_eq_zero_of_regular_relation {φ : Fin l → R[X]} {c : Fin l → R}
    (h : ∑ i, c i • φ i = 0) {i : Fin l} (hi : c i ∈ nonZeroDivisors R) :
    hasseWronskian φ = 0 :=
  Matrix.det_eq_zero_of_linear_relation (A := R[X]) (fun j : Fin l ↦ hasseDeriv j) h
    (algebraMap_mem_nonZeroDivisors_of_isTorsionFree hi)

/-- Linear dependence implies vanishing in arbitrary characteristic. -/
theorem hasseWronskian_eq_zero_of_not_linearIndependent [NoZeroDivisors R] {φ : Fin l → R[X]}
    (h : ¬ LinearIndependent R φ) : hasseWronskian φ = 0 := by
  nontriviality R
  simpa [mem_nonZeroDivisors_iff_ne_zero] using hasseWronskian_notMem_nonZeroDivisors h

end CommRing

/-- Distinct degrees after casting into a domain suffice for nonvanishing. -/
theorem hasseWronskian_ne_zero_of_natDegree_cast_injective
    {R : Type*} [CommRing R] [IsDomain R]
    {φ : Fin l → R[X]} (hφ : ∀ ν, φ ν ≠ 0)
    (hd : Function.Injective fun ν ↦ ((φ ν).natDegree : R)) :
    hasseWronskian φ ≠ 0 := by
  intro h0
  have h := coeff_hasseWronskian_sum_natDegree_sub φ
  rw [h0, coeff_zero, eq_comm, mul_eq_zero] at h
  have hdet := h.resolve_left (Finset.prod_ne_zero_iff.mpr fun i _ ↦
    leadingCoeff_ne_zero.mpr (hφ i))
  have key := Matrix.factorial_mul_det_choose (R := R) fun i ↦ (φ i).natDegree
  rw [hdet, mul_zero] at key
  rw [← Matrix.det_vandermonde (fun i ↦ ((φ i).natDegree : R))] at key
  exact (Matrix.det_vandermonde_ne_zero_iff.mpr hd) key.symm

/-- Nonzero polynomials of pairwise distinct degrees have nonzero Hasse Wronskian
over a domain of characteristic zero. -/
theorem hasseWronskian_ne_zero_of_natDegree_injective {K : Type*} [CommRing K] [IsDomain K]
    [CharZero K] {φ : Fin l → K[X]} (hφ : ∀ ν, φ ν ≠ 0)
    (hd : Function.Injective fun ν ↦ (φ ν).natDegree) : hasseWronskian φ ≠ 0 :=
  hasseWronskian_ne_zero_of_natDegree_cast_injective hφ (Nat.cast_injective.comp hd)

private theorem hasseWronskian_ne_zero_of_linearIndependent_field {B : ℕ} {K : Type*}
    [Field K] {φ : Fin l → K[X]} (hcast : Set.InjOn (Nat.cast : ℕ → K) (Set.Iio B))
    (hd : ∀ i, (φ i).natDegree < B) (h : LinearIndependent K φ) : hasseWronskian φ ≠ 0 := by
  induction hN : ∑ ρ, (φ ρ).natDegree using Nat.strong_induction_on generalizing φ with | _ N ih =>
    by_cases hinj : Function.Injective fun ν ↦ (φ ν).natDegree
    · exact hasseWronskian_ne_zero_of_natDegree_cast_injective h.ne_zero fun i j he ↦
        hinj (hcast (hd i) (hd j) he)
    obtain ⟨ν, ν', hdeg, hne⟩ := Function.not_injective_iff.1 hinj
    rw [← hasseWronskian_update_sub_smul hne ((φ ν').leadingCoeff / (φ ν).leadingCoeff)]
    have hli := (linearIndependent_update_sub_smul_iff hne
      ((φ ν').leadingCoeff / (φ ν).leadingCoeff)).2 h
    simp only [smul_eq_C_mul] at hli
    refine ih _ (hN ▸ sum_natDegree_update_lt (h.ne_zero ν) (by simpa using hli.ne_zero ν') hdeg)
      (fun i ↦ ?_) hli rfl
    by_cases hi : i = ν'
    · rw [hi, Function.update_self]
      exact lt_of_le_of_lt (natDegree_sub_le _ _)
        (max_lt (hd ν') ((natDegree_C_mul_le _ _).trans_lt (hd ν)))
    · rw [Function.update_of_ne hi]
      exact hd i

variable {R : Type*} [CommRing R] [IsDomain R]

/-- Elimination only needs distinct casts below a strict bound on the degrees. -/
theorem hasseWronskian_ne_zero_of_linearIndependent_of_natDegree_lt {B : ℕ}
    {φ : Fin l → R[X]} (hcast : Set.InjOn (Nat.cast : ℕ → R) (Set.Iio B))
    (hd : ∀ i, (φ i).natDegree < B) (h : LinearIndependent R φ) : hasseWronskian φ ≠ 0 := by
  have hli : LinearIndependent (FractionRing R)
      (fun i ↦ (φ i).map (algebraMap R (FractionRing R))) := by
    rw [← LinearIndependent.iff_fractionRing R (FractionRing R)]
    exact h.map' (mapAlgHom (Algebra.ofId R (FractionRing R))).toLinearMap
      (LinearMap.ker_eq_bot.2 (map_injective _ (IsFractionRing.injective R (FractionRing R))))
  have hinj : Set.InjOn (Nat.cast : ℕ → FractionRing R) (Set.Iio B) := by
    intro a ha b hb he
    exact hcast ha hb (IsFractionRing.injective R (FractionRing R) (by simpa using he))
  apply mt _ (hasseWronskian_ne_zero_of_linearIndependent_field hinj
    (fun i ↦ natDegree_map_le.trans_lt (hd i)) hli)
  intro hzero
  rw [hasseWronskian_map, hzero, Polynomial.map_zero]

/-- The Hasse Wronskian detects dependence below a bound on which natural casts are injective. -/
theorem hasseWronskian_eq_zero_iff_of_natDegree_lt {B : ℕ} {φ : Fin l → R[X]}
    (hcast : Set.InjOn (Nat.cast : ℕ → R) (Set.Iio B)) (hd : ∀ i, (φ i).natDegree < B) :
    hasseWronskian φ = 0 ↔ ¬ LinearIndependent R φ :=
  ⟨imp_not_comm.mp (hasseWronskian_ne_zero_of_linearIndependent_of_natDegree_lt hcast hd),
    hasseWronskian_eq_zero_of_not_linearIndependent⟩

/-- In characteristic `p` it suffices that each degree is strictly below `p`. -/
theorem hasseWronskian_eq_zero_iff_of_charP {p : ℕ} [CharP R p] {φ : Fin l → R[X]}
    (hd : ∀ i, (φ i).natDegree < p) : hasseWronskian φ = 0 ↔ ¬ LinearIndependent R φ :=
  hasseWronskian_eq_zero_iff_of_natDegree_lt (CharP.natCast_injOn_Iio R p) hd

variable [CharZero R]

/-- A linearly independent family over a characteristic-zero domain has nonzero Hasse
Wronskian. -/
theorem hasseWronskian_ne_zero_of_linearIndependent {φ : Fin l → R[X]}
    (h : LinearIndependent R φ) : hasseWronskian φ ≠ 0 :=
  hasseWronskian_ne_zero_of_linearIndependent_of_natDegree_lt
    (B := (Finset.univ.sup fun i ↦ (φ i).natDegree) + 1) Nat.cast_injective.injOn
    (fun i ↦ Nat.lt_succ_of_le (Finset.le_sup (f := fun j ↦ (φ j).natDegree) (Finset.mem_univ i))) h

/-- In characteristic zero the Hasse Wronskian vanishes exactly for linearly dependent
families. -/
theorem hasseWronskian_eq_zero_iff {φ : Fin l → R[X]} :
    hasseWronskian φ = 0 ↔ ¬ LinearIndependent R φ :=
  ⟨imp_not_comm.mp hasseWronskian_ne_zero_of_linearIndependent,
    hasseWronskian_eq_zero_of_not_linearIndependent⟩

end Polynomial
