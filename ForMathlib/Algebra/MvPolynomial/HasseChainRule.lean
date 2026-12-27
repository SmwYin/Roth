/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import ForMathlib.Algebra.MvPolynomial.HasseDeriv
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Taylor
import Mathlib.Data.Finsupp.Interval

/-!
# Hasse chain rule for univariate substitutions

Given `γ : σ → Polynomial R`, the order-`μ` Hasse derivative of `P(γ(X))` is a linear combination
of evaluations of multivariate Hasse derivatives of `P` of total order at most `μ`.
The same finite sum works for every `P` if only finitely many `γ i` are nonconstant.

The proof uses `Polynomial.X_mul_divX_add` to form the increments of `γ` over a commutative
semiring and `MvPolynomial.coeff_aeval_X_add_C` to read off the translated coefficients.
-/

@[expose] public section

namespace MvPolynomial

private theorem coeff_taylor_map_C {R : Type*} [Semiring R] (p : Polynomial R) (μ : ℕ) :
    (Polynomial.taylor Polynomial.X (p.map Polynomial.C)).coeff μ = Polynomial.hasseDeriv μ p := by
  rw [Polynomial.taylor_coeff, Polynomial.hasseDeriv_map, Polynomial.eval_map, Polynomial.eval₂_C_X]

variable {σ R : Type*} [CommSemiring R]

/- If the product contributes to order `μ`, its multi-index has degree at most `μ`
and is supported where `δ` is nonzero. -/
private theorem bounds_of_coeff_prod_ne_zero {δ : σ → Polynomial R}
    (hX : ∀ i, Polynomial.X ∣ δ i) {μ : ℕ} {d : σ →₀ ℕ}
    (hd : (d.prod fun i n ↦ δ i ^ n).coeff μ ≠ 0) :
    d.degree ≤ μ ∧ ↑d.support ⊆ Function.support δ := by
  have hdvd : Polynomial.X ^ d.degree ∣ d.prod fun i n ↦ δ i ^ n := by
    rw [Finsupp.degree_apply, ← Finset.prod_pow_eq_pow_sum]
    exact Finset.prod_dvd_prod_of_dvd _ _ fun i _ ↦ pow_dvd_pow_of_dvd (hX i) _
  refine ⟨le_of_not_gt fun h ↦ hd (Polynomial.X_pow_dvd_iff.mp hdvd μ h), ?_⟩
  intro i hi h
  have hzero : (d.prod fun j n ↦ δ j ^ n) = 0 := by
    apply Finset.prod_eq_zero (Finset.mem_coe.mp hi)
    simp [h, zero_pow (Finsupp.mem_support_iff.mp hi)]
  apply hd
  rw [hzero, Polynomial.coeff_zero]

/- If the images of the variables are divisible by `X` and only finitely many are nonzero,
the coefficient of order `μ` depends on a fixed finite set of coefficients of the input. -/
private theorem exists_coeff_aeval_eq_sum (δ : σ → Polynomial R) (μ : ℕ)
    (hδ : (Function.support δ).Finite) (hX : ∀ i, Polynomial.X ∣ δ i) :
    ∃ s : Finset (σ →₀ ℕ), (∀ d ∈ s, d.degree ≤ μ) ∧
      ∀ Q : MvPolynomial σ R, (aeval δ Q).coeff μ =
        ∑ d ∈ s, (d.prod fun i n ↦ δ i ^ n).coeff μ * Q.coeff d := by
  classical
  -- The bound is `μ` on the support of `δ` and zero elsewhere.
  let b := Finsupp.indicator hδ.toFinset fun _ _ ↦ μ
  refine ⟨(Finset.Iic b).filter (fun d ↦ d.degree ≤ μ),
    fun _ hd ↦ (Finset.mem_filter.mp hd).2, fun Q ↦ ?_⟩
  conv_lhs => rw [Q.as_sum, map_sum, Polynomial.finsetSum_coeff]
  simp_rw [aeval_monomial, Polynomial.algebraMap_eq, Polynomial.coeff_C_mul]
  refine Finset.sum_congr_of_eq_on_inter ?_ ?_ (fun d _ _ ↦ mul_comm _ _)
  · intro d _ hd
    apply mul_eq_zero_of_right
    contrapose! hd
    obtain ⟨hμ, hs⟩ := bounds_of_coeff_prod_ne_zero hX hd
    rw [Finset.mem_filter, Finset.mem_Iic, Finsupp.le_iff]
    refine ⟨?_, hμ⟩
    intro i hi
    rw [Finsupp.indicator_of_mem (hδ.mem_toFinset.mpr (hs hi))]
    exact (Finsupp.le_degree i d).trans hμ
  · intro d _ hd
    rw [notMem_support_iff.mp hd, mul_zero]

/-- A uniform Hasse chain rule for a substitution with finitely many nonconstant images.
The set of derivative orders and the coefficients depend only on `γ` and `μ`. -/
theorem exists_hasseDeriv_aeval_eq_sum_of_finite_nonconstant
    (γ : σ → Polynomial R) (μ : ℕ)
    (hγ : {i | (γ i).natDegree ≠ 0}.Finite) :
    ∃ (s : Finset (σ →₀ ℕ)) (c : (σ →₀ ℕ) → Polynomial R), (∀ d ∈ s, d.degree ≤ μ) ∧
      ∀ P : MvPolynomial σ R, Polynomial.hasseDeriv μ (aeval γ P) =
        ∑ d ∈ s, c d * aeval γ (hasseDeriv d P) := by
  -- Remove the constant term of `γ i (X + T)` without subtraction, leaving a multiple of `T`.
  let q := fun i ↦ Polynomial.taylor Polynomial.X ((γ i).map Polynomial.C)
  let δ := fun i ↦ Polynomial.X * (q i).divX
  have hδ (i : σ) : δ i + Polynomial.C (γ i) = q i := by
    simpa [δ, q, Polynomial.eval_map] using Polynomial.X_mul_divX_add (q i)
  have hfin : (Function.support δ).Finite := by
    apply hγ.subset
    intro i hi h
    apply hi
    simp only [δ, q]
    rw [Polynomial.eq_C_of_natDegree_eq_zero h]
    simp
  obtain ⟨s, hs, hcoeff⟩ := exists_coeff_aeval_eq_sum δ μ hfin (fun _ ↦ dvd_mul_right _ _)
  refine ⟨s, fun d ↦ (d.prod fun i n ↦ δ i ^ n).coeff μ, hs, fun P ↦ ?_⟩
  -- Expand `P(γ(X + T))` around `γ(X)`, then take the coefficient of `T^μ`.
  have hcomp : Polynomial.taylor Polynomial.X ((aeval γ P).map Polynomial.C) =
      aeval δ (aeval (fun i ↦ X i + C (γ i)) P) := by
    induction P using MvPolynomial.induction_on with
    | C a => simp [Polynomial.algebraMap_eq]
    | add p q hp hq => simp [hp, hq]
    | mul_X p i hp => simp [Polynomial.taylor_mul, hp, hδ, Polynomial.algebraMap_eq, q]
  rw [← coeff_taylor_map_C, hcomp, hcoeff]
  simp_rw [coeff_aeval_X_add_C]

/-- After a univariate substitution, the Hasse derivative of order `μ` is a linear combination
of evaluations of multivariate Hasse derivatives of order at most `μ`. The coefficients depend
only on the substitution and `μ`, uniformly in the polynomial `P`. -/
theorem exists_hasseDeriv_aeval_eq_sum [Finite σ] (γ : σ → Polynomial R) (μ : ℕ) :
    ∃ (s : Finset (σ →₀ ℕ)) (c : (σ →₀ ℕ) → Polynomial R), (∀ d ∈ s, d.degree ≤ μ) ∧
      ∀ P : MvPolynomial σ R, Polynomial.hasseDeriv μ (aeval γ P) =
        ∑ d ∈ s, c d * aeval γ (hasseDeriv d P) :=
  exists_hasseDeriv_aeval_eq_sum_of_finite_nonconstant γ μ (Set.toFinite _)

end MvPolynomial
