import Roth.Taylor
import Mathlib.Algebra.MvPolynomial.Monad

namespace MvPolynomial

variable {σ R S : Type*} [CommSemiring R] [CommSemiring S]

-- (1) Check the proof with Monad imported, where simp can also rewrite aeval to bind₁.
example (f : R →+* S) (α : σ → R) (P : MvPolynomial σ R) :
    map f (taylor α P) = taylor (f ∘ α) (map f P) := by
  simp only [taylor_apply, aeval_def, algebraMap_eq, map_eval₂, Function.comp_def, map_add, map_X,
    map_C]

-- (1b) robust proof via mathlib's map_bind₁
example (f : R →+* S) (α : σ → R) (P : MvPolynomial σ R) :
    taylor (fun j ↦ f (α j)) (map f P) = map f (taylor α P) := by
  simp [taylor, map_bind₁]

-- (2) Without the new simp rule, the original direction needs an explicit rewrite.
example (f : R →+* S) (α : σ → R) (P : MvPolynomial σ R) :
    taylor (fun j ↦ f (α j)) (map f P) = map f (taylor α P) := by
  fail_if_success simp [-map_taylor]
  exact (map_taylor f α P).symm

-- (3) mathlib-only composition: taylor is bind₁ by rfl, then map_bind₁ + simp
example (f : R →+* S) (α : σ → R) (P : MvPolynomial σ R) :
    map f (bind₁ (fun j ↦ X j + C (α j)) P) =
      bind₁ (fun j ↦ X j + C (f (α j))) (map f P) := by
  rw [map_bind₁]; simp

example (α : σ → R) (P : MvPolynomial σ R) :
    taylor α P = bind₁ (fun j ↦ X j + C (α j)) P := rfl

-- (4) The public rule has the same orientation as Polynomial.map_taylor.
example (f : R →+* S) (α : σ → R) (P : MvPolynomial σ R) :
    map f (taylor α P) = taylor (f ∘ α) (map f P) :=
  map_taylor f α P

-- (5) the simp-lemma (4) fires and closes the project form by itself
example (f : R →+* S) (α : σ → R) (P : MvPolynomial σ R) :
    taylor (fun j ↦ f (α j)) (map f P) = map f (taylor α P) := by
  simp [Function.comp_def]

-- (6) bundled ring-hom companion
theorem map_comp_taylor (f : R →+* S) (α : σ → R) :
    (map f).comp (taylor α : MvPolynomial σ R →ₐ[R] MvPolynomial σ R).toRingHom =
      (taylor (f ∘ α) : MvPolynomial σ S →ₐ[S] MvPolynomial σ S).toRingHom.comp (map f) :=
  RingHom.ext fun P ↦ map_taylor f α P

end MvPolynomial
