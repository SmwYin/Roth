import ForMathlib
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.CharP.Algebra
import Roth.HasseDeriv
import Roth.GenWronskian

/- Regression checks for the ForMathlib review. Run this file with lake env lean. -/

namespace ForMathlibRegression

section
open MvPolynomial

-- Translation over a semiring, including the zero polynomial and arbitrary monomial orders.
example {σ : Type*} (m : MonomialOrder σ) (α : σ → ℕ) (P : MvPolynomial σ ℕ) (j : σ) :
    (taylor α P = 0 ↔ P = 0) ∧ degreeOf j (taylor α P) = degreeOf j P ∧
      m.leadingTerm (taylor α P) = m.leadingTerm P := by simp

-- Keep the original named argument for callers that specify the coefficient ring.
example (α : Bool → ℤ) (P : MvPolynomial Bool ℤ) :
    (taylor α P = 0 ↔ P = 0) ∧ degreeOf true (taylor α P) = degreeOf true P :=
  ⟨taylor_eq_zero_iff (A := ℤ) α P, degreeOf_taylor (A := ℤ) α true P⟩

-- The generic-point formula still gives the Taylor spelling without a second public lemma.
example {σ R : Type*} [CommSemiring R] (d : σ →₀ ℕ) (P : MvPolynomial σ R) :
    (taylor (X : σ → MvPolynomial σ R) (map C P)).coeff d = hasseDeriv d P := by
  rw [taylor_apply, ← coeff_aeval_X_add_C_X d P, aeval_def, aeval_def, eval₂_map]
  rfl

-- Evaluate after changing coefficients, or translate after changing coefficients.
example {σ R S : Type*} [CommSemiring R] [CommSemiring S] (f : R →+* S)
    (α : σ → R) (x : σ → S) (P : MvPolynomial σ R) :
    eval x (map f (taylor α P)) = eval₂ f (x + f ∘ α) P := by
  rw [eval_map, eval₂_taylor]

example {σ R S : Type*} [CommSemiring R] [CommSemiring S] (f : R →+* S)
    (α : σ → R) (P : MvPolynomial σ R) :
    map f (taylor α P) = taylor (f ∘ α) (map f P) := by simp

-- Even a non-injective renaming transports the center by precomposition.
example (α : Unit → ℕ) (P : MvPolynomial Bool ℕ) :
    taylor α (rename (fun _ ↦ ()) P) = rename (fun _ ↦ ()) (taylor (fun _ ↦ α ()) P) :=
  taylor_rename (fun _ ↦ ()) α P

-- Equal weights can identify distinct monomials. Their coefficients must add.
example :
    (weightedSubst (fun _ : Bool ↦ 1) (X true + X false : MvPolynomial Bool ℕ)).coeff 1 = 2 := by
  simp [weightedSubst]

example : weightedSubst (fun _ : Bool ↦ 1) (X true - X false : MvPolynomial Bool ℤ) = 0 := by
  simp [weightedSubst]

-- The family is finite, but its ambient variable type need not be.
example {σ : Type*} (φ : Bool → MvPolynomial σ ℕ) (h : LinearIndependent ℕ φ) :
    ∃ w : σ → ℕ, LinearIndependent ℕ fun i ↦ weightedSubst w (φ i) :=
  exists_linearIndependent_weightedSubst h

example {k : ℕ} : Set.InjOn (Finsupp.weight (fun j : ℕ ↦ k ^ (2 * j)) : (ℕ →₀ ℕ) →+ ℕ)
    {d | ∀ j, d j < k} :=
  Finsupp.injOn_weight_pow (e := fun j ↦ 2 * j) fun _ _ h ↦
    Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2) h

example (D : Bool → ℕ →₀ ℕ) (φ : Bool → MvPolynomial ℕ ℤ) :
    genWronskian D φ = (Matrix.of fun i j ↦ hasseDeriv (D i) (φ j)).det := rfl

example {σ R S : Type*} [CommRing R] [CommRing S] (f : R →+* S)
    (D : Bool → σ →₀ ℕ) (φ : Bool → MvPolynomial σ R) :
    genWronskian D (fun i ↦ map f (φ i)) = map f (genWronskian D φ) := by
  rw [← map_genWronskian]

example {σ R : Type*} [CommRing R] [IsDomain R] {p l : ℕ} [CharP R p]
    {φ : Fin l → MvPolynomial σ R} {w : σ → ℕ} {s : Set (σ →₀ ℕ)}
    (hw : Set.InjOn (Finsupp.weight w) s) (hφ : ∀ i, φ i ∈ restrictSupport R s)
    (hd : ∀ i, (weightedSubst w (φ i)).natDegree < p) :
    LinearIndependent R φ ↔
      ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0 :=
  linearIndependent_iff_exists_genWronskian_ne_zero_of_weight hw hφ (CharP.natCast_injOn_Iio R p) hd

-- Swapping two multi-indices still typechecks. Check both orders on unequal indices.
example :
    let k : Bool →₀ ℕ := Finsupp.single true 4 + Finsupp.single false 3
    let d : Bool →₀ ℕ := Finsupp.single true 1 + Finsupp.single false 1
    k.choose d = 12 ∧ d.choose k = 0 := by
  dsimp only
  rw [Finsupp.choose_eq_prod_of_support_subset _ _ (Finset.subset_univ _),
    Finsupp.choose_eq_prod_of_support_subset _ _ (Finset.subset_univ _)]
  simp [Finsupp.single_apply, Nat.choose_eq_zero_iff]

-- The order of the arguments in the derivative itself is unchanged.
example : hasseDeriv (Finsupp.single true 1) (monomial (Finsupp.single true 4) (1 : ℕ)) =
    monomial (Finsupp.single true 3) 4 := by
  simp [← Finsupp.single_tsub]

-- The Roth adapters retain the former specializations.
example (d k : Bool →₀ ℕ) : k.choose d = ∏ j, (k j).choose (d j) :=
  hasseCoeff_eq_prod d k

example (k μ : ℕ) :
    ∃ (s : Finset (Bool →₀ ℕ)) (c : (Bool →₀ ℕ) → Polynomial ℕ), (∀ d ∈ s, d.degree ≤ μ) ∧
      ∀ P : MvPolynomial Bool ℕ, Polynomial.hasseDeriv μ (Roth.kroneckerSubst k P) =
        ∑ d ∈ s, c d * Roth.kroneckerSubst k (hasseDeriv d P) :=
  Roth.exists_hasseDeriv_kroneckerSubst_eq_sum Bool ℕ k μ

end

section
open Polynomial

-- The Wronskian helper stays private. The original Roth implication is still available.
assert_not_exists linearIndependent_update_sub_smul_iff

example {R V ι : Type*} [Ring R] [AddCommGroup V] [Module R V] [DecidableEq ι]
    {φ : ι → V} {i j : ι} (h : i ≠ j) (c : R) (hφ : LinearIndependent R φ) :
    LinearIndependent R (Function.update φ j (φ j - c • φ i)) :=
  Roth.linearIndependent_update_sub_smul h c hφ

example {R S : Type*} [CommRing R] [CommRing S] {l : ℕ} (f : R →+* S) (φ : Fin l → R[X]) :
    hasseWronskian (fun i ↦ (φ i).map f) = (hasseWronskian φ).map f := by simp

-- Reducing to the pair first and moving the map first give the same normal form.
example {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (φ : Fin 2 → R[X]) :
    hasseWronskian (fun i ↦ (φ i).map f) = (wronskian (φ 0) (φ 1)).map f := by simp

example {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (φ : Fin 2 → R[X]) :
    hasseWronskian (fun i ↦ (φ i).map f) = (wronskian (φ 0) (φ 1)).map f := by
  rw [hasseWronskian_fin_two, wronskian_map]

example {R : Type*} [CommRing R] [IsDomain R] {p l : ℕ} [CharP R p] {φ : Fin l → R[X]}
    (hd : ∀ i, (φ i).natDegree < p) :
    hasseWronskian φ = 0 ↔ ¬ LinearIndependent R φ :=
  hasseWronskian_eq_zero_iff_of_charP hd

-- Sharpness of the strict bound. At degree p the criterion can fail.
example : LinearIndependent (ZMod 2) ![(1 : (ZMod 2)[X]), X ^ 2] ∧
    hasseWronskian ![(1 : (ZMod 2)[X]), X ^ 2] = 0 := by
  constructor
  · refine Fintype.linearIndependent_iff.mpr fun c hc i ↦ ?_
    rw [Fin.sum_univ_two] at hc
    fin_cases i
    · simpa [coeff_X_pow] using congrArg (fun f : (ZMod 2)[X] ↦ f.coeff 0) hc
    · simpa [coeff_X_pow, coeff_one] using congrArg (fun f : (ZMod 2)[X] ↦ f.coeff 2) hc
  · simp [wronskian, derivative_pow, show (2 : ZMod 2) = 0 by decide]

end

end ForMathlibRegression
