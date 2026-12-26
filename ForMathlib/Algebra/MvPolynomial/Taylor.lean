/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import ForMathlib.Algebra.MvPolynomial.HasseDeriv
public import Mathlib.Data.Finsupp.Interval

/-!
# Taylor expansion of multivariate polynomials

Translation by `α` sends each variable `X i` to `X i + C (α i)`. Its coefficient formula
`MvPolynomial.coeff_taylor` identifies the coefficients with the Hasse derivatives at `α`.
This specializes `MvPolynomial.coeff_aeval_X_add_C` to translations in the coefficient ring.

Over a commutative ring, translation by `-α` recovers the original polynomial. This gives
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

/-- The coefficient of `Y^d` in `P(X + Y)` is the polynomial `hasseDeriv d P` in `X`. -/
theorem coeff_taylor_X_map_C (d : σ →₀ ℕ) (P : MvPolynomial σ R) :
    (taylor (X : σ → MvPolynomial σ R) (map C P)).coeff d = hasseDeriv d P := by
  rw [coeff_taylor, hasseDeriv_map, eval_map, eval₂_eta]

theorem eval_taylor (α x : σ → R) (P : MvPolynomial σ R) :
    eval x (taylor α P) = eval (x + α) P := by
  simp [taylor, aeval_def, ← eval_assoc, Function.comp_def, Pi.add_def]

theorem taylor_taylor (α β : σ → R) (P : MvPolynomial σ R) :
    taylor α (taylor β P) = taylor (α + β) P := by
  simp [taylor, comp_aeval_apply, add_assoc]

@[simp]
theorem taylor_zero (P : MvPolynomial σ R) : taylor 0 P = P := by
  simp [taylor, aeval_X_left_apply]

theorem taylor_map {S : Type*} [CommSemiring S] (f : R →+* S) (α : σ → R)
    (P : MvPolynomial σ R) : taylor (f ∘ α) (map f P) = map f (taylor α P) := by
  simp [taylor, aeval_def, map_eval₂, Function.comp_def]

theorem taylor_rename {τ : Type*} (f : σ → τ) (α : τ → R) (P : MvPolynomial σ R) :
    taylor α (rename f P) = rename f (taylor (α ∘ f) P) := by
  simp [taylor, rename_eq_aeval, comp_aeval_apply]

theorem degreeOf_taylor_le (α : σ → R) (j : σ) (P : MvPolynomial σ R) :
    degreeOf j (taylor α P) ≤ degreeOf j P := by
  refine degreeOf_le_iff.2 fun e he ↦ not_lt.1 fun h ↦ ?_
  exact mem_support_taylor.1 he (by rw [hasseDeriv_eq_zero_of_degreeOf_lt h, map_zero])

end CommSemiring

section CommRing

variable {A : Type*} [CommRing A]

theorem taylor_neg_taylor (α : σ → A) (P : MvPolynomial σ A) : taylor (-α) (taylor α P) = P := by
  simp [taylor_taylor]

theorem taylor_injective (α : σ → A) : Function.Injective (taylor α : MvPolynomial σ A → _) :=
  Function.LeftInverse.injective (taylor_neg_taylor α)

@[simp]
theorem taylor_eq_zero_iff (α : σ → A) (P : MvPolynomial σ A) : taylor α P = 0 ↔ P = 0 :=
  (taylor_injective α).eq_iff' (map_zero _)

@[simp]
theorem degreeOf_taylor (α : σ → A) (j : σ) (P : MvPolynomial σ A) :
    degreeOf j (taylor α P) = degreeOf j P := by
  refine le_antisymm (degreeOf_taylor_le α j P) ?_
  simpa [taylor_neg_taylor] using degreeOf_taylor_le (-α) j (taylor α P)

/-- Taylor expansion about `α`, retaining precisely the nonzero Taylor coefficients. -/
theorem eq_sum_support_taylor (α : σ → A) (P : MvPolynomial σ A) :
    P = ∑ d ∈ (taylor α P).support, C (eval α (hasseDeriv d P)) *
      d.prod fun j n ↦ (X j - C (α j)) ^ n := by
  calc
    P = taylor (-α) (taylor α P) := (taylor_neg_taylor α P).symm
    _ = _ := by
      conv_lhs => rw [(taylor α P).as_sum, map_sum]
      simp [taylor_monomial, coeff_taylor, sub_eq_add_neg]

/-- Taylor expansion about `α`, summed over any finitely supported bound on the partial degrees. -/
theorem eq_sum_Iic_hasseDeriv [DecidableEq σ] (α : σ → A) (r : σ →₀ ℕ)
    (P : MvPolynomial σ A) (hP : ∀ j, degreeOf j P ≤ r j) :
    P = ∑ d ∈ Finset.Iic r, C (eval α (hasseDeriv d P)) *
      d.prod fun j n ↦ (X j - C (α j)) ^ n := by
  have hs : (taylor α P).support ⊆ Finset.Iic r := fun d hd ↦
    Finset.mem_Iic.2 fun j ↦ (monomial_le_degreeOf j hd).trans (by simpa using hP j)
  refine (eq_sum_support_taylor α P).trans (Finset.sum_subset hs fun d _ hd ↦ ?_)
  simp [← coeff_taylor, notMem_support_iff.1 hd]

/-- The value of a polynomial at `x` expressed using its Hasse derivatives at `α`. -/
theorem eval_eq_sum_Iic_hasseDeriv [DecidableEq σ] (α x : σ → A) (r : σ →₀ ℕ)
    (P : MvPolynomial σ A) (hP : ∀ j, degreeOf j P ≤ r j) :
    eval x P = ∑ d ∈ Finset.Iic r, eval α (hasseDeriv d P) *
      d.prod fun j n ↦ (x j - α j) ^ n := by
  simpa [Finsupp.prod] using congrArg (eval x) (eq_sum_Iic_hasseDeriv α r P hP)

end CommRing

end MvPolynomial
