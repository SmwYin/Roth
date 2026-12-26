/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/

import ForMathlib.Algebra.MvPolynomial.Taylor
import Roth.Box

/-!
# Taylor expansion over a box of multi-indices

The finite-variable forms used in Sections 4 and 7 of the proof follow by writing
`Roth.box r` as the interval below the finitely supported function corresponding to `r`.
-/

namespace MvPolynomial

variable {σ A : Type*} [CommRing A]

/-- Taylor expansion over a box containing all exponents of `P`. -/
theorem eq_sum_box_hasseDeriv [Fintype σ] [DecidableEq σ] (α : σ → A) (r : σ → ℕ)
    (P : MvPolynomial σ A) (hP : ∀ j, degreeOf j P ≤ r j) :
    P = ∑ d ∈ Roth.box r, C (eval α (hasseDeriv d P)) * ∏ j, (X j - C (α j)) ^ d j := by
  simpa [Roth.box] using eq_sum_Iic_hasseDeriv α (Finsupp.equivFunOnFinite.symm r) P hP

/-- Taylor expansion over a box, evaluated at `x`. -/
theorem eval_eq_sum_box [Fintype σ] [DecidableEq σ] (α x : σ → A) (r : σ → ℕ) (P : MvPolynomial σ A)
    (hP : ∀ j, degreeOf j P ≤ r j) :
    eval x P = ∑ d ∈ Roth.box r, eval α (hasseDeriv d P) * ∏ j, (x j - α j) ^ d j := by
  simpa [Roth.box] using eval_eq_sum_Iic_hasseDeriv α x (Finsupp.equivFunOnFinite.symm r) P hP

end MvPolynomial
