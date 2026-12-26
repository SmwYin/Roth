/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import Mathlib.Algebra.Polynomial.HasseDeriv
public import Mathlib.LinearAlgebra.Vandermonde
public import Mathlib.RingTheory.Polynomial.Wronskian
import Mathlib.Algebra.CharP.Algebra
import Mathlib.RingTheory.Localization.Module

/-!
# Hasse Wronskians of polynomials

The Hasse Wronskian of a family of polynomials is the determinant whose row of index
`i` consists of their `i`-th Hasse derivatives. It agrees with `Polynomial.wronskian` for
a pair of polynomials. In characteristic zero, this normalization divides the classical
Wronskian by the product of the factorials of the row indices.

Over a domain of characteristic zero, `Polynomial.hasseWronskian_eq_zero_iff` characterizes
linear dependence. To prove nonvanishing, we use elementary column operations to reduce to
polynomials of distinct degrees. The top coefficient then reduces to a Vandermonde determinant.
-/

@[expose] public section

open scoped Polynomial

/-- Applying a family of linear maps to a linearly dependent family gives a singular matrix,
even when the entries are in a larger domain. -/
theorem Matrix.det_eq_zero_of_not_linearIndependent {R A V ι : Type*} [CommSemiring R]
    [CommRing A] [IsDomain A] [Algebra R A] [FaithfulSMul R A] [AddCommMonoid V] [Module R V]
    [Fintype ι] [DecidableEq ι] (D : ι → V →ₗ[R] A) {v : ι → V} (h : ¬ LinearIndependent R v) :
    (Matrix.of fun i j ↦ D i (v j)).det = 0 := by
  by_contra hdet
  exact h (LinearIndependent.of_comp (LinearMap.pi D)
    ((Matrix.linearIndependent_cols_of_det_ne_zero hdet).restrict_scalars' R))

/-- Subtracting a multiple of one vector from another preserves linear independence. -/
theorem linearIndependent_update_sub_smul_iff {R V ι : Type*} [Ring R] [AddCommGroup V]
    [Module R V] [DecidableEq ι] {φ : ι → V} {i j : ι} (h : i ≠ j) (c : R) :
    LinearIndependent R (Function.update φ j (φ j - c • φ i)) ↔ LinearIndependent R φ := by
  convert linearIndependent_add_smul_iff (v := φ) (c := Pi.single j (-c)) (i := i)
    (by simp [h]) using 2
  ext k
  by_cases hk : k = j <;> simp [Pi.single_apply, hk, sub_eq_add_neg]

/-- The binomial determinant is a Vandermonde determinant divided by the product of the
factorials of the row indices. -/
theorem Matrix.det_choose_eq {K : Type*} [Field K] [CharZero K] {l : ℕ} (d : Fin l → ℕ) :
    (Matrix.of fun μ ν : Fin l ↦ ((d ν).choose μ : K)).det =
      (∏ μ : Fin l, ((μ : ℕ).factorial : K)⁻¹) *
        ∏ i : Fin l, ∏ j ∈ Finset.Ioi i, ((d j : K) - d i) := by
  have h1 : (Matrix.of fun μ ν : Fin l ↦ ((d ν).choose μ : K)) =
      Matrix.of fun μ ν : Fin l ↦ ((μ : ℕ).factorial : K)⁻¹ *
        (Matrix.of fun i j : Fin l ↦ (descPochhammer K j).eval (d i : K)).transpose μ ν := by
    ext μ ν
    simp [Nat.cast_choose_eq_descPochhammer_div, div_eq_inv_mul]
  rw [h1, Matrix.det_mul_column, Matrix.det_transpose,
    ← Matrix.det_eval_matrixOfPolynomials_eq_det_vandermonde (fun i ↦ (d i : K))
      (fun j ↦ descPochhammer K j) (fun i ↦ descPochhammer_natDegree K _)
      (fun i ↦ monic_descPochhammer K _), Matrix.det_vandermonde]

namespace Polynomial

/-- The coefficient of `∏ i ∈ s, f i` in degree `∑ i ∈ s, n i` is `∏ i ∈ s, (f i).coeff (n i)`
when each `f i` has degree at most `n i`. `Polynomial.coeff_prod_of_natDegree_le` is the case of a
constant bound. -/
theorem coeff_prod_of_natDegree_le' {R ι : Type*} [CommSemiring R] (s : Finset ι) (f : ι → R[X])
    (n : ι → ℕ) (h : ∀ i ∈ s, (f i).natDegree ≤ n i) :
    (∏ i ∈ s, f i).coeff (∑ i ∈ s, n i) = ∏ i ∈ s, (f i).coeff (n i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s has ih =>
    simp only [Finset.forall_mem_insert] at h
    rw [Finset.prod_insert has, Finset.sum_insert has, Finset.prod_insert has,
      coeff_mul_add_eq_of_natDegree_le h.1 ((natDegree_prod_le _ _).trans (Finset.sum_le_sum h.2)),
      ih h.2]

variable {l : ℕ}

section CommRing

variable {R : Type*} [CommRing R]

/-- The determinant of the Hasse derivatives of a family of polynomials, with derivative
orders indexing the rows and polynomials indexing the columns. -/
noncomputable def hasseWronskian (φ : Fin l → R[X]) : R[X] :=
  (Matrix.of fun μ ν : Fin l ↦ hasseDeriv μ (φ ν)).det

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

/-- The coefficient in the top possible degree is the product of the leading coefficients
times the binomial determinant of the degrees. The identity also holds for repeated degrees. -/
theorem coeff_hasseWronskian_sum_natDegree_sub (φ : Fin l → R[X]) :
    (hasseWronskian φ).coeff (∑ ν, (φ ν).natDegree - ∑ ν : Fin l, (ν : ℕ)) =
      (∏ ν, (φ ν).leadingCoeff) *
        (Matrix.of fun μ ν : Fin l ↦ ((φ ν).natDegree.choose μ : R)).det := by
  have key (σ : Equiv.Perm (Fin l)) : (∏ i, hasseDeriv (σ i : ℕ) (φ i)).coeff
      (∑ ν, (φ ν).natDegree - ∑ ν : Fin l, (ν : ℕ)) =
      ∏ i, ((φ i).natDegree.choose (σ i) : R) * (φ i).leadingCoeff := by
    by_cases h : ∀ i, (σ i : ℕ) ≤ (φ i).natDegree
    · rw [← Equiv.sum_comp σ (fun i : Fin l ↦ (i : ℕ)), ← Finset.sum_tsub_distrib _ fun i _ ↦ h i,
        coeff_prod_of_natDegree_le' _ _ _ fun i _ ↦ natDegree_hasseDeriv_le _ _]
      refine Finset.prod_congr rfl fun i _ ↦ ?_
      rw [hasseDeriv_coeff, Nat.sub_add_cancel (h i), leadingCoeff]
    · push Not at h
      obtain ⟨i, hi⟩ := h
      rw [Finset.prod_eq_zero (Finset.mem_univ i) (hasseDeriv_eq_zero_of_lt_natDegree _ _ hi),
        coeff_zero]
      exact (Finset.prod_eq_zero (Finset.mem_univ i) (by simp [Nat.choose_eq_zero_of_lt hi])).symm
  rw [hasseWronskian, Matrix.det_apply', Matrix.det_apply', finsetSum_coeff,
    Finset.mul_sum]
  refine Finset.sum_congr rfl fun σ _ ↦ ?_
  simp [coeff_intCast_mul, key, Finset.prod_mul_distrib, mul_comm, mul_assoc]

/-- The Hasse Wronskian is invariant under elementary column additions. -/
theorem hasseWronskian_update_sub_smul {φ : Fin l → R[X]} {ν ν' : Fin l} (h : ν ≠ ν') (c : R) :
    hasseWronskian (Function.update φ ν' (φ ν' - C c * φ ν)) = hasseWronskian φ := by
  refine (congrArg Matrix.det ?_).trans
    (Matrix.det_updateCol_add_smul_self (Matrix.of fun μ ν : Fin l ↦ hasseDeriv μ (φ ν)) h.symm
      (-C c))
  ext μ ρ
  simp [Matrix.updateCol_apply, Function.update_apply, apply_ite, ← smul_eq_C_mul, sub_eq_add_neg]

/-- Linear dependence implies vanishing in arbitrary characteristic. -/
theorem hasseWronskian_eq_zero_of_not_linearIndependent [IsDomain R] {φ : Fin l → R[X]}
    (h : ¬ LinearIndependent R φ) : hasseWronskian φ = 0 :=
  Matrix.det_eq_zero_of_not_linearIndependent (A := R[X]) (fun i : Fin l ↦ hasseDeriv i) h

end CommRing

section DivisionRing

variable {K : Type*} [DivisionRing K]

/-- Cancelling a leading term strictly lowers the sum of the degrees whenever the new
polynomial is nonzero. -/
theorem sum_natDegree_update_lt {ι : Type*} [Fintype ι] [DecidableEq ι] {φ : ι → K[X]} {ν ν' : ι}
    (hp : φ ν ≠ 0) (hne : φ ν' - C ((φ ν').leadingCoeff / (φ ν).leadingCoeff) * φ ν ≠ 0)
    (hdeg : (φ ν).natDegree = (φ ν').natDegree) : ∑ ρ, (Function.update φ ν'
      (φ ν' - C ((φ ν').leadingCoeff / (φ ν).leadingCoeff) * φ ν) ρ).natDegree
      < ∑ ρ, (φ ρ).natDegree := by
  have hq : φ ν' ≠ 0 := fun h ↦ hne (by simp [h])
  have hlc : (φ ν).leadingCoeff ≠ 0 := leadingCoeff_ne_zero.2 hp
  have hlt : (φ ν' - C ((φ ν').leadingCoeff / (φ ν).leadingCoeff) * φ ν).natDegree <
      (φ ν').natDegree :=
    natDegree_lt_natDegree hne (degree_sub_lt_left (by
      rw [degree_C_mul (div_ne_zero (leadingCoeff_ne_zero.2 hq) hlc), degree_eq_natDegree hp,
        degree_eq_natDegree hq, hdeg]) hq (by
      rw [leadingCoeff_mul, leadingCoeff_C, div_mul_cancel₀ _ hlc]))
  refine Finset.sum_lt_sum (fun i _ ↦ ?_) ⟨ν', Finset.mem_univ _, by simpa⟩
  by_cases hi : i = ν'
  · simpa [hi] using hlt.le
  · simp [Function.update_of_ne hi]

end DivisionRing

section Field

variable {K : Type*} [Field K] [CharZero K]

/-- Nonzero polynomials of pairwise distinct degrees have nonzero Hasse Wronskian. -/
theorem hasseWronskian_ne_zero_of_natDegree_injective {φ : Fin l → K[X]} (hφ : ∀ ν, φ ν ≠ 0)
    (hd : Function.Injective fun ν ↦ (φ ν).natDegree) : hasseWronskian φ ≠ 0 := by
  intro h0
  simpa [h0, Matrix.det_choose_eq, eq_comm (a := 0), Finset.prod_eq_zero_iff, sub_eq_zero, hφ,
    Nat.factorial_ne_zero, hd.eq_iff] using coeff_hasseWronskian_sum_natDegree_sub φ

private theorem hasseWronskian_ne_zero_of_linearIndependent_field {φ : Fin l → K[X]}
    (h : LinearIndependent K φ) : hasseWronskian φ ≠ 0 := by
  induction hN : ∑ ρ, (φ ρ).natDegree using Nat.strong_induction_on generalizing φ with | _ N ih =>
    by_cases hinj : Function.Injective fun ν ↦ (φ ν).natDegree
    · exact hasseWronskian_ne_zero_of_natDegree_injective h.ne_zero hinj
    obtain ⟨ν, ν', hdeg, hne⟩ := Function.not_injective_iff.1 hinj
    rw [← hasseWronskian_update_sub_smul hne ((φ ν').leadingCoeff / (φ ν).leadingCoeff)]
    have hli := (linearIndependent_update_sub_smul_iff hne
      ((φ ν').leadingCoeff / (φ ν).leadingCoeff)).2 h
    simp only [smul_eq_C_mul] at hli
    exact ih _ (hN ▸ sum_natDegree_update_lt (h.ne_zero ν) (by simpa using hli.ne_zero ν') hdeg)
      hli rfl

end Field

variable {R : Type*} [CommRing R] [IsDomain R] [CharZero R]

/-- A linearly independent family over a characteristic-zero domain has nonzero Hasse
Wronskian. -/
theorem hasseWronskian_ne_zero_of_linearIndependent {φ : Fin l → R[X]}
    (h : LinearIndependent R φ) : hasseWronskian φ ≠ 0 := by
  have hli : LinearIndependent (FractionRing R)
      (fun i ↦ (φ i).map (algebraMap R (FractionRing R))) := by
    rw [← LinearIndependent.iff_fractionRing R (FractionRing R)]
    exact h.map' (mapAlgHom (Algebra.ofId R (FractionRing R))).toLinearMap
      (LinearMap.ker_eq_bot.2 (map_injective _ (IsFractionRing.injective R (FractionRing R))))
  exact fun hzero ↦ hasseWronskian_ne_zero_of_linearIndependent_field hli
    (by rw [hasseWronskian_map, hzero, Polynomial.map_zero])

/-- In characteristic zero the Hasse Wronskian vanishes exactly for linearly dependent
families. -/
theorem hasseWronskian_eq_zero_iff {φ : Fin l → R[X]} :
    hasseWronskian φ = 0 ↔ ¬ LinearIndependent R φ :=
  ⟨imp_not_comm.mp hasseWronskian_ne_zero_of_linearIndependent,
    hasseWronskian_eq_zero_of_not_linearIndependent⟩

end Polynomial
