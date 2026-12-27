import ForMathlib.Data.Nat.Choose.Finsupp

/-! Evidence for `MvPolynomial.hasseCoeff`:
1. `Finsupp.choose k d` (top index first, as in `Nat.choose`) agrees definitionally
   with the original formula for `hasseCoeff d k`.
2. the upper index can be weakened to an arbitrary function `σ → ℕ` (the product is over
   `d.support` only), and the vanishing lemma still compiles. -/

namespace Original

variable {σ : Type*}

private def hasseCoeff (d k : σ →₀ ℕ) : ℕ := d.prod fun j ↦ (k j).choose

example (d k : σ →₀ ℕ) : k.choose d = hasseCoeff d k := rfl

example (d k : σ →₀ ℕ) : hasseCoeff d k = 0 ↔ ¬d ≤ k := k.choose_eq_zero_iff d

end Original

namespace Weaken

variable {σ : Type*}

/-- Upper index weakened to a plain function. -/
def hasseCoeff' (d : σ →₀ ℕ) (k : σ → ℕ) : ℕ := d.prod fun j ↦ (k j).choose

example (d k : σ →₀ ℕ) : hasseCoeff' d k = k.choose d := rfl

theorem hasseCoeff'_eq_zero_iff (d : σ →₀ ℕ) (k : σ → ℕ) :
    hasseCoeff' d k = 0 ↔ ∃ j, k j < d j := by
  simp only [hasseCoeff', Finsupp.prod, Finset.prod_eq_zero_iff, Nat.choose_eq_zero_iff,
    Finsupp.mem_support_iff]
  exact ⟨fun ⟨j, _, h⟩ ↦ ⟨j, h⟩, fun ⟨j, h⟩ ↦ ⟨j, by omega, h⟩⟩

end Weaken
