/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.Algebra.Polynomial.Derivation

/-!
# Chain rule for multivariate polynomials

Applying a derivation after substitution only involves the variables of the input polynomial.
The target may be a module over the algebra in which the polynomial is evaluated.
-/

@[expose] public section

namespace MvPolynomial

/-- Only the variables in the polynomial need to be covered by the sum. -/
theorem derivation_aeval_of_vars_subset {σ R A M : Type*} [CommSemiring R] [CommSemiring A]
    [Algebra R A] [AddCommMonoid M] [Module R M] [Module A M]
    (D : Derivation R A M) (γ : σ → A) (P : MvPolynomial σ R) {s : Finset σ} (hs : P.vars ⊆ s) :
    D (aeval γ P) = ∑ j ∈ s, aeval γ (pderiv j P) • D (γ j) := by
  classical
  have h : P ∈ Algebra.adjoin R (X '' (s : Set σ)) := mem_supported.mpr (Finset.coe_subset.mpr hs)
  clear hs
  induction h using Algebra.adjoin_induction with
  | mem x hx =>
    obtain ⟨j, hj, rfl⟩ := hx
    simp [Pi.single_apply, apply_ite (aeval γ), show j ∈ s from hj]
  | algebraMap r => simp
  | add p q _ _ hp hq => simp [hp, hq, Finset.sum_add_distrib, add_smul]
  | mul p q _ _ hp hq =>
    simp [hp, hq, Derivation.leibniz, Finset.sum_add_distrib, Finset.smul_sum, add_smul, mul_smul]

/-- Chain rule for substituting univariate polynomials into a multivariate polynomial. -/
theorem derivative_aeval {σ R : Type*} [Fintype σ] [CommSemiring R]
    (γ : σ → Polynomial R) (P : MvPolynomial σ R) :
    Polynomial.derivative (aeval γ P) =
      ∑ j, Polynomial.derivative (γ j) * aeval γ (pderiv j P) := by
  simpa only [Polynomial.derivative'_apply, smul_eq_mul, mul_comm] using
    derivation_aeval_of_vars_subset Polynomial.derivative' γ P (Finset.subset_univ _)

end MvPolynomial
