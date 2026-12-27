/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import Mathlib.LinearAlgebra.Vandermonde

/-!
# Vandermonde determinants with polynomial columns

The determinant of a polynomial evaluation matrix factors into a Vandermonde determinant
and a product of coefficients. Applying this formula to falling factorials gives a binomial
determinant identity over commutative rings, including rings in which a row factorial vanishes.
-/

@[expose] public section

open scoped Polynomial

namespace Matrix

/-- If column `j` evaluates a polynomial of degree at most `j`, the determinant is the
Vandermonde determinant times the product of the coefficients of `X ^ j` in those polynomials. -/
theorem det_eval_of_natDegree_le {R : Type*} [CommRing R] {l : ℕ}
    (v : Fin l → R) (p : Fin l → R[X]) (hp : ∀ j, (p j).natDegree ≤ j) :
    (of fun i j : Fin l ↦ (p j).eval (v i)).det =
      (vandermonde v).det * ∏ j, (p j).coeff j := by
  rw [eval_matrixOfPolynomials_eq_vandermonde_mul_matrixOfPolynomials v p hp, det_mul,
    det_of_isUpperTriangular (matrixOfPolynomials_isUpperTriangular p hp)]
  rfl

/-- Multiplying the binomial determinant by the row factorials gives the Vandermonde
product. The identity holds even when some factorials vanish in `R`. -/
theorem factorial_mul_det_choose {R : Type*} [CommRing R] {l : ℕ} (d : Fin l → ℕ) :
    (∏ μ : Fin l, ((μ : ℕ).factorial : R)) *
      (of fun μ ν : Fin l ↦ ((d ν).choose μ : R)).det =
    ∏ i : Fin l, ∏ j ∈ Finset.Ioi i, ((d j : R) - d i) := by
  -- Map the integer falling factorials to avoid assuming that R has no zero divisors.
  have hc (j : ℕ) : (descPochhammer ℤ j).coeff j = 1 := by
    simpa [Polynomial.Monic.def, Polynomial.leadingCoeff] using monic_descPochhammer ℤ j
  have h := det_eval_of_natDegree_le (fun i ↦ (d i : R))
    (fun j ↦ (descPochhammer ℤ j).map (Int.castRingHom R)) fun j ↦
      Polynomial.natDegree_map_le.trans (descPochhammer_natDegree ℤ j).le
  simp only [Polynomial.coeff_map, hc, map_one, Finset.prod_const_one, mul_one] at h
  rw [← det_transpose, ← det_mul_row]
  simpa only [transpose_apply, of_apply, descPochhammer_map, descPochhammer_eval_eq_descFactorial,
    Nat.descFactorial_eq_factorial_mul_choose, Nat.cast_mul, det_vandermonde] using h

/-- The binomial determinant formula with division requires only the factorials of the
row indices to be nonzero. -/
theorem det_choose_of_factorial_ne_zero {K : Type*} [Field K] {l : ℕ} (d : Fin l → ℕ)
    (h : ∀ i : Fin l, ((i : ℕ).factorial : K) ≠ 0) :
    (of fun μ ν : Fin l ↦ ((d ν).choose μ : K)).det =
      (∏ μ : Fin l, ((μ : ℕ).factorial : K)⁻¹) *
        ∏ i : Fin l, ∏ j ∈ Finset.Ioi i, ((d j : K) - d i) := by
  rw [← factorial_mul_det_choose d, Finset.prod_inv_distrib, inv_mul_cancel_left₀]
  exact Finset.prod_ne_zero_iff.mpr fun i _ ↦ h i

/-- The binomial determinant is a Vandermonde determinant divided by the product of the
factorials of the row indices. -/
theorem det_choose_eq {K : Type*} [Field K] [CharZero K] {l : ℕ} (d : Fin l → ℕ) :
    (of fun μ ν : Fin l ↦ ((d ν).choose μ : K)).det =
      (∏ μ : Fin l, ((μ : ℕ).factorial : K)⁻¹) *
        ∏ i : Fin l, ∏ j ∈ Finset.Ioi i, ((d j : K) - d i) :=
  det_choose_of_factorial_ne_zero d fun i ↦ Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero i)

end Matrix
