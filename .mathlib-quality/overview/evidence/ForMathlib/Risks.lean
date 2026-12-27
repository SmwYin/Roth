import ForMathlib
import Roth.GenWronskian
open MvPolynomial
set_option pp.universes true
universe u v
variable {σ : Type u} {R : Type v} [CommRing R] [Fintype σ] {l : ℕ}

example (d k : σ →₀ ℕ) : k.choose d = d.prod fun j ↦ (k j).choose := rfl
example (f : Fin l → Polynomial R) : Polynomial.hasseWronskian f =
    (Matrix.of fun i j : Fin l ↦ Polynomial.hasseDeriv i (f j)).det := rfl
example (D : Fin l → σ →₀ ℕ) (f : Fin l → MvPolynomial σ R) :
    genWronskian D f = (Matrix.of fun i j ↦ hasseDeriv (D i) (f j)).det := rfl
example (k : ℕ) : kroneckerExp (σ := σ) k =
    Finsupp.weight (fun j ↦ k ^ (Fintype.equivFin σ j : ℕ)) := rfl
example (k : ℕ) : kroneckerSubst (σ := σ) (R := R) k =
    aeval (fun j ↦ Polynomial.X ^ k ^ (Fintype.equivFin σ j : ℕ)) := rfl

#synth CommRing (Polynomial R)
#synth CommRing (MvPolynomial σ R)
#synth CoeFun (MvPolynomial σ R →ₐ[R] Polynomial R) _
#synth CoeFun ((σ →₀ ℕ) →+ ℕ) _
#synth CoeFun (MvPolynomial σ R →ₗ[R] MvPolynomial σ R) _
#check @Finsupp.choose.{0}
#check @Finsupp.choose.{1}
#check @Finsupp.choose
#check @MvPolynomial.hasseDeriv.{0, 0}
#check @MvPolynomial.hasseDeriv.{1, 1}
#check @MvPolynomial.hasseDeriv
#check @MvPolynomial.taylor.{0, 0}
#check @MvPolynomial.taylor.{1, 1}
#check @MvPolynomial.taylor
#check @Polynomial.hasseWronskian.{0}
#check @Polynomial.hasseWronskian.{1}
#check @Polynomial.hasseWronskian
#check @MvPolynomial.genWronskian.{0, 0, 0}
#check @MvPolynomial.genWronskian.{1, 1, 1}
#check @MvPolynomial.genWronskian
#check @MvPolynomial.kroneckerSubst.{0, 0}
#check @MvPolynomial.kroneckerSubst.{1, 1}
#check @MvPolynomial.kroneckerSubst
#check @MvPolynomial.kroneckerExp.{0}
#check @MvPolynomial.kroneckerExp.{1}
#check @MvPolynomial.kroneckerExp
