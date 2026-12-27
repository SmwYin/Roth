/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import Mathlib.Algebra.MvPolynomial.Polynomial
public import Mathlib.Data.Finsupp.Weight
public import Mathlib.RingTheory.MvPolynomial.Basic

/-!
# Substitution by powers of a single variable

The substitution `X j ↦ X ^ w j` groups monomials by their `Finsupp.weight`. A coefficient
survives if its weight separates it from the other exponents in the support. Separation on
a common set of exponents preserves and reflects linear independence on the corresponding
`MvPolynomial.restrictSupport` submodule.
-/

@[expose] public section

namespace MvPolynomial

variable {σ ι R : Type*} [CommSemiring R]

/-- Send each variable `X j` to the univariate power `X ^ w j`. -/
noncomputable def weightedSubst (w : σ → ℕ) : MvPolynomial σ R →ₐ[R] Polynomial R :=
  aeval fun j ↦ Polynomial.X ^ w j

@[simp]
theorem weightedSubst_monomial (w : σ → ℕ) (d : σ →₀ ℕ) (a : R) :
    weightedSubst w (monomial d a) = Polynomial.C a * Polynomial.X ^ Finsupp.weight w d := by
  simp [weightedSubst, aeval_monomial, Finsupp.weight_apply, Finsupp.sum, Finsupp.prod,
    ← pow_mul, mul_comm, ← Finset.prod_pow_eq_pow_sum]

theorem weightedSubst_as_sum (w : σ → ℕ) (P : MvPolynomial σ R) :
    weightedSubst w P = ∑ d ∈ P.support, Polynomial.monomial (Finsupp.weight w d) (P.coeff d) := by
  conv_lhs => rw [P.as_sum]
  simp_rw [map_sum, weightedSubst_monomial, Polynomial.C_mul_X_pow_eq_monomial]

/-- The coefficient in degree `n` is the sum over all exponents of weight `n`. -/
theorem coeff_weightedSubst (w : σ → ℕ) (P : MvPolynomial σ R) (n : ℕ) :
    (weightedSubst w P).coeff n = ∑ d ∈ P.support with Finsupp.weight w d = n, P.coeff d := by
  rw [weightedSubst_as_sum, Polynomial.finsetSum_coeff, Finset.sum_filter]
  simp [Polynomial.coeff_monomial, eq_comm]

/-- Recover a coefficient if no other supported exponent has the same weight. -/
theorem coeff_weightedSubst_of_isolated {w : σ → ℕ} {P : MvPolynomial σ R} {d : σ →₀ ℕ}
    (hd : ∀ e ∈ P.support, Finsupp.weight w e = Finsupp.weight w d → e = d) :
    (weightedSubst w P).coeff (Finsupp.weight w d) = P.coeff d := by
  rw [coeff_weightedSubst, Finset.sum_eq_single d]
  · intro e he hne
    obtain ⟨he, hew⟩ := Finset.mem_filter.mp he
    exact (hne (hd e he hew)).elim
  · intro h
    exact notMem_support_iff.mp fun he ↦ h (Finset.mem_filter.mpr ⟨he, rfl⟩)

theorem weightedSubst_ne_zero_of_isolated {w : σ → ℕ} {P : MvPolynomial σ R} {d : σ →₀ ℕ}
    (hd : d ∈ P.support) (hw : ∀ e ∈ P.support, Finsupp.weight w e = Finsupp.weight w d → e = d) :
    weightedSubst w P ≠ 0 := by
  intro h
  apply mem_support_iff.mp hd
  rw [← coeff_weightedSubst_of_isolated hw, h, Polynomial.coeff_zero]

/-- A weight separating exponents on `s` gives an injection on polynomials supported in `s`. -/
theorem weightedSubst_injOn_restrictSupport {w : σ → ℕ} {s : Set (σ →₀ ℕ)}
    (hw : Set.InjOn (Finsupp.weight w) s) :
    Set.InjOn (weightedSubst (R := R) w) (restrictSupport R s) := by
  have hc {P : MvPolynomial σ R} (hP : P ∈ restrictSupport R s) {d : σ →₀ ℕ} (hd : d ∈ s) :
      (weightedSubst w P).coeff (Finsupp.weight w d) = P.coeff d :=
    coeff_weightedSubst_of_isolated fun _ he ↦ hw ((mem_restrictSupport_iff R).mp hP he) hd
  intro P hP Q hQ heq
  ext d
  by_cases hd : d ∈ s
  · rw [← hc hP hd, ← hc hQ hd, heq]
  · rw [notMem_support_iff.mp (fun h ↦ hd ((mem_restrictSupport_iff R).mp hP h)),
        notMem_support_iff.mp (fun h ↦ hd ((mem_restrictSupport_iff R).mp hQ h))]

theorem weightedSubst_eq_zero_iff {w : σ → ℕ} {P : MvPolynomial σ R}
    (hw : Set.InjOn (Finsupp.weight w) (P.support : Set (σ →₀ ℕ))) :
    weightedSubst w P = 0 ↔ P = 0 := by
  have hP : P ∈ restrictSupport R (P.support : Set (σ →₀ ℕ)) :=
    (mem_restrictSupport_iff R).mpr fun _ hd ↦ hd
  simpa using (weightedSubst_injOn_restrictSupport hw).eq_iff hP (Submodule.zero_mem _)

/-- It suffices for the weight to separate a common support set for the whole family. -/
theorem linearIndependent_weightedSubst_iff {w : σ → ℕ} {s : Set (σ →₀ ℕ)}
    (hw : Set.InjOn (Finsupp.weight w) s) {φ : ι → MvPolynomial σ R}
    (hφ : ∀ i, φ i ∈ restrictSupport R s) :
    (LinearIndependent R fun i ↦ weightedSubst w (φ i)) ↔ LinearIndependent R φ := by
  apply (weightedSubst w).toLinearMap.linearIndependent_iff_of_injOn (v := φ)
  apply (weightedSubst_injOn_restrictSupport hw).mono
  change Submodule.span R (Set.range φ) ≤ restrictSupport R s
  exact Submodule.span_le.mpr <| Set.range_subset_iff.mpr hφ

end MvPolynomial
