import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Algebra.Polynomial.Derivation
open MvPolynomial
namespace ForMathlibReview

theorem derivation_aeval {σ R A M : Type*} [Fintype σ] [CommSemiring R] [CommSemiring A]
    [Algebra R A] [AddCommMonoid M] [Module R M] [Module A M]
    (D : Derivation R A M) (γ : σ → A) (P : MvPolynomial σ R) :
    D (aeval γ P) = ∑ j, aeval γ (pderiv j P) • D (γ j) := by
  classical
  induction P using MvPolynomial.induction_on with
  | C a => simp
  | add p q hp hq => simp [hp, hq, Finset.sum_add_distrib, add_smul]
  | mul_X p j hp =>
    simp [hp, Derivation.leibniz, Finset.sum_add_distrib, Finset.smul_sum, add_smul,
      mul_smul, Pi.single_apply, apply_ite (aeval γ)]

end ForMathlibReview

example {σ R : Type*} [Fintype σ] [CommSemiring R]
    (γ : σ → Polynomial R) (P : MvPolynomial σ R) :
    Polynomial.derivative (aeval γ P) =
      ∑ j, Polynomial.derivative (γ j) * aeval γ (pderiv j P) := by
  simpa only [Polynomial.derivative'_apply, smul_eq_mul, mul_comm] using
    ForMathlibReview.derivation_aeval Polynomial.derivative' γ P

namespace ForMathlibReview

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

example {σ R : Type*} [Fintype σ] [CommSemiring R]
    (γ : σ → Polynomial R) (P : MvPolynomial σ R) :
    Polynomial.derivative (aeval γ P) =
      ∑ j, Polynomial.derivative (γ j) * aeval γ (pderiv j P) := by
  simpa only [Polynomial.derivative'_apply, smul_eq_mul, mul_comm] using
    derivation_aeval_of_vars_subset Polynomial.derivative' γ P (Finset.subset_univ _)

end ForMathlibReview
