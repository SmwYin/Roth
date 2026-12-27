/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import ForMathlib.Algebra.MvPolynomial.HasseDeriv
public import Mathlib.Data.Finsupp.Interval
public import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.Order.Preorder.Finite

/-!
# Taylor expansion of multivariate polynomials

Translation by `α` sends each variable `X i` to `X i + C (α i)`. Its coefficient formula
`MvPolynomial.coeff_taylor` identifies the coefficients with the Hasse derivatives at `α`.
This specializes `MvPolynomial.coeff_aeval_X_add_C` to translations in the coefficient ring.

Translation preserves the coefficient of each maximal exponent in the support. Hence it
preserves partial degrees and reflects zero over any commutative semiring. The formula
`MvPolynomial.taylor_add_sum_of_subset` expands a second translation over any finite set
containing the support of the first.

Over a commutative ring, `MvPolynomial.taylorEquiv` bundles translation as an automorphism.
Translation by `-α` recovers the original polynomial. This gives
`MvPolynomial.eq_sum_Iic_hasseDeriv` and its evaluated form for any finitely supported bound
on the partial degrees, even when the set of variables is infinite.
-/

@[expose] public section

namespace MvPolynomial

variable {σ : Type*}

section CommSemiring

variable {R : Type*} [CommSemiring R]

/-- The Taylor expansion of `P` at `α` is the polynomial `P(X + α)`. -/
noncomputable def taylor (α : σ → R) : MvPolynomial σ R →ₐ[R] MvPolynomial σ R :=
  aeval fun j ↦ X j + C (α j)

theorem taylor_apply (α : σ → R) (P : MvPolynomial σ R) :
    taylor α P = aeval (fun j ↦ X j + C (α j)) P := rfl

@[simp]
theorem taylor_X (α : σ → R) (j : σ) : taylor α (X j) = X j + C (α j) := aeval_X _ _

@[simp]
theorem taylor_C (α : σ → R) (a : R) : taylor α (C a) = C a := algHom_C _ _

theorem taylor_monomial (α : σ → R) (k : σ →₀ ℕ) (a : R) :
    taylor α (monomial k a) = C a * k.prod fun j n ↦ (X j + C (α j)) ^ n :=
  aeval_monomial _ _ _

/-- The coefficient of `X^d` in `P(X + α)` is the Hasse derivative of order `d` evaluated at `α`. -/
theorem coeff_taylor (α : σ → R) (d : σ →₀ ℕ) (P : MvPolynomial σ R) :
    (taylor α P).coeff d = eval α (hasseDeriv d P) := by
  rw [taylor_apply, coeff_aeval_X_add_C, aeval_eq_eval]

theorem mem_support_taylor {α : σ → R} {d : σ →₀ ℕ} {P : MvPolynomial σ R} :
    d ∈ (taylor α P).support ↔ eval α (hasseDeriv d P) ≠ 0 := by
  rw [mem_support_iff, coeff_taylor]

/-- Evaluating a translate over a second semiring shifts the point by the mapped center. -/
theorem eval₂_taylor {S : Type*} [CommSemiring S] (φ : R →+* S) (α : σ → R) (x : σ → S)
    (P : MvPolynomial σ R) : eval₂ φ x (taylor α P) = eval₂ φ (x + φ ∘ α) P := by
  simp only [taylor_apply, aeval_def, algebraMap_eq, ← eval₂_assoc, eval₂_add, eval₂_X, eval₂_C,
    Function.comp_def, Pi.add_def]

theorem eval_taylor (α x : σ → R) (P : MvPolynomial σ R) :
    eval x (taylor α P) = eval (x + α) P :=
  eval₂_taylor (RingHom.id R) α x P

theorem taylor_taylor (α β : σ → R) (P : MvPolynomial σ R) :
    taylor α (taylor β P) = taylor (α + β) P := by
  simp [taylor, comp_aeval_apply, add_assoc]

@[simp]
theorem taylor_zero (P : MvPolynomial σ R) : taylor 0 P = P := by
  simp [taylor, aeval_X_left_apply]

@[simp]
theorem map_taylor {S : Type*} [CommSemiring S] (f : R →+* S) (α : σ → R)
    (P : MvPolynomial σ R) : map f (taylor α P) = taylor (f ∘ α) (map f P) := by
  simp only [taylor_apply, aeval_def, algebraMap_eq, map_eval₂, Function.comp_def, map_add, map_X,
    map_C]

theorem taylor_rename {τ : Type*} (f : σ → τ) (α : τ → R) (P : MvPolynomial σ R) :
    taylor α (rename f P) = rename f (taylor (α ∘ f) P) := by
  simp [taylor, rename_eq_aeval, comp_aeval_apply]

theorem degreeOf_taylor_le (α : σ → R) (j : σ) (P : MvPolynomial σ R) :
    degreeOf j (taylor α P) ≤ degreeOf j P :=
  degreeOf_aeval_X_add_C_le α j P

/-- At a maximal exponent all other monomials contribute zero after translation. -/
theorem coeff_taylor_of_maximal {P : MvPolynomial σ R} {d : σ →₀ ℕ}
    (hd : Maximal (· ∈ P.support) d) (α : σ → R) :
    (taylor α P).coeff d = P.coeff d := by
  rw [coeff_taylor, hasseDeriv_apply, map_sum, Finset.sum_eq_single_of_mem d hd.1]
  · have he : d.choose d = 1 := Finset.prod_eq_one fun i _ ↦ Nat.choose_self _
    simp [he]
  · intro k hk hne
    have h : ¬ d ≤ k := fun h ↦ hne (le_antisymm (hd.2 hk h) h)
    simp [(k.choose_eq_zero_iff d).mpr h]

section Algebra

variable {A : Type*} [CommSemiring A]

@[simp]
theorem degreeOf_taylor (α : σ → A) (j : σ) (P : MvPolynomial σ A) :
    degreeOf j (taylor α P) = degreeOf j P := by
  refine le_antisymm (degreeOf_taylor_le α j P) (degreeOf_le_iff.mpr fun d hd ↦ ?_)
  obtain ⟨m, hdm, hm⟩ := P.support.exists_le_maximal hd
  refine (hdm j).trans (monomial_le_degreeOf j ?_)
  rw [mem_support_iff, coeff_taylor_of_maximal hm]
  exact mem_support_iff.mp hm.1

/-- Translation reflects zero over any commutative semiring, even when it is not injective. -/
@[simp]
theorem taylor_eq_zero_iff (α : σ → A) (P : MvPolynomial σ A) : taylor α P = 0 ↔ P = 0 := by
  refine ⟨fun h ↦ of_not_not fun hP ↦ ?_, fun h ↦ by simp [h]⟩
  obtain ⟨d, hd⟩ := P.support.exists_maximal (support_nonempty.mpr hP)
  exact mem_support_iff.mp hd.1 <| by simp [← coeff_taylor_of_maximal hd α, h]

variable [Algebra R A]

/-- An algebra-valued translation first maps coefficients and then translates. -/
theorem aeval_X_add_C_eq_taylor_map (α : σ → A) (P : MvPolynomial σ R) :
    aeval (fun i ↦ X i + C (α i)) P = taylor α (map (algebraMap R A) P) := by
  rw [taylor_apply, aeval_def, aeval_def, eval₂_map]
  rfl

theorem aeval_X_add_C_eq_zero_iff_of_reflects_zero
    (h : ∀ r : R, algebraMap R A r = 0 ↔ r = 0)
    (α : σ → A) (P : MvPolynomial σ R) :
    aeval (fun i ↦ X i + C (α i)) P = 0 ↔ P = 0 := by
  rw [aeval_X_add_C_eq_taylor_map, taylor_eq_zero_iff]
  simp [MvPolynomial.ext_iff, coeff_map, h]

theorem degreeOf_aeval_X_add_C_of_reflects_zero
    (h : ∀ r : R, algebraMap R A r = 0 ↔ r = 0)
    (α : σ → A) (j : σ) (P : MvPolynomial σ R) :
    degreeOf j (aeval (fun i ↦ X i + C (α i)) P) = degreeOf j P := by
  have hs : (map (algebraMap R A) P).support = P.support := by
    ext d
    simp [mem_support_iff, coeff_map, h]
  rw [aeval_X_add_C_eq_taylor_map, degreeOf_taylor, degreeOf_eq_sup,
    hs, ← degreeOf_eq_sup]

theorem aeval_X_add_C_reflects_zero_iff (α : σ → A) :
    (∀ P : MvPolynomial σ R, aeval (fun i ↦ X i + C (α i)) P = 0 ↔ P = 0) ↔
      ∀ r : R, algebraMap R A r = 0 ↔ r = 0 := by
  refine ⟨fun h r ↦ ?_, fun h ↦ aeval_X_add_C_eq_zero_iff_of_reflects_zero h α⟩
  simpa [aeval_X_add_C_eq_taylor_map, taylor_eq_zero_iff] using h (C r)

theorem degreeOf_aeval_X_add_C_eq_iff (α : σ → A) (j : σ) :
    (∀ P : MvPolynomial σ R, degreeOf j (aeval (fun i ↦ X i + C (α i)) P) = degreeOf j P) ↔
      ∀ r : R, algebraMap R A r = 0 ↔ r = 0 := by
  refine ⟨fun h r ↦ ⟨fun hr ↦ ?_, fun hr ↦ by rw [hr, map_zero]⟩,
    fun h ↦ degreeOf_aeval_X_add_C_of_reflects_zero h α j⟩
  by_contra hne
  have hdeg := (degreeOf_mul_X_eq_degreeOf_add_one_iff j (C r)).2 (by simpa using hne)
  have hc := h (C r * X j)
  simp [aeval_X_add_C_eq_taylor_map, hr, hdeg] at hc

end Algebra

/-- Translate twice and expand. No difference of points is needed. -/
theorem taylor_add_sum (α β : σ → R) (P : MvPolynomial σ R) :
    taylor (β + α) P = ∑ d ∈ (taylor α P).support, C (eval α (hasseDeriv d P)) *
      d.prod fun j n ↦ (X j + C (β j)) ^ n := by
  rw [← taylor_taylor]
  conv_lhs => rw [(taylor α P).as_sum, map_sum]
  simp [taylor_monomial, coeff_taylor]

/-- A larger summation set only introduces zero coefficients. -/
theorem taylor_add_sum_of_subset (α β : σ → R) (P : MvPolynomial σ R)
    (s : Finset (σ →₀ ℕ)) (hs : (taylor α P).support ⊆ s) :
    taylor (β + α) P = ∑ d ∈ s, C (eval α (hasseDeriv d P)) *
      d.prod fun j n ↦ (X j + C (β j)) ^ n := by
  refine (taylor_add_sum α β P).trans (Finset.sum_subset hs fun d _ hd ↦ ?_)
  simp [← coeff_taylor, notMem_support_iff.1 hd]

theorem eval_add_sum_of_subset (α x : σ → R) (P : MvPolynomial σ R)
    (s : Finset (σ →₀ ℕ)) (hs : (taylor α P).support ⊆ s) :
    eval (x + α) P = ∑ d ∈ s, eval α (hasseDeriv d P) * d.prod fun j n ↦ x j ^ n := by
  simpa [Finsupp.prod, eval_taylor, eval_monomial] using
    congrArg (eval x) (taylor_add_sum_of_subset α 0 P s hs)

theorem support_taylor_subset [DecidableEq σ] (α : σ → R) (r : σ →₀ ℕ)
    (P : MvPolynomial σ R) (hP : ∀ j, degreeOf j P ≤ r j) :
    (taylor α P).support ⊆ Finset.Iic r :=
  fun _ hd ↦ Finset.mem_Iic.2 fun j ↦
    (monomial_le_degreeOf j hd).trans ((degreeOf_taylor_le α j P).trans (hP j))

/-- Evaluation after mapping the coefficients to a second semiring. -/
theorem eval₂_add_sum_of_subset {A : Type*} [CommSemiring A] (f : R →+* A)
    (α x : σ → A) (P : MvPolynomial σ R)
    (s : Finset (σ →₀ ℕ)) (hs : (taylor α (map f P)).support ⊆ s) :
    eval₂ f (x + α) P = ∑ d ∈ s, eval₂ f α (hasseDeriv d P) * d.prod fun j n ↦ x j ^ n := by
  simpa only [hasseDeriv_map, eval_map] using eval_add_sum_of_subset α x (map f P) s hs

end CommSemiring

section CommRing

variable {A : Type*} [CommRing A]

/-- Translation by `α` as an algebra automorphism with inverse translation by `-α`. -/
noncomputable def taylorEquiv (α : σ → A) : MvPolynomial σ A ≃ₐ[A] MvPolynomial σ A where
  invFun := taylor (-α)
  left_inv P := by simp [taylor_taylor]
  right_inv P := by simp [taylor_taylor]
  __ := taylor α

@[simp]
theorem taylorEquiv_apply (α : σ → A) (P : MvPolynomial σ A) :
    taylorEquiv α P = taylor α P := rfl

@[simp]
theorem taylorEquiv_symm (α : σ → A) : (taylorEquiv α).symm = taylorEquiv (-α) :=
  AlgEquiv.ext fun _ ↦ rfl

theorem taylor_neg_taylor (α : σ → A) (P : MvPolynomial σ A) : taylor (-α) (taylor α P) = P :=
  (taylorEquiv α).symm_apply_apply P

theorem taylor_injective (α : σ → A) : Function.Injective (taylor α : MvPolynomial σ A → _) :=
  (taylorEquiv α).injective

/-- Translation restricts to a linear automorphism of the polynomials of bounded degree. -/
noncomputable def taylorRestrictDegreeEquiv (α : σ → A) (n : ℕ) :
    restrictDegree σ A n ≃ₗ[A] restrictDegree σ A n := by
  classical
  refine (taylorEquiv α).toLinearEquiv.ofSubmodules _ _ ?_
  ext P
  rw [Submodule.mem_map_equiv]
  change taylor (-α) P ∈ restrictDegree σ A n ↔ P ∈ restrictDegree σ A n
  simp only [mem_restrictDegree_iff_sup, ← degreeOf_def, degreeOf_taylor]

/-- Taylor expansion about `α`, retaining precisely the nonzero Taylor coefficients. -/
theorem eq_sum_support_taylor (α : σ → A) (P : MvPolynomial σ A) :
    P = ∑ d ∈ (taylor α P).support, C (eval α (hasseDeriv d P)) *
      d.prod fun j n ↦ (X j - C (α j)) ^ n := by
  simpa [sub_eq_add_neg] using taylor_add_sum α (-α) P

/-- Taylor expansion about `α`, summed over any finitely supported bound on the partial degrees. -/
theorem eq_sum_Iic_hasseDeriv [DecidableEq σ] (α : σ → A) (r : σ →₀ ℕ)
    (P : MvPolynomial σ A) (hP : ∀ j, degreeOf j P ≤ r j) :
    P = ∑ d ∈ Finset.Iic r, C (eval α (hasseDeriv d P)) *
      d.prod fun j n ↦ (X j - C (α j)) ^ n := by
  simpa [sub_eq_add_neg] using
    taylor_add_sum_of_subset α (-α) P _ (support_taylor_subset α r P hP)

/-- The value of a polynomial at `x` expressed using its Hasse derivatives at `α`. -/
theorem eval_eq_sum_Iic_hasseDeriv [DecidableEq σ] (α x : σ → A) (r : σ →₀ ℕ)
    (P : MvPolynomial σ A) (hP : ∀ j, degreeOf j P ≤ r j) :
    eval x P = ∑ d ∈ Finset.Iic r, eval α (hasseDeriv d P) *
      d.prod fun j n ↦ (x j - α j) ^ n := by
  simpa only [sub_add_cancel, Pi.sub_apply] using
    eval_add_sum_of_subset α (x - α) P _ (support_taylor_subset α r P hP)

end CommRing

end MvPolynomial
