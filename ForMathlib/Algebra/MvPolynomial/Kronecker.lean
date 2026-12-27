/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import ForMathlib.Algebra.MvPolynomial.WeightedSubst
public import ForMathlib.Data.Finsupp.Weight

/-!
# Kronecker substitution

A weight separating the union of the supports preserves linear independence. For a finite
family we can always choose such a weight. For finitely many variables with a uniform
degree bound, powers of the bound give the usual Kronecker substitution.
-/

@[expose] public section

namespace MvPolynomial

variable {σ ι R : Type*} [CommSemiring R]

/-- One substitution by powers preserves independence for an entire finite family. -/
theorem exists_linearIndependent_weightedSubst [Finite ι] {φ : ι → MvPolynomial σ R}
    (h : LinearIndependent R φ) :
    ∃ w : σ → ℕ, LinearIndependent R fun i ↦ weightedSubst w (φ i) := by
  classical
  let := Fintype.ofFinite ι
  obtain ⟨w, hw⟩ := Finsupp.exists_injOn_weight (Finset.univ.biUnion fun i ↦ (φ i).support)
  refine ⟨w, (linearIndependent_weightedSubst_iff hw ?_).mpr h⟩
  exact fun i ↦ (mem_restrictSupport_iff R).mpr fun d hd ↦
    Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ i, hd⟩

variable [Fintype σ]

/-- Powers of `k` assigned in the order given by `Fintype.equivFin`. -/
noncomputable def kroneckerWeights (σ : Type*) [Fintype σ] (k : ℕ) (j : σ) : ℕ :=
  k ^ (Fintype.equivFin σ j : ℕ)

/-- Kronecker substitution `x_j ↦ t^{k^{e j}}` where `e : σ ≃ Fin (card σ)` is the chosen
enumeration. -/
noncomputable def kroneckerSubst (k : ℕ) : MvPolynomial σ R →ₐ[R] Polynomial R :=
  weightedSubst (kroneckerWeights σ k)

/-- Distinct vectors of digits below the base have distinct exponents. -/
theorem kroneckerExp_injOn {k : ℕ} :
    Set.InjOn (Finsupp.weight (kroneckerWeights σ k)) {d : σ →₀ ℕ | ∀ j, d j < k} :=
  Finsupp.injOn_weight_pow (Fin.val_injective.comp (Fintype.equivFin σ).injective)

/-- Recover the coefficient of a monomial inside the box of admissible exponents. -/
theorem coeff_kroneckerSubst {k : ℕ} {P : MvPolynomial σ R} (hP : ∀ j, degreeOf j P < k)
    {d : σ →₀ ℕ} (hd : ∀ j, d j < k) :
    (kroneckerSubst k P).coeff (Finsupp.weight (kroneckerWeights σ k) d) = P.coeff d :=
  coeff_weightedSubst_of_isolated fun _ he hew ↦
    kroneckerExp_injOn (fun j ↦ (monomial_le_degreeOf j he).trans_lt (hP j)) hd hew

theorem kroneckerSubst_eq_zero_iff {k : ℕ} {P : MvPolynomial σ R}
    (hP : ∀ j, degreeOf j P < k) : kroneckerSubst k P = 0 ↔ P = 0 :=
  weightedSubst_eq_zero_iff
    (kroneckerExp_injOn.mono fun _ hd j ↦ (monomial_le_degreeOf j hd).trans_lt (hP j))

/-- Kronecker substitution preserves independence below the common partial degree bound. -/
theorem linearIndependent_kroneckerSubst {k : ℕ} {φ : ι → MvPolynomial σ R}
    (hφ : ∀ i j, degreeOf j (φ i) < k) (h : LinearIndependent R φ) :
    LinearIndependent R fun i ↦ kroneckerSubst k (φ i) := by
  apply (linearIndependent_weightedSubst_iff (φ := φ) (kroneckerExp_injOn (k := k)) ?_).mpr h
  exact fun i ↦ (mem_restrictSupport_iff R).mpr fun d hd j ↦
    (monomial_le_degreeOf j hd).trans_lt (hφ i j)

end MvPolynomial
