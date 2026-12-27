import Mathlib.RingTheory.DividedPowerAlgebra.Init
import ForMathlib.Data.Nat.Choose.Finsupp

/- A use of the public coefficient API independent of Hasse derivatives.
   See the multiplication rule in https://stacks.math.columbia.edu/tag/07H4. -/

namespace H01

open DividedPowerAlgebra

variable {σ : Type*}

variable (R : Type*) [CommSemiring R] {M : Type*} [AddCommMonoid M] [Module R M]

private noncomputable def monomial (x : σ → M) (d : σ →₀ ℕ) : DividedPowerAlgebra R M :=
  d.prod fun i n ↦ dp R n (x i)

-- Multiplying two divided power monomials gives exactly the multi-index binomial factor.
example (x : σ → M) (d e : σ →₀ ℕ) :
    monomial R x d * monomial R x e = (d + e).choose d • monomial R x (d + e) := by
  classical
  let s := d.support ∪ e.support
  have expand (p : σ →₀ ℕ) (hp : p.support ⊆ s) :
      monomial R x p = ∏ i ∈ s, dp R (p i) (x i) :=
    p.prod_of_support_subset hp _ fun _ _ ↦ dp_zero
  have hd : d.support ⊆ s := Finset.subset_union_left
  rw [expand d hd, expand e Finset.subset_union_right, expand (d + e) Finsupp.support_add,
    ← Finset.prod_mul_distrib, Finsupp.choose_eq_prod_of_support_subset _ _ hd]
  simp only [Finsupp.add_apply, dp_mul, nsmul_eq_mul, Nat.cast_prod, Finset.prod_mul_distrib]

end H01
