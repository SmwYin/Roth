/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/

import ForMathlib.RingTheory.MvPolynomial.Wronskian
import Roth.Wronskian

/-!
# Generalized Wronskians

Re-export the multivariate results under their original names for use in the separation lemma.
-/

namespace MvPolynomial

variable {σ R : Type*} [Fintype σ] [CommSemiring R]

/-- The exponent of the image of a monomial under Kronecker substitution. -/
noncomputable abbrev kroneckerExp (k : ℕ) : (σ →₀ ℕ) →+ ℕ :=
  Finsupp.weight (kroneckerWeights σ k)

@[simp]
theorem kroneckerSubst_monomial (k : ℕ) (d : σ →₀ ℕ) (a : R) :
    kroneckerSubst k (monomial d a) = Polynomial.C a * Polynomial.X ^ kroneckerExp k d :=
  weightedSubst_monomial _ _ _

variable (σ R) in
/-- The Hasse chain rule specialized to Kronecker substitution. -/
theorem exists_hasseDeriv_kroneckerSubst_eq_sum (k μ : ℕ) :
    ∃ (s : Finset (σ →₀ ℕ)) (c : (σ →₀ ℕ) → Polynomial R), (∀ d ∈ s, d.degree ≤ μ) ∧
      ∀ P : MvPolynomial σ R, Polynomial.hasseDeriv μ (kroneckerSubst k P) =
        ∑ d ∈ s, c d * kroneckerSubst k (hasseDeriv d P) :=
  exists_hasseDeriv_aeval_eq_sum (fun j ↦ Polynomial.X ^ kroneckerWeights σ k j) μ

end MvPolynomial

namespace Roth

export MvPolynomial (genWronskian map_genWronskian rename_genWronskian kroneckerSubst
  kroneckerExp kroneckerSubst_monomial kroneckerExp_injOn coeff_kroneckerSubst
  kroneckerSubst_eq_zero_iff linearIndependent_kroneckerSubst
  exists_hasseDeriv_kroneckerSubst_eq_sum exists_genWronskian_ne_zero)

end Roth
