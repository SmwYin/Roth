/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import ForMathlib.Algebra.MvPolynomial.Taylor
public import Mathlib.RingTheory.MvPolynomial.MonomialOrder

/-!
# Leading terms under translation

A monomial order refines the coordinatewise order. Translation can only lower an exponent
and leaves each maximal coefficient unchanged, so it preserves the leading term.
-/

@[expose] public section

namespace MonomialOrder

open MvPolynomial

variable {σ R : Type*} [CommSemiring R] (m : MonomialOrder σ)

private theorem coeff_taylor_degree (α : σ → R) (P : MvPolynomial σ R) :
    (taylor α P).coeff (m.degree P) = P.coeff (m.degree P) := by
  by_cases hp : P = 0
  · simp [hp]
  apply coeff_taylor_of_maximal _ α
  refine ⟨m.degree_mem_support hp, fun e he h ↦ ?_⟩
  exact le_of_eq (m.toSyn.injective (le_antisymm (m.le_degree he) (m.toSyn_monotone h)))

/-- Translation preserves the leading exponent for any monomial order. -/
@[simp]
theorem degree_taylor (α : σ → R) (P : MvPolynomial σ R) :
    m.degree (taylor α P) = m.degree P := by
  by_cases hp : P = 0
  · simp [hp]
  apply m.toSyn.injective
  refine le_antisymm (m.degree_le_iff.mpr fun d hd ↦ ?_) (m.le_degree ?_)
  · by_contra! h
    apply mem_support_taylor.mp hd
    rw [hasseDeriv_eq_zero_of_forall_not_le, map_zero]
    exact fun e he hde ↦ h.not_ge ((m.toSyn_monotone hde).trans (m.le_degree he))
  · rw [mem_support_iff, m.coeff_taylor_degree]
    exact m.coeff_degree_ne_zero_iff.mpr hp

/-- Translation preserves the leading coefficient for any monomial order. -/
@[simp]
theorem leadingCoeff_taylor (α : σ → R) (P : MvPolynomial σ R) :
    m.leadingCoeff (taylor α P) = m.leadingCoeff P := by
  rw [leadingCoeff, m.degree_taylor, m.coeff_taylor_degree, leadingCoeff]

@[simp]
theorem leadingTerm_taylor (α : σ → R) (P : MvPolynomial σ R) :
    m.leadingTerm (taylor α P) = m.leadingTerm P := by
  simp [leadingTerm]

end MonomialOrder
