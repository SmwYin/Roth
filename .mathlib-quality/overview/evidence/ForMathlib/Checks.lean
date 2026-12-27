/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Proofs adapted for this review from the work of Ramin Takloo-Bighash and Samuel Yin.
-/
import ForMathlib
import Mathlib.Algebra.Polynomial.Taylor
import Mathlib.Algebra.Polynomial.Div
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.Order.Preorder.Finite
import Mathlib.Data.Nat.Choose.Vandermonde
import Roth.Wronskian
namespace ForMathlibReview
open MvPolynomial

section Kronecker
variable {σ ι R : Type*} [CommSemiring R]

/-- A weighted substitution needs no enumeration of the variables. -/
noncomputable def subst (w : σ → ℕ) : MvPolynomial σ R →ₐ[R] Polynomial R :=
  aeval fun j ↦ Polynomial.X ^ w j

theorem subst_monomial (w : σ → ℕ) (d : σ →₀ ℕ) (a : R) :
    subst w (monomial d a) = Polynomial.C a * Polynomial.X ^ Finsupp.weight w d := by
  simp [subst, aeval_monomial, Finsupp.weight_apply, Finsupp.sum, Finsupp.prod,
    ← pow_mul, mul_comm, ← Finset.prod_pow_eq_pow_sum]

theorem coeff_subst {w : σ → ℕ} {s : Set (σ →₀ ℕ)} (hw : Set.InjOn (Finsupp.weight w) s)
    {P : MvPolynomial σ R} (hP : P ∈ restrictSupport R s) {d : σ →₀ ℕ} (hd : d ∈ s) :
    (subst w P).coeff (Finsupp.weight w d) = P.coeff d := by
  conv_lhs => rw [P.as_sum]
  rw [map_sum, Polynomial.finsetSum_coeff]
  simp_rw [subst_monomial, Polynomial.coeff_C_mul_X_pow]
  rw [Finset.sum_eq_single d]
  · simp
  · intro e he hed
    exact ite_eq_right fun h ↦ hed (hw ((mem_restrictSupport_iff R).mp hP he) hd h.symm)
  · intro hdP
    simp [notMem_support_iff.1 hdP]

theorem subst_injOn {w : σ → ℕ} {s : Set (σ →₀ ℕ)} (hw : Set.InjOn (Finsupp.weight w) s) :
    Set.InjOn (subst (R := R) w) (restrictSupport R s) := by
  intro P hP Q hQ heq
  ext d
  by_cases hd : d ∈ s
  · rw [← coeff_subst hw hP hd, ← coeff_subst hw hQ hd, heq]
  · rw [notMem_support_iff.mp (fun h ↦ hd ((mem_restrictSupport_iff R).mp hP h)),
        notMem_support_iff.mp (fun h ↦ hd ((mem_restrictSupport_iff R).mp hQ h))]

theorem linearIndependent_subst {w : σ → ℕ} {s : Set (σ →₀ ℕ)}
    (hw : Set.InjOn (Finsupp.weight w) s) {φ : ι → MvPolynomial σ R}
    (hφ : ∀ i, φ i ∈ restrictSupport R s) (h : LinearIndependent R φ) :
    LinearIndependent R fun i ↦ subst w (φ i) := by
  apply h.map_injOn (subst w).toLinearMap
  apply (subst_injOn hw).mono
  change Submodule.span R (Set.range φ) ≤ restrictSupport R s
  exact Submodule.span_le.mpr <| Set.range_subset_iff.mpr hφ

theorem linearIndependent_kroneckerSubst [Fintype σ] {k : ℕ} {φ : ι → MvPolynomial σ R}
    (hφ : ∀ i j, degreeOf j (φ i) < k) (h : LinearIndependent R φ) :
    LinearIndependent R fun i ↦ kroneckerSubst k (φ i) := by
  apply linearIndependent_subst (w := fun j ↦ k ^ (Fintype.equivFin σ j : ℕ))
    (s := {d | ∀ j, d j < k}) kroneckerExp_injOn _ h
  exact fun i ↦ (mem_restrictSupport_iff R).mpr fun d hd j ↦
    (monomial_le_degreeOf j hd).trans_lt (hφ i j)

end Kronecker

section Determinant

private theorem factorial_mul_det_choose_int {l : ℕ} (d : Fin l → ℕ) :
    (∏ μ : Fin l, ((μ : ℕ).factorial : ℤ)) *
      (Matrix.of fun μ ν : Fin l ↦ ((d ν).choose μ : ℤ)).det =
    ∏ i : Fin l, ∏ j ∈ Finset.Ioi i, ((d j : ℤ) - d i) := by
  rw [← Matrix.det_mul_column, ← Matrix.det_vandermonde (fun i ↦ (d i : ℤ)),
    Matrix.det_eval_matrixOfPolynomials_eq_det_vandermonde (fun i ↦ (d i : ℤ))
      (fun j ↦ descPochhammer ℤ j) (fun i ↦ descPochhammer_natDegree ℤ _)
      (fun i ↦ monic_descPochhammer ℤ _), ← Matrix.det_transpose]
  congr 1
  ext μ ν
  simp [descPochhammer_eval_eq_descFactorial, Nat.descFactorial_eq_factorial_mul_choose]

theorem factorial_mul_det_choose {R : Type*} [CommRing R] {l : ℕ} (d : Fin l → ℕ) :
    (∏ μ : Fin l, ((μ : ℕ).factorial : R)) *
      (Matrix.of fun μ ν : Fin l ↦ ((d ν).choose μ : R)).det =
    ∏ i : Fin l, ∏ j ∈ Finset.Ioi i, ((d j : R) - d i) := by
  simpa only [map_mul, map_prod, RingHom.map_det, RingHom.mapMatrix_apply,
    Matrix.map, Matrix.of_apply, map_natCast, map_sub] using
    congrArg (Int.castRingHom R) (factorial_mul_det_choose_int d)

theorem distinct_degrees {R : Type*} [CommRing R] [IsDomain R]
    {l : ℕ} {φ : Fin l → Polynomial R} (hφ : ∀ ν, φ ν ≠ 0)
    (hd : Function.Injective fun ν ↦ ((φ ν).natDegree : R)) :
    Polynomial.hasseWronskian φ ≠ 0 := by
  intro h0
  have h := Polynomial.coeff_hasseWronskian_sum_natDegree_sub φ
  rw [h0, Polynomial.coeff_zero, eq_comm, mul_eq_zero] at h
  have hdet := h.resolve_left (Finset.prod_ne_zero_iff.mpr fun i _ ↦
    Polynomial.leadingCoeff_ne_zero.mpr (hφ i))
  have key := factorial_mul_det_choose (R := R) fun i ↦ (φ i).natDegree
  rw [hdet, mul_zero] at key
  rw [← Matrix.det_vandermonde (fun i ↦ ((φ i).natDegree : R))] at key
  exact (Matrix.det_vandermonde_ne_zero_iff.mpr hd) key.symm

end Determinant

section Rows
variable {σ R ι : Type*} [Fintype ι] [DecidableEq ι] [CommRing R]

noncomputable def wr (D : ι → σ →₀ ℕ) (φ : ι → MvPolynomial σ R) : MvPolynomial σ R :=
  (Matrix.of fun μ ν ↦ hasseDeriv (D μ) (φ ν)).det

theorem map_wr {S : Type*} [CommRing S] (f : R →+* S)
    (D : ι → σ →₀ ℕ) (φ : ι → MvPolynomial σ R) :
    map f (wr D φ) = wr D fun ν ↦ map f (φ ν) := by
  simp [wr, RingHom.map_det, Matrix.map]

theorem rename_wr {τ : Type*} {f : σ → τ} (hf : Function.Injective f)
    (D : ι → σ →₀ ℕ) (φ : ι → MvPolynomial σ R) :
    rename f (wr D φ) = wr (fun μ ↦ (D μ).mapDomain f) fun ν ↦ rename f (φ ν) := by
  simp [wr, AlgHom.map_det, Matrix.map, hasseDeriv_rename hf]

theorem wr_zero [IsDomain R] (D : ι → σ →₀ ℕ) {φ : ι → MvPolynomial σ R}
    (h : ¬ LinearIndependent R φ) : wr D φ = 0 :=
  genWronskian_eq_zero_of_not_linearIndependent
    (R := R) D h

end Rows

section Taylor
variable {σ R : Type*} [CommSemiring R]

/-- Translating polynomials preserves all maximal monomials and their coefficients. -/
theorem coeff_taylor_max {P : MvPolynomial σ R} {d : σ →₀ ℕ}
    (hd : Maximal (· ∈ P.support) d) (α : σ → R) :
    (taylor α P).coeff d = P.coeff d := by
  rw [coeff_taylor, hasseDeriv_apply, map_sum, Finset.sum_eq_single_of_mem d hd.1]
  · have he : d.choose d = 1 := Finset.prod_eq_one fun i _ ↦ Nat.choose_self _
    simp [he]
  · intro k hk hne
    have h : ¬ d ≤ k := fun h ↦ hne (le_antisymm (hd.2 hk h) h)
    simp [(k.choose_eq_zero_iff d).mpr h]

theorem degreeOf_taylor (α : σ → R) (j : σ) (P : MvPolynomial σ R) :
    degreeOf j (taylor α P) = degreeOf j P := by
  refine le_antisymm (degreeOf_taylor_le α j P) (degreeOf_le_iff.mpr fun d hd ↦ ?_)
  obtain ⟨m, hdm, hm⟩ := P.support.exists_le_maximal hd
  refine (hdm j).trans (monomial_le_degreeOf j ?_)
  rw [mem_support_iff, coeff_taylor_max hm]
  exact mem_support_iff.mp hm.1

theorem taylor_eq_zero_iff (α : σ → R) (P : MvPolynomial σ R) : taylor α P = 0 ↔ P = 0 := by
  refine ⟨fun h ↦ support_eq_empty.mp (Finset.eq_empty_iff_forall_notMem.mpr fun d hd ↦ ?_),
    fun h ↦ by rw [h, map_zero]⟩
  obtain ⟨m, _, hm⟩ := P.support.exists_le_maximal hd
  exact mem_support_iff.mp hm.1 (by simp [← coeff_taylor_max hm α, h])

end Taylor

section Chain
variable {σ R : Type*} [CommSemiring R]

private theorem coeff_taylor_map_C (p : Polynomial R) (μ : ℕ) :
    (Polynomial.taylor Polynomial.X (p.map Polynomial.C)).coeff μ = Polynomial.hasseDeriv μ p := by
  rw [Polynomial.taylor_coeff, Polynomial.hasseDeriv_map, Polynomial.eval_map, Polynomial.eval₂_C_X]

/-- After a univariate substitution, the Hasse derivative of order `μ` is a linear combination
of evaluations of multivariate Hasse derivatives of order at most `μ`. The coefficients depend
only on the substitution and `μ`, uniformly in the polynomial `P`. -/
theorem chain_aeval [Finite σ] (γ : σ → Polynomial R) (μ : ℕ) :
    ∃ (s : Finset (σ →₀ ℕ)) (c : (σ →₀ ℕ) → Polynomial R), (∀ d ∈ s, d.degree ≤ μ) ∧
      ∀ P : MvPolynomial σ R, Polynomial.hasseDeriv μ (aeval γ P) =
        ∑ d ∈ s, c d * aeval γ (hasseDeriv d P) := by
  classical
  -- Remove the constant term without using subtraction.
  let q := fun i ↦ Polynomial.taylor Polynomial.X ((γ i).map Polynomial.C)
  let δ := fun i ↦ Polynomial.X * (q i).divX
  have hδ (i : σ) : δ i + Polynomial.C (γ i) = q i := by
    simpa [δ, q, Polynomial.taylor_coeff_zero, Polynomial.eval_map, Polynomial.eval₂_C_X]
      using Polynomial.X_mul_divX_add (q i)
  let F := fun d : σ →₀ ℕ ↦ d.prod fun i n ↦ δ i ^ n
  have hdvd (d : σ →₀ ℕ) : Polynomial.X ^ d.degree ∣ F d := by
    rw [Finsupp.degree_apply, ← Finset.prod_pow_eq_pow_sum]
    refine Finset.prod_dvd_prod_of_dvd _ _ fun i _ ↦ pow_dvd_pow_of_dvd ?_ _
    exact dvd_mul_right _ _
  refine ⟨(Finsupp.finite_of_degree_le μ).toFinset, fun d ↦ (F d).coeff μ,
    fun _ hd ↦ by simpa using hd, fun P ↦ ?_⟩
  -- Expand `P(γ(X + T))` around `γ(X)`, then take the coefficient of `T^μ`.
  have hcomp : Polynomial.taylor Polynomial.X ((aeval γ P).map Polynomial.C) =
      aeval δ (aeval (fun i ↦ X i + C (γ i)) P) := by
    induction P using MvPolynomial.induction_on with
    | C a => simp [Polynomial.algebraMap_eq]
    | add p q hp hq => simp [hp, hq]
    | mul_X p i hp => simp [Polynomial.taylor_mul, hp, hδ, Polynomial.algebraMap_eq, q]
  rw [← coeff_taylor_map_C, hcomp]
  set Q := aeval (fun i ↦ X i + C (γ i)) P
  have hQ (d : σ →₀ ℕ) : Q.coeff d = aeval γ (hasseDeriv d P) := coeff_aeval_X_add_C γ d P
  conv_lhs => rw [Q.as_sum, map_sum, Polynomial.finsetSum_coeff]
  simp_rw [aeval_monomial, Polynomial.algebraMap_eq, Polynomial.coeff_C_mul, ← hQ]
  refine Finset.sum_congr_of_eq_on_inter ?_ ?_ (fun d _ _ ↦ mul_comm _ _)
  · intro d _ hd
    have hμ : μ < d.degree := by simpa using hd
    rw [Polynomial.X_pow_dvd_iff.mp (hdvd d) μ hμ, mul_zero]
  · intro d _ hd
    rw [notMem_support_iff.mp hd, mul_zero]

section Fintype

variable [Fintype σ]

variable (σ R) in
/-- The Hasse chain rule for the Kronecker substitution. -/
theorem chain_kronecker (k μ : ℕ) :
    ∃ (s : Finset (σ →₀ ℕ)) (c : (σ →₀ ℕ) → Polynomial R), (∀ d ∈ s, d.degree ≤ μ) ∧
      ∀ P : MvPolynomial σ R, Polynomial.hasseDeriv μ (kroneckerSubst k P) =
        ∑ d ∈ s, c d * kroneckerSubst k (hasseDeriv d P) :=
  chain_aeval (fun j ↦ Polynomial.X ^ k ^ (Fintype.equivFin σ j : ℕ)) μ

end Fintype
end Chain
end ForMathlibReview

namespace Matrix
theorem det_sum_rows_review {R n : Type*} {ι : n → Type*}
    [CommRing R] [Fintype n] [DecidableEq n] (s : ∀ i, Finset (ι i))
    (c : ∀ i, ι i → R) (N : ∀ i, ι i → n → R) :
    (of fun μ ν ↦ ∑ i ∈ s μ, c μ i * N μ i ν).det =
      ∑ f ∈ Fintype.piFinset s, (∏ μ, c μ (f μ)) * (of fun μ ν ↦ N μ (f μ) ν).det := by
  have h := (detRowAlternating (R := R) (n := n)).toMultilinearMap.map_sum_finset
    (fun μ i ↦ c μ i • N μ i) s
  simp_rw [MultilinearMap.map_smul_univ, smul_eq_mul] at h
  simp only [det, Finset.sum_fn, Pi.smul_def, smul_eq_mul] at h ⊢
  exact h
end Matrix

namespace ForMathlibReview
open MvPolynomial
variable {σ R : Type*} [CommSemiring R]

theorem choose_eq_prod_of_support_subset (k d : σ →₀ ℕ) {s : Finset σ} (h : d.support ⊆ s) :
    k.choose d = ∏ j ∈ s, (k j).choose (d j) :=
  Finsupp.prod_of_support_subset d h _ fun _ _ ↦ Nat.choose_zero_right _

theorem coeff_generic (d : σ →₀ ℕ) (P : MvPolynomial σ R) :
    (aeval (fun i ↦ X i + C (X i : MvPolynomial σ R)) P).coeff d = hasseDeriv d P := by
  rw [coeff_aeval_X_add_C, aeval_X_left_apply]

theorem universal_shift (d : σ →₀ ℕ) (P : MvPolynomial σ R) :
    (taylor (X : σ → MvPolynomial σ R) (map C P)).coeff d = hasseDeriv d P := by
  rw [taylor_apply, ← coeff_generic d P, aeval_def, aeval_def, eval₂_map]
  rfl

theorem weight_total [Fintype σ] (k : ℕ) (d : σ →₀ ℕ) :
    Finsupp.weight (kroneckerWeights σ k) d = ∑ j, d j * k ^ (Fintype.equivFin σ j : ℕ) := by
  simp only [kroneckerWeights, Finsupp.weight_eq_sum, smul_eq_mul]

end ForMathlibReview

namespace ForMathlibReview
open MvPolynomial
variable {σ : Type*}

/-- The exponent at the distinguished coordinate can have a nonzero residual part. -/
theorem choose_single_add_left {i : σ} {n : ℕ} {k' : σ →₀ ℕ} (d : σ →₀ ℕ) :
    (Finsupp.single i n + k').choose d =
      (n + k' i).choose (d i) * k'.choose (d.erase i) := by
  classical
  rw [Finsupp.choose, ← Finsupp.mul_prod_erase' d i _ (by simp), Finsupp.choose]
  congr 1
  · simp
  · refine Finsupp.prod_congr fun j hj ↦ ?_
    rw [Finsupp.support_erase] at hj
    simp [Finsupp.single_eq_of_ne (Finset.ne_of_mem_erase hj)]

example (k : σ →₀ ℕ) : k.choose 0 = 1 := Finsupp.prod_zero_index

example (j : σ) (n : ℕ) (k : σ →₀ ℕ) : k.choose (Finsupp.single j n) = (k j).choose n :=
  Finsupp.prod_single_index (h := fun i ↦ (k i).choose) (Nat.choose_zero_right _)

example (d k : σ →₀ ℕ) : k.choose d = 0 ↔ ¬ d ≤ k := by
  simp [Finsupp.choose, Finsupp.prod_eq_zero_iff, Nat.choose_eq_zero_iff, Finsupp.le_iff]

end ForMathlibReview

namespace ForMathlibReview

open Polynomial
open scoped Polynomial

private theorem wronskian_ne_zero_field {l B : ℕ} {K : Type*} [Field K] {φ : Fin l → K[X]}
    (hcast : Set.InjOn (Nat.cast : ℕ → K) (Set.Iio B))
    (hd : ∀ i, (φ i).natDegree < B) (h : LinearIndependent K φ) : hasseWronskian φ ≠ 0 := by
  induction hN : ∑ ρ, (φ ρ).natDegree using Nat.strong_induction_on generalizing φ with | _ N ih =>
    by_cases hinj : Function.Injective fun ν ↦ (φ ν).natDegree
    · exact distinct_degrees h.ne_zero fun i j he ↦ hinj (hcast (hd i) (hd j) he)
    obtain ⟨ν, ν', hdeg, hne⟩ := Function.not_injective_iff.1 hinj
    rw [← hasseWronskian_update_sub_smul hne ((φ ν').leadingCoeff / (φ ν).leadingCoeff)]
    have hli := Roth.linearIndependent_update_sub_smul hne
      ((φ ν').leadingCoeff / (φ ν).leadingCoeff) h
    simp only [smul_eq_C_mul] at hli
    refine ih _ (hN ▸ sum_natDegree_update_lt (h.ne_zero ν) (by simpa using hli.ne_zero ν') hdeg)
      (fun i ↦ ?_) hli rfl
    by_cases hi : i = ν'
    · rw [hi, Function.update_self]
      exact lt_of_le_of_lt (natDegree_sub_le _ _)
        (max_lt (hd ν') ((natDegree_C_mul_le _ _).trans_lt (hd ν)))
    · rw [Function.update_of_ne hi]
      exact hd i

/-- A degree bound on which the natural-number cast is injective suffices. -/
theorem wronskian_eq_zero_iff_of_bound {l B : ℕ} {R : Type*} [CommRing R] [IsDomain R]
    {φ : Fin l → R[X]} (hcast : Set.InjOn (Nat.cast : ℕ → R) (Set.Iio B))
    (hd : ∀ i, (φ i).natDegree < B) :
    hasseWronskian φ = 0 ↔ ¬ LinearIndependent R φ := by
  refine ⟨fun hzero h ↦ ?_, hasseWronskian_eq_zero_of_not_linearIndependent⟩
  have hli : LinearIndependent (FractionRing R)
      (fun i ↦ (φ i).map (algebraMap R (FractionRing R))) := by
    rw [← LinearIndependent.iff_fractionRing R (FractionRing R)]
    exact h.map' (mapAlgHom (Algebra.ofId R (FractionRing R))).toLinearMap
      (LinearMap.ker_eq_bot.2 (map_injective _ (IsFractionRing.injective R (FractionRing R))))
  have hinj : Set.InjOn (Nat.cast : ℕ → FractionRing R) (Set.Iio B) := by
    intro a ha b hb he
    exact hcast ha hb (IsFractionRing.injective R (FractionRing R) (by simpa using he))
  exact wronskian_ne_zero_field hinj (fun i ↦ natDegree_map_le.trans_lt (hd i)) hli
    (by rw [hasseWronskian_map, hzero, Polynomial.map_zero])

example {l p : ℕ} {R : Type*} [CommRing R] [IsDomain R] [CharP R p]
    {φ : Fin l → R[X]} (hd : ∀ i, (φ i).natDegree < p) :
    hasseWronskian φ = 0 ↔ ¬ LinearIndependent R φ :=
  wronskian_eq_zero_iff_of_bound (CharP.natCast_injOn_Iio R p) hd

end ForMathlibReview

namespace ForMathlibReview

open MvPolynomial

private theorem transfer_finite {l : ℕ} {σ R : Type*} [Finite σ] [CommRing R]
    (γ : σ → Polynomial R) (φ : Fin l → MvPolynomial σ R)
    (hne : Polynomial.hasseWronskian (fun i ↦ aeval γ (φ i)) ≠ 0) :
    ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0 := by
  choose s c hs hc using fun μ : Fin l ↦ exists_hasseDeriv_aeval_eq_sum γ μ
  have key : Polynomial.hasseWronskian (fun ν ↦ aeval γ (φ ν)) =
      ∑ f ∈ Fintype.piFinset s, (∏ μ, c μ (f μ)) * aeval γ (genWronskian f φ) := by
    simp only [Polynomial.hasseWronskian, hc]
    simpa [genWronskian, AlgHom.map_det, Matrix.map] using
      Matrix.det_sum_rows_review (ι := fun _ ↦ σ →₀ ℕ) s c (fun _ d ν ↦ aeval γ (hasseDeriv d (φ ν)))
  by_contra! hcon
  apply hne
  rw [key]
  refine Finset.sum_eq_zero fun f hf ↦ ?_
  rw [hcon f fun μ ↦ hs μ _ (Fintype.mem_piFinset.1 hf μ), map_zero, mul_zero]

/-- One polynomial substitution with nonzero Hasse Wronskian suffices over any commutative ring. -/
theorem transfer {l : ℕ} {σ R : Type*} [CommRing R]
    (γ : σ → Polynomial R) (φ : Fin l → MvPolynomial σ R)
    (hne : Polynomial.hasseWronskian (fun i ↦ aeval γ (φ i)) ≠ 0) :
    ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0 := by
  classical
  let s : Finset σ := Finset.univ.biUnion fun ν ↦ (φ ν).vars
  choose ψ hψ using fun ν ↦ exists_rename_eq_of_vars_subset_range (φ ν) (Subtype.val : s → σ)
    Subtype.val_injective fun x hx ↦ ⟨⟨x, Finset.mem_biUnion.2 ⟨ν, Finset.mem_univ _, hx⟩⟩, rfl⟩
  have hne' : Polynomial.hasseWronskian (fun i ↦ aeval (γ ∘ Subtype.val) (ψ i)) ≠ 0 := by
    simpa only [← aeval_rename, hψ] using hne
  obtain ⟨D, hD, hn⟩ := transfer_finite _ ψ hne'
  refine ⟨fun μ ↦ (D μ).mapDomain Subtype.val, fun μ ↦ by simpa using hD μ, fun h0 ↦ hn ?_⟩
  apply rename_injective (R := R) _ (Subtype.val_injective (p := (· ∈ s)))
  rw [rename_genWronskian Subtype.val_injective, map_zero, ← h0]
  simp [hψ]

end ForMathlibReview

namespace ForMathlibReview

open MvPolynomial

theorem independent_iff_of_weight_bound {l B : ℕ} {σ R : Type*} [CommRing R] [IsDomain R]
    {φ : Fin l → MvPolynomial σ R} {w : σ → ℕ} {s : Set (σ →₀ ℕ)}
    (hw : Set.InjOn (Finsupp.weight w) s) (hφ : ∀ i, φ i ∈ restrictSupport R s)
    (hcast : Set.InjOn (Nat.cast : ℕ → R) (Set.Iio B))
    (hd : ∀ i, (subst w (φ i)).natDegree < B) :
    LinearIndependent R φ ↔
      ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0 := by
  constructor
  · intro h
    exact transfer (fun j ↦ Polynomial.X ^ w j) φ fun heq ↦
      (wronskian_eq_zero_iff_of_bound hcast hd).mp heq (linearIndependent_subst hw hφ h)
  · rintro ⟨D, _, hn⟩
    by_contra he
    exact hn (genWronskian_eq_zero_of_not_linearIndependent D he)

end ForMathlibReview

namespace ForMathlibReview

open MvPolynomial

theorem choose_tsub_mul_choose (k d e : σ →₀ ℕ) :
    (k - e).choose d * k.choose e =
      (d + e).choose d * k.choose (d + e) := by
  classical
  simp only [Finsupp.choose]
  have hd : d.support ⊆ d.support ∪ e.support := Finset.subset_union_left
  rw [Finsupp.prod_of_support_subset _ hd _ fun _ _ ↦ Nat.choose_zero_right _,
    Finsupp.prod_of_support_subset _ Finset.subset_union_right _
      fun _ _ ↦ Nat.choose_zero_right _,
    Finsupp.prod_of_support_subset _ hd _ fun _ _ ↦ Nat.choose_zero_right _,
    Finsupp.prod_of_support_subset _ Finsupp.support_add _ fun _ _ ↦ Nat.choose_zero_right _,
    ← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
  exact Finset.prod_congr rfl fun i _ ↦ by
    simpa [mul_comm, ← Nat.choose_symm_add (a := d i) (b := e i)] using
      (Nat.choose_mul (n := k i) (k := d i + e i) (s := e i)
        (Nat.le_add_left (e i) (d i))).symm

end ForMathlibReview

namespace ForMathlibReview

open MvPolynomial

-- The coordinates obstructing the order may depend on the monomial.
variable {σ R : Type*} [CommSemiring R] {d : σ →₀ ℕ} {P : MvPolynomial σ R}

theorem hasseDeriv_eq_zero_of_forall_not_le (h : ∀ m ∈ P.support, ¬d ≤ m) :
    hasseDeriv d P = 0 := by
  ext e
  have he : e + d ∉ P.support := fun hm ↦ h _ hm le_add_self
  simp [coeff_hasseDeriv, notMem_support_iff.1 he]

example {j : σ} (h : degreeOf j P < d j) : hasseDeriv d P = 0 :=
  hasseDeriv_eq_zero_of_forall_not_le fun _ hm hdm ↦
    notMem_support_of_degreeOf_lt j (h.trans_le (hdm j)) hm

end ForMathlibReview

namespace ForMathlibReview

open MvPolynomial

-- First isolate the surviving Leibniz summand.
variable {σ R : Type*} [CommSemiring R] {d a b : σ →₀ ℕ} {f g : MvPolynomial σ R}

theorem hasseDeriv_mul_of_single_split (hab : a + b = d)
    (h : ∀ i j, i + j = d → i ≠ a → hasseDeriv i f * hasseDeriv j g = 0) :
    hasseDeriv d (f * g) = hasseDeriv a f * hasseDeriv b g := by
  classical
  rw [hasseDeriv_mul, Finset.sum_eq_single_of_mem (a, b) (Finset.mem_antidiagonal.2 hab)]
  rintro ⟨i, j⟩ hij hne
  replace hij : i + j = d := Finset.mem_antidiagonal.1 hij
  exact h i j hij fun hi ↦ hne (Prod.ext hi (add_left_cancel
    (show i + j = i + b by rw [hi] at hij ⊢; exact hij.trans hab.symm)))

example (hf : ∀ i ≤ d, i ≠ 0 → hasseDeriv i f = 0) :
    hasseDeriv d (f * g) = f * hasseDeriv d g := by
  rw [hasseDeriv_mul_of_single_split (zero_add d)]
  · simp
  · intro i j hij hi
    rw [hf i (hij ▸ le_self_add) hi, zero_mul]

end ForMathlibReview

namespace ForMathlibReview

open MvPolynomial

variable {σ R : Type*} [CommSemiring R] {d a b : σ →₀ ℕ} {f g : MvPolynomial σ R}

theorem hasseDeriv_add_mul_of_degreeOf_eq_zero
    (hf : ∀ k ∈ b.support, degreeOf k f = 0)
    (hg : ∀ k ∈ a.support, degreeOf k g = 0) :
    hasseDeriv (a + b) (f * g) = hasseDeriv a f * hasseDeriv b g := by
  refine hasseDeriv_mul_of_single_split rfl fun i j hij hi ↦ ?_
  obtain ⟨k, hk⟩ : ∃ k, i k ≠ a k := by
    by_contra! he
    exact hi (Finsupp.ext he)
  have he : i k + j k = a k + b k := by simpa using DFunLike.congr_fun hij k
  rcases lt_or_gt_of_ne hk with hlt | hgt
  · have hj : degreeOf k g < j k := by
      rw [hg k (Finsupp.mem_support_iff.mpr (by omega))]
      omega
    rw [hasseDeriv_eq_zero_of_degreeOf_lt hj, mul_zero]
  · have hi' : degreeOf k f < i k := by
      rw [hf k (Finsupp.mem_support_iff.mpr (by omega))]
      omega
    rw [hasseDeriv_eq_zero_of_degreeOf_lt hi', zero_mul]

example (hf : ∀ k ∈ d.support, degreeOf k f = 0) :
    hasseDeriv d (f * g) = f * hasseDeriv d g := by
  simpa using hasseDeriv_add_mul_of_degreeOf_eq_zero (a := 0) (g := g) hf (by simp)

example [DecidableEq σ] :
    (∀ k ∈ d.support, degreeOf k f = 0) ↔ Disjoint d.support f.vars := by
  simp [Finset.disjoint_left, mem_vars_iff_degreeOf_ne_zero]

end ForMathlibReview

namespace ForMathlibReview

theorem prod_choose_le_choose_sum {ι : Type*} (s : Finset ι) (k d : ι → ℕ) :
    (∏ i ∈ s, (k i).choose (d i)) ≤ (∑ i ∈ s, k i).choose (∑ i ∈ s, d i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert x s hx ih =>
    rw [Finset.prod_insert hx, Finset.sum_insert hx, Finset.sum_insert hx]
    refine (Nat.mul_le_mul_left _ ih).trans ?_
    rw [Nat.add_choose_eq]
    exact Finset.single_le_sum
      (f := fun p : ℕ × ℕ ↦ (k x).choose p.1 * (∑ i ∈ s, k i).choose p.2)
      (fun _ _ ↦ Nat.zero_le _)
      (show (d x, ∑ i ∈ s, d i) ∈ Finset.antidiagonal _ from Finset.mem_antidiagonal.2 rfl)

open MvPolynomial

variable {σ : Type*}

theorem choose_le_choose_degree (k d : σ →₀ ℕ) :
    k.choose d ≤ k.degree.choose d.degree :=
  (prod_choose_le_choose_sum d.support k d).trans <|
    Nat.choose_le_choose _ <|
      Finset.sum_le_sum_of_ne_zero fun _ _ hj ↦ Finsupp.mem_support_iff.2 hj

example (d k : σ →₀ ℕ) : k.choose d ≤ 2 ^ k.degree :=
  (choose_le_choose_degree k d).trans (Nat.choose_le_two_pow _ _)

end ForMathlibReview

namespace ForMathlibReview

open MvPolynomial

-- Evaluate the translated polynomial in a second semiring.
variable {σ R S : Type*} [CommSemiring R] [CommSemiring S]

theorem eval₂_taylor (φ : R →+* S) (α : σ → R) (x : σ → S) (P : MvPolynomial σ R) :
    eval₂ φ x (taylor α P) = eval₂ φ (x + φ ∘ α) P := by
  simp [taylor, aeval_def, ← eval₂_assoc, Function.comp_def, Pi.add_def]

theorem aeval_taylor [Algebra R S] (α : σ → R) (x : σ → S) (P : MvPolynomial σ R) :
    aeval x (taylor α P) = aeval (x + algebraMap R S ∘ α) P :=
  eval₂_taylor (algebraMap R S) α x P

example (α x : σ → R) (P : MvPolynomial σ R) :
    eval x (taylor α P) = eval (x + α) P :=
  eval₂_taylor (RingHom.id R) α x P

end ForMathlibReview

namespace ForMathlibReview
open MvPolynomial

variable {σ R A : Type*} [CommSemiring R] [CommSemiring A] [Algebra R A]

/-- Translation by a point with coordinates in a coefficient algebra. -/
noncomputable def shift (α : σ → A) : MvPolynomial σ R →ₐ[R] MvPolynomial σ A :=
  aeval fun i ↦ X i + C (α i)

theorem coeff_shift (α : σ → A) (P : MvPolynomial σ R) (d : σ →₀ ℕ) :
    (shift α P).coeff d = aeval α (hasseDeriv d P) :=
  coeff_aeval_X_add_C α d P

theorem shift_eq_taylor_map (α : σ → A) (P : MvPolynomial σ R) :
    shift α P = taylor α (map (algebraMap R A) P) := by
  rw [taylor_apply, shift, aeval_def, aeval_def, eval₂_map]
  rfl

theorem degreeOf_shift_le (α : σ → A) (j : σ) (P : MvPolynomial σ R) :
    degreeOf j (shift α P) ≤ degreeOf j P := by
  refine degreeOf_le_iff.2 fun e he ↦ not_lt.1 fun h ↦ ?_
  exact mem_support_iff.1 he (by rw [coeff_shift, hasseDeriv_eq_zero_of_degreeOf_lt h, map_zero])

theorem degreeOf_shift (hinj : Function.Injective (algebraMap R A))
    (α : σ → A) (j : σ) (P : MvPolynomial σ R) :
    degreeOf j (shift α P) = degreeOf j P := by
  rw [shift_eq_taylor_map, ForMathlibReview.degreeOf_taylor, degreeOf_eq_sup,
    support_map_of_injective P hinj, ← degreeOf_eq_sup]

theorem shift_eq_zero_iff (hinj : Function.Injective (algebraMap R A))
    (α : σ → A) (P : MvPolynomial σ R) : shift α P = 0 ↔ P = 0 := by
  rw [shift_eq_taylor_map, ForMathlibReview.taylor_eq_zero_iff]
  exact map_eq_zero_iff _ (map_injective _ hinj)

end ForMathlibReview

namespace ForMathlibReview

open MvPolynomial

variable {σ A : Type*} [CommRing A]

noncomputable def taylorEquiv (α : σ → A) : MvPolynomial σ A ≃ₐ[A] MvPolynomial σ A where
  invFun := taylor (-α)
  left_inv P := by simp [taylor_taylor]
  right_inv P := by simp [taylor_taylor]
  __ := taylor α

example (α : σ → A) : (taylorEquiv α).symm = taylorEquiv (-α) :=
  AlgEquiv.ext fun _ ↦ rfl

example (α : σ → A) (P : MvPolynomial σ A) : taylor (-α) (taylor α P) = P :=
  (taylorEquiv α).symm_apply_apply P

example (α : σ → A) : Function.Injective (taylor α : MvPolynomial σ A → _) :=
  (taylorEquiv α).injective

noncomputable example (α : σ → A) (n : ℕ) :
    restrictDegree σ A n ≃ₗ[A] restrictDegree σ A n := by
  have h (β : σ → A) {P : MvPolynomial σ A} (hp : P ∈ restrictDegree σ A n) :
      taylor β P ∈ restrictDegree σ A n := by
    rw [mem_restrictDegree] at hp ⊢
    intro d hd i
    exact (monomial_le_degreeOf i hd).trans ((degreeOf_taylor_le β i P).trans
      (degreeOf_le_iff.2 fun e he ↦ hp e he i))
  refine (taylorEquiv α).toLinearEquiv.ofSubmodules _ _ (le_antisymm ?_ ?_)
  · rintro _ ⟨P, hp, rfl⟩
    exact h α hp
  · intro P hp
    exact ⟨taylor (-α) P, h (-α) hp, (taylorEquiv α).apply_symm_apply P⟩

end ForMathlibReview

namespace ForMathlibReview

open MvPolynomial
variable {σ R A : Type*} [CommSemiring R] [CommSemiring A] [Algebra R A]

theorem shift_eq_zero_iff_of_reflects_zero
    (h : ∀ r : R, algebraMap R A r = 0 ↔ r = 0)
    (α : σ → A) (P : MvPolynomial σ R) : shift α P = 0 ↔ P = 0 := by
  rw [shift_eq_taylor_map, ForMathlibReview.taylor_eq_zero_iff]
  simp [MvPolynomial.ext_iff, coeff_map, h]

theorem degreeOf_shift_of_reflects_zero
    (h : ∀ r : R, algebraMap R A r = 0 ↔ r = 0)
    (α : σ → A) (j : σ) (P : MvPolynomial σ R) :
    degreeOf j (shift α P) = degreeOf j P := by
  have hs : (map (algebraMap R A) P).support = P.support := by
    ext d
    simp [mem_support_iff, coeff_map, h]
  rw [shift_eq_taylor_map, ForMathlibReview.degreeOf_taylor, degreeOf_eq_sup,
    hs, ← degreeOf_eq_sup]

theorem shift_reflects_zero_iff (α : σ → A) :
    (∀ P : MvPolynomial σ R, shift α P = 0 ↔ P = 0) ↔
      ∀ r : R, algebraMap R A r = 0 ↔ r = 0 := by
  refine ⟨fun h r ↦ ?_, fun h ↦ shift_eq_zero_iff_of_reflects_zero h α⟩
  simpa [shift_eq_taylor_map, ForMathlibReview.taylor_eq_zero_iff] using h (C r)

theorem degreeOf_shift_eq_iff (α : σ → A) (j : σ) :
    (∀ P : MvPolynomial σ R, degreeOf j (shift α P) = degreeOf j P) ↔
      ∀ r : R, algebraMap R A r = 0 ↔ r = 0 := by
  refine ⟨fun h r ↦ ⟨fun hr ↦ ?_, fun hr ↦ by rw [hr, map_zero]⟩,
    fun h ↦ degreeOf_shift_of_reflects_zero h α j⟩
  by_contra hne
  have hdeg := (degreeOf_mul_X_eq_degreeOf_add_one_iff j (C r)).2 (by simpa using hne)
  have hc := h (C r * X j)
  simp [shift_eq_taylor_map, hr, hdeg] at hc

end ForMathlibReview

namespace ForMathlibReview

open MvPolynomial

variable {σ R : Type*} [CommSemiring R]

/-- Translate twice and expand. No difference of points is needed. -/
theorem taylor_add_sum (α β : σ → R) (P : MvPolynomial σ R) :
    taylor (β + α) P = ∑ d ∈ (taylor α P).support, C (eval α (hasseDeriv d P)) *
      d.prod fun j n ↦ (X j + C (β j)) ^ n := by
  rw [← taylor_taylor]
  conv_lhs => rw [(taylor α P).as_sum, map_sum]
  simp [taylor_monomial, coeff_taylor]

theorem taylor_add_sum_of_subset (α β : σ → R) (P : MvPolynomial σ R)
    (s : Finset (σ →₀ ℕ)) (hs : (taylor α P).support ⊆ s) :
    taylor (β + α) P = ∑ d ∈ s, C (eval α (hasseDeriv d P)) *
      d.prod fun j n ↦ (X j + C (β j)) ^ n := by
  refine (taylor_add_sum α β P).trans (Finset.sum_subset hs fun d _ hd ↦ ?_)
  simp [← coeff_taylor, notMem_support_iff.1 hd]

theorem eval_add_sum_of_subset (α x : σ → R) (P : MvPolynomial σ R)
    (s : Finset (σ →₀ ℕ)) (hs : (taylor α P).support ⊆ s) :
    eval (x + α) P = ∑ d ∈ s, eval α (hasseDeriv d P) * d.prod fun j n ↦ x j ^ n := by
  simpa [Finsupp.prod, eval_taylor, eval_monomial] using
    congrArg (eval x) (taylor_add_sum_of_subset α 0 P s hs)

theorem support_taylor_subset [DecidableEq σ] (α : σ → R) (r : σ →₀ ℕ)
    (P : MvPolynomial σ R) (hP : ∀ j, degreeOf j P ≤ r j) :
    (taylor α P).support ⊆ Finset.Iic r :=
  fun _ hd ↦ Finset.mem_Iic.2 fun j ↦
    (monomial_le_degreeOf j hd).trans ((degreeOf_taylor_le α j P).trans (hP j))

variable {A : Type*} [CommRing A]

example (α : σ → A) (P : MvPolynomial σ A) :
    P = ∑ d ∈ (taylor α P).support, C (eval α (hasseDeriv d P)) *
      d.prod fun j n ↦ (X j - C (α j)) ^ n := by
  simpa [sub_eq_add_neg] using taylor_add_sum α (-α) P

example [DecidableEq σ] (α : σ → A) (r : σ →₀ ℕ)
    (P : MvPolynomial σ A) (hP : ∀ j, degreeOf j P ≤ r j) :
    P = ∑ d ∈ Finset.Iic r, C (eval α (hasseDeriv d P)) *
      d.prod fun j n ↦ (X j - C (α j)) ^ n := by
  simpa [sub_eq_add_neg] using
    taylor_add_sum_of_subset α (-α) P _ (support_taylor_subset α r P hP)

example [DecidableEq σ] (α x : σ → A) (r : σ →₀ ℕ)
    (P : MvPolynomial σ A) (hP : ∀ j, degreeOf j P ≤ r j) :
    eval x P = ∑ d ∈ Finset.Iic r, eval α (hasseDeriv d P) *
      d.prod fun j n ↦ (x j - α j) ^ n := by
  simpa only [sub_add_cancel, Pi.sub_apply] using
    eval_add_sum_of_subset α (x - α) P _ (support_taylor_subset α r P hP)

end ForMathlibReview

namespace ForMathlibReview

open MvPolynomial
variable {σ R : Type*} [CommSemiring R]

theorem eval₂_add_sum_of_subset {A : Type*} [CommSemiring A] (f : R →+* A)
    (α x : σ → A) (P : MvPolynomial σ R)
    (s : Finset (σ →₀ ℕ)) (hs : (taylor α (map f P)).support ⊆ s) :
    eval₂ f (x + α) P = ∑ d ∈ s, eval₂ f α (hasseDeriv d P) * d.prod fun j n ↦ x j ^ n := by
  simpa only [hasseDeriv_map, eval_map] using eval_add_sum_of_subset α x (map f P) s hs

end ForMathlibReview

namespace ForMathlibReview

open Polynomial
open scoped Polynomial

variable {R : Type*} [CommRing R] {l : ℕ}

example (φ : Fin 0 → R[X]) : hasseWronskian φ = 1 := Matrix.det_isEmpty

example (φ : Fin 1 → R[X]) : hasseWronskian φ = φ 0 := by
  simp [hasseWronskian]

/-- Multiplication by row factorials gives the ordinary Wronskian in every characteristic. -/
theorem det_iterate_derivative (φ : Fin l → R[X]) :
    (Matrix.of fun μ ν : Fin l ↦ derivative^[μ.val] (φ ν)).det =
      (∏ μ : Fin l, (μ.val.factorial : R[X])) * hasseWronskian φ := by
  rw [hasseWronskian, ← Matrix.det_mul_column]
  congr 1
  ext i j : 1
  simpa [nsmul_eq_mul] using
    (congrFun (factorial_smul_hasseDeriv (R := R) i.val) (φ j)).symm

end ForMathlibReview

namespace ForMathlibReview

open Matrix
variable {R A V ι : Type*} [CommSemiring R] [AddCommMonoid V] [Module R V]
    [Fintype ι] [DecidableEq ι] [CommRing A] [Algebra R A]

theorem det_eq_zero_of_regular_scalar_differences
    (hreg : ∀ r s : R, r ≠ s → algebraMap R A r - algebraMap R A s ∈ nonZeroDivisors A)
    (D : ι → V →ₗ[R] A) {v : ι → V} (h : ¬ LinearIndependent R v) :
    (Matrix.of fun i j ↦ D i (v j)).det = 0 := by
  obtain ⟨f, g, he, hne⟩ := Function.not_injective_iff.mp
    (linearIndependent_iff_injective_fintypeLinearCombination.not.mp h)
  obtain ⟨k, hk⟩ := Function.ne_iff.mp hne
  refine det_eq_zero_of_mulVec_eq_zero_of_mem_nonZeroDivisors
    (v := (algebraMap R A ∘ f) - (algebraMap R A ∘ g)) ?_ (i := k) (hreg _ _ hk)
  rw [mulVec_sub, sub_eq_zero]
  ext i
  simpa only [Fintype.linearCombination_apply, map_sum, map_smul, Algebra.smul_def,
    mulVec, dotProduct, of_apply, Function.comp_apply, mul_comm] using congrArg (D i) he

example [IsDomain A] [FaithfulSMul R A] (D : ι → V →ₗ[R] A)
    {v : ι → V} (h : ¬ LinearIndependent R v) :
    (Matrix.of fun i j ↦ D i (v j)).det = 0 :=
  det_eq_zero_of_regular_scalar_differences
    (fun _ _ hne ↦ mem_nonZeroDivisors_of_ne_zero
      (sub_ne_zero.mpr ((FaithfulSMul.algebraMap_injective R A).ne hne))) D h
end ForMathlibReview

namespace ForMathlibReview
open Finsupp

theorem linearIndependent_add_smul_iff_of_cancel {R V ι : Type*}
    [Semiring R] [IsCancelAdd R] [AddCommMonoid V] [Module R V]
    {v : ι → V} {c : ι → R} {i : ι} (h₀ : c i = 0) :
    LinearIndependent R (v + (c · • v i)) ↔ LinearIndependent R v := by
  have hlin (x : ι →₀ R) :
      linearCombination R (v + (c · • v i)) x =
        linearCombination R v x + (linearCombination R c x) • v i := by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy, add_smul]; ac_rfl
    | single k r => simp [smul_add, mul_smul]
  have heq {x y : ι →₀ R} {a b : R} (h : x + single i a = y + single i b) :
      linearCombination R c x = linearCombination R c y := by
    simpa [h₀] using congrArg (linearCombination R c) h
  constructor
  · intro hv x y hxy
    have e : x + single i (linearCombination R c y) = y + single i (linearCombination R c x) := by
      apply hv
      simp [hlin, h₀, hxy, add_comm, add_left_comm]
    rw [heq e] at e
    exact add_right_cancel e
  · intro hv x y hxy
    have e : x + single i (linearCombination R c x) = y + single i (linearCombination R c y) := by
      apply hv
      simpa [hlin] using hxy
    rw [heq e] at e
    exact add_right_cancel e

example {R V ι : Type*} [Ring R] [AddCommGroup V] [Module R V]
    [DecidableEq ι] {φ : ι → V} {i j : ι} (h : i ≠ j) (c : R) :
    LinearIndependent R (Function.update φ j (φ j - c • φ i)) ↔ LinearIndependent R φ := by
  convert linearIndependent_add_smul_iff_of_cancel (v := φ) (c := Pi.single j (-c)) (i := i)
    (by simp [h]) using 2
  simp +contextual [Function.update_eq_iff, sub_eq_add_neg]

end ForMathlibReview

namespace ForMathlibReview

theorem det_choose_of_factorial_ne_zero {K : Type*} [Field K] {l : ℕ} (d : Fin l → ℕ)
    (h : ∀ i : Fin l, ((i : ℕ).factorial : K) ≠ 0) :
    (Matrix.of fun μ ν : Fin l ↦ ((d ν).choose μ : K)).det =
      (∏ μ : Fin l, ((μ : ℕ).factorial : K)⁻¹) *
        ∏ i : Fin l, ∏ j ∈ Finset.Ioi i, ((d j : K) - d i) := by
  rw [← factorial_mul_det_choose d, Finset.prod_inv_distrib, inv_mul_cancel_left₀]
  exact Finset.prod_ne_zero_iff.mpr fun i _ ↦ h i

example {K : Type*} [Field K] [CharZero K] {l : ℕ} (d : Fin l → ℕ) :
    (Matrix.of fun μ ν : Fin l ↦ ((d ν).choose μ : K)).det =
      (∏ μ : Fin l, ((μ : ℕ).factorial : K)⁻¹) *
        ∏ i : Fin l, ∏ j ∈ Finset.Ioi i, ((d j : K) - d i) := by
  exact det_choose_of_factorial_ne_zero d fun i ↦ Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero i)

open scoped Polynomial

theorem det_eval_of_natDegree_le {R : Type*} [CommRing R] {l : ℕ}
    (v : Fin l → R) (p : Fin l → R[X]) (hp : ∀ j, (p j).natDegree ≤ j) :
    (Matrix.of fun i j : Fin l ↦ (p j).eval (v i)).det =
      (Matrix.vandermonde v).det * ∏ j, (p j).coeff j := by
  rw [Matrix.eval_matrixOfPolynomials_eq_vandermonde_mul_matrixOfPolynomials v p hp,
    Matrix.det_mul, Matrix.det_of_isUpperTriangular (Matrix.matrixOfPolynomials_isUpperTriangular p hp)]
  rfl

end ForMathlibReview

namespace ForMathlibReview

open Polynomial

theorem coeff_list_prod_of_natDegree_le' {R ι : Type*} [Semiring R] (l : List ι)
    (f : ι → R[X]) (n : ι → ℕ) (h : ∀ i ∈ l, (f i).natDegree ≤ n i) :
    (l.map f).prod.coeff (l.map n).sum =
      (l.map fun i ↦ (f i).coeff (n i)).prod := by
  suffices (l.map f).prod.natDegree ≤ (l.map n).sum ∧
      (l.map f).prod.coeff (l.map n).sum =
        (l.map fun i ↦ (f i).coeff (n i)).prod from this.2
  induction l with
  | nil => simp
  | cons i l ih =>
    simp only [List.mem_cons, forall_eq_or_imp] at h
    obtain ⟨hdeg, hc⟩ := ih h.2
    simp only [List.map_cons, List.prod_cons, List.sum_cons]
    exact ⟨natDegree_mul_le.trans (add_le_add h.1 hdeg),
      (coeff_mul_add_eq_of_natDegree_le h.1 hdeg).trans (congrArg _ hc)⟩

theorem coeff_multiset_prod_of_natDegree_le' {R ι : Type*} [CommSemiring R] (t : Multiset ι)
    (f : ι → R[X]) (n : ι → ℕ) (h : ∀ i ∈ t, (f i).natDegree ≤ n i) :
    (t.map f).prod.coeff (t.map n).sum =
      (t.map fun i ↦ (f i).coeff (n i)).prod := by
  induction t using Quotient.inductionOn
  simpa using coeff_list_prod_of_natDegree_le' _ f n h

theorem coeff_prod_variable_bounds {R ι : Type*} [CommSemiring R] (s : Finset ι)
    (f : ι → R[X]) (n : ι → ℕ) (h : ∀ i ∈ s, (f i).natDegree ≤ n i) :
    (∏ i ∈ s, f i).coeff (∑ i ∈ s, n i) = ∏ i ∈ s, (f i).coeff (n i) :=
  coeff_multiset_prod_of_natDegree_le' s.val f n h

example {R ι : Type*} [CommSemiring R] (s : Finset ι)
    (f : ι → R[X]) (n : ℕ) (h : ∀ i ∈ s, (f i).natDegree ≤ n) :
    (∏ i ∈ s, f i).coeff (s.card * n) = ∏ i ∈ s, (f i).coeff n := by
  simpa using coeff_prod_variable_bounds s f (fun _ ↦ n) h

example {R : Type*} [Semiring R] (l : List R[X]) (n : ℕ)
    (h : ∀ p ∈ l, p.natDegree ≤ n) :
    l.prod.coeff (l.length * n) = (l.map fun p ↦ p.coeff n).prod := by
  simpa using coeff_list_prod_of_natDegree_le' l id (fun _ ↦ n) h

end ForMathlibReview

namespace ForMathlibReview

open Polynomial
open scoped Polynomial
variable {R A M ι : Type*} [CommSemiring R] [CommRing A] [Algebra R A]
    [AddCommMonoid M] [Module R M] [Fintype ι] [DecidableEq ι]

noncomputable def detAlternating (D : ι → M →ₗ[R] A) : M [⋀^ι]→ₗ[R] A :=
  let d := Matrix.detRowAlternating (R := A) (n := ι)
  let e : (ι → A) [⋀^ι]→ₗ[R] A :=
    { d.toMultilinearMap.restrictScalars R with map_eq_zero_of_eq' := d.map_eq_zero_of_eq' }
  e.compLinearMap (LinearMap.pi D)

theorem detAlternating_apply (D : ι → M →ₗ[R] A) (f : ι → M) :
    detAlternating D f = (Matrix.of fun i j ↦ D i (f j)).det :=
  Matrix.det_transpose (Matrix.of fun i j ↦ D i (f j))

section Ring
variable {l : ℕ} {R : Type*} [CommRing R]
noncomputable def hasseWronskianAlt (R : Type*) [CommRing R] (l : ℕ) :
    R[X] [⋀^Fin l]→ₗ[R] R[X] :=
  detAlternating (fun i : Fin l ↦ Polynomial.hasseDeriv (R := R) i)

theorem hasseWronskianAlt_apply (f : Fin l → R[X]) :
    hasseWronskianAlt R l f = hasseWronskian f :=
  detAlternating_apply (fun i : Fin l ↦ Polynomial.hasseDeriv (R := R) i) f

example (f : Fin l → R[X]) {i j : Fin l} (h : i ≠ j) (c : R) :
    hasseWronskian (Function.update f j (f j - c • f i)) = hasseWronskian f := by
  rw [← hasseWronskianAlt_apply, ← hasseWronskianAlt_apply, AlternatingMap.map_update_sub,
    AlternatingMap.map_update_smul, AlternatingMap.map_update_self _ _ h.symm, smul_zero,
    sub_zero, Function.update_eq_self]

end Ring

example {σ R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]
    (D : ι → σ →₀ ℕ) (φ : ι → MvPolynomial σ R) :
    detAlternating (fun i ↦ MvPolynomial.hasseDeriv (R := R) (D i)) φ = wr D φ :=
  detAlternating_apply _ φ

end ForMathlibReview

namespace ForMathlibReview

open Polynomial
open scoped Polynomial
variable {R S : Type*} [CommRing R] [CommRing S]

example (a : R[X]) : hasseWronskian ![a,0] = 0 := by simp

example (f : R →+* S) (φ : Fin 2 → R[X]) :
    hasseWronskian (fun i ↦ (φ i).map f) = wronskian ((φ 0).map f) ((φ 1).map f) := by simp

example (f : R →+* S) (φ : Fin 2 → R[X]) :
    hasseWronskian (fun i ↦ (φ i).map f) = (wronskian (φ 0) (φ 1)).map f := by
  simp [-Polynomial.wronskian_map]
  exact (show wronskian ((φ 0).map f) ((φ 1).map f) = (wronskian (φ 0) (φ 1)).map f from
    by simp [wronskian])

@[local simp] theorem wronskian_map (a b : R[X]) (f : R →+* S) :
    wronskian (a.map f) (b.map f) = (wronskian a b).map f := by
  simp [wronskian]

example (f : R →+* S) (φ : Fin 2 → R[X]) :
    hasseWronskian (fun i ↦ (φ i).map f) = wronskian ((φ 0).map f) ((φ 1).map f) := by simp

example (f : R →+* S) (φ : Fin 2 → R[X]) :
    hasseWronskian (fun i ↦ (φ i).map f) = (wronskian (φ 0) (φ 1)).map f := by simp

end ForMathlibReview

namespace ForMathlibReview

open Polynomial
open scoped Polynomial
variable {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]

/-- Extract the coefficient at the sum of column degree bounds less the sum of row
orders. Orders and bounds may repeat, and the subtraction truncates at zero. -/
theorem coeff_det_hasseDeriv_of_natDegree_le (φ : ι → R[X]) (k n : ι → ℕ)
    (hn : ∀ i, (φ i).natDegree ≤ n i) :
    (Matrix.of fun i j ↦ hasseDeriv (k i) (φ j)).det.coeff ((∑ i, n i) - ∑ i, k i) =
      (∏ j, (φ j).coeff (n j)) * (Matrix.of fun i j ↦ ((n j).choose (k i) : R)).det := by
  have key (σ : Equiv.Perm ι) : (∏ i, hasseDeriv (k (σ i)) (φ i)).coeff
      ((∑ i, n i) - ∑ i, k i) =
      ∏ i, ((n i).choose (k (σ i)) : R) * (φ i).coeff (n i) := by
    by_cases h : ∀ i, k (σ i) ≤ n i
    · rw [← Equiv.sum_comp σ k, ← Finset.sum_tsub_distrib _ fun i _ ↦ h i,
        coeff_prod_variable_bounds _ _ _ fun i _ ↦
          (natDegree_hasseDeriv_le _ _).trans (Nat.sub_le_sub_right (hn i) _)]
      refine Finset.prod_congr rfl fun i _ ↦ ?_
      rw [hasseDeriv_coeff, Nat.sub_add_cancel (h i)]
    · push Not at h
      obtain ⟨i, hi⟩ := h
      rw [Finset.prod_eq_zero (Finset.mem_univ i)
        (hasseDeriv_eq_zero_of_lt_natDegree _ _ ((hn i).trans_lt hi)), coeff_zero]
      exact (Finset.prod_eq_zero (Finset.mem_univ i) (by simp [Nat.choose_eq_zero_of_lt hi])).symm
  rw [Matrix.det_apply', Matrix.det_apply', finsetSum_coeff, Finset.mul_sum]
  refine Finset.sum_congr rfl fun σ _ ↦ ?_
  simp [coeff_intCast_mul, key, Finset.prod_mul_distrib, mul_comm, mul_left_comm, mul_assoc]

example {l : ℕ} (φ : Fin l → R[X]) :
    (hasseWronskian φ).coeff (∑ ν, (φ ν).natDegree - ∑ ν : Fin l, (ν : ℕ)) =
      (∏ ν, (φ ν).leadingCoeff) *
        (Matrix.of fun μ ν : Fin l ↦ ((φ ν).natDegree.choose μ : R)).det :=
  coeff_det_hasseDeriv_of_natDegree_le φ (fun i ↦ (i : ℕ)) (fun i ↦ (φ i).natDegree)
    (fun _ ↦ le_rfl)

end ForMathlibReview

namespace ForMathlibReview

section Alternating
variable {R M N ι : Type*} [Semiring R] [AddCommMonoid M] [Module R M]
    [AddCommMonoid N] [Module R N] [DecidableEq ι]

theorem map_update_eq_zero_of_mem_span (F : M [⋀^ι]→ₗ[R] N) (v : ι → M)
    {j : ι} {x : M} (hx : x ∈ Submodule.span R (v '' {j}ᶜ)) :
    F (Function.update v j x) = 0 := by
  have h : Submodule.span R (v '' {j}ᶜ) ≤
      LinearMap.ker (F.toMultilinearMap.toLinearMap v j) := by
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨i, hi, rfl⟩
    exact F.map_update_self v (show i ≠ j from hi).symm
  exact h hx

theorem map_update_add_of_mem_span (F : M [⋀^ι]→ₗ[R] N) (v : ι → M)
    {j : ι} {x : M} (hx : x ∈ Submodule.span R (v '' {j}ᶜ)) :
    F (Function.update v j (v j + x)) = F v := by
  rw [F.map_update_add, map_update_eq_zero_of_mem_span F v hx, add_zero, Function.update_eq_self]

end Alternating
open Polynomial
open scoped Polynomial
variable {R : Type*} [CommRing R] {l : ℕ}

example {φ : Fin l → R[X]} {i j : Fin l} (h : i ≠ j) (c : R) :
    hasseWronskian (Function.update φ j (φ j - C c * φ i)) = hasseWronskian φ := by
  rw [← hasseWronskianAlt_apply, ← hasseWronskianAlt_apply, ← smul_eq_C_mul,
    sub_eq_add_neg, ← neg_smul]
  apply map_update_add_of_mem_span
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, h, rfl⟩)

end ForMathlibReview

namespace ForMathlibReview
open Polynomial Matrix
open scoped Polynomial
variable {R : Type*} [CommRing R] {l : ℕ}

theorem hasseWronskian_not_regular {φ : Fin l → R[X]} (h : ¬ LinearIndependent R φ) :
    hasseWronskian φ ∉ nonZeroDivisors R[X] :=
  fun hd ↦ h (LinearIndependent.of_comp (LinearMap.pi fun i : Fin l ↦ hasseDeriv i)
    ((mulVec_injective_iff.mp (mulVec_injective_of_det_mem_nonZeroDivisors
      (M := Matrix.of fun i j : Fin l ↦ hasseDeriv i (φ j)) hd)).restrict_scalars' R))

theorem hasseWronskian_eq_zero_of_regular_relation {φ : Fin l → R[X]} {c : Fin l → R}
    (h : ∑ i, c i • φ i = 0) {i : Fin l} (hi : c i ∈ nonZeroDivisors R) :
    hasseWronskian φ = 0 := by
  have hC : C (c i) ∈ nonZeroDivisors R[X] := by
    rw [mem_nonZeroDivisors_iff_right]
    intro p hp
    ext k
    simpa [mul_right_mem_nonZeroDivisors_eq_zero_iff hi] using congrArg (fun q ↦ coeff q k) hp
  refine det_eq_zero_of_mulVec_eq_zero_of_mem_nonZeroDivisors
    (M := Matrix.of fun i j : Fin l ↦ hasseDeriv i (φ j)) (v := C ∘ c) ?_ (i := i) hC
  ext j : 1
  have hh := congrArg (hasseDeriv j) h
  simp only [map_sum, map_smul, map_zero] at hh
  simpa [Matrix.mulVec, dotProduct, mul_comm, smul_eq_C_mul] using hh

example [NoZeroDivisors R] {φ : Fin l → R[X]} (h : ¬ LinearIndependent R φ) :
    hasseWronskian φ = 0 := by
  nontriviality R
  simpa [mem_nonZeroDivisors_iff_ne_zero] using hasseWronskian_not_regular h
end ForMathlibReview

namespace ForMathlibReview
open Polynomial
open scoped Polynomial
variable {R ι : Type*} [Ring R] [Fintype ι] [DecidableEq ι]

theorem natDegree_sub_C_mul_lt_iff {p q : R[X]} (c : R)
    (hd : p.natDegree = q.natDegree) :
    (q - C c * p).natDegree < q.natDegree ↔
      0 < q.natDegree ∧ q.leadingCoeff = c * p.leadingCoeff := by
  have hc : (q - C c * p).coeff q.natDegree = 0 ↔ q.leadingCoeff = c * p.leadingCoeff := by
    rw [coeff_sub, coeff_C_mul, sub_eq_zero, leadingCoeff, leadingCoeff, hd]
  refine ⟨fun h ↦ ⟨(Nat.zero_le _).trans_lt h,
    hc.mp (coeff_eq_zero_of_natDegree_lt h)⟩, ?_⟩
  rintro ⟨hpos, h⟩
  have hle := (natDegree_sub_le q (C c * p)).trans (max_le le_rfl
    ((natDegree_C_mul_le c p).trans hd.le))
  refine hle.lt_of_ne fun he ↦ ?_
  have hz : q - C c * p = 0 := leadingCoeff_eq_zero.mp (by
    rw [leadingCoeff, he]
    exact hc.mpr h)
  exact hpos.ne (by simpa [hz] using he)

theorem sum_natDegree_update_lt_iff {φ : ι → R[X]} {i j : ι} (c : R)
    (hd : (φ i).natDegree = (φ j).natDegree) :
    (∑ k, (Function.update φ j (φ j - C c * φ i) k).natDegree) < ∑ k, (φ k).natDegree ↔
      0 < (φ j).natDegree ∧ (φ j).leadingCoeff = c * (φ i).leadingCoeff := by
  rw [← natDegree_sub_C_mul_lt_iff c hd]
  rw [← Finset.sum_erase_add _ _ (Finset.mem_univ j),
      ← Finset.sum_erase_add _ (fun k ↦ (φ k).natDegree) (Finset.mem_univ j)]
  rw [Finset.sum_congr (s₂ := Finset.univ.erase j) (g := fun k ↦ (φ k).natDegree)
    rfl (fun k hk ↦ by rw [Function.update_of_ne (Finset.mem_erase.mp hk).1]),
    Function.update_self, add_lt_add_iff_left]

example {K : Type*} [DivisionRing K] {φ : ι → K[X]} {ν ν' : ι}
    (hp : φ ν ≠ 0) (hne : φ ν' - C ((φ ν').leadingCoeff / (φ ν).leadingCoeff) * φ ν ≠ 0)
    (hdeg : (φ ν).natDegree = (φ ν').natDegree) : ∑ ρ, (Function.update φ ν'
      (φ ν' - C ((φ ν').leadingCoeff / (φ ν).leadingCoeff) * φ ν) ρ).natDegree
      < ∑ ρ, (φ ρ).natDegree := by
  have htop := div_mul_cancel₀ (φ ν').leadingCoeff (leadingCoeff_ne_zero.mpr hp)
  refine (sum_natDegree_update_lt_iff _ hdeg).mpr ⟨Nat.pos_of_ne_zero fun hz ↦ hne ?_, htop.symm⟩
  have hp' := eq_C_of_natDegree_eq_zero (hdeg.trans hz)
  have hq' := eq_C_of_natDegree_eq_zero hz
  apply sub_eq_zero.mpr
  simp only [leadingCoeff, hdeg, hz] at htop ⊢
  rw [show φ ν = C ((φ ν).coeff 0) from hp', ← map_mul, coeff_C_zero, htop]
  exact hq'

end ForMathlibReview

namespace ForMathlibReview
open MvPolynomial Matrix
variable {σ R ι : Type*} [Fintype ι] [DecidableEq ι] [CommRing R]

theorem wr_not_regular (D : ι → σ →₀ ℕ) {φ : ι → MvPolynomial σ R}
    (h : ¬ LinearIndependent R φ) : wr D φ ∉ nonZeroDivisors (MvPolynomial σ R) :=
  fun hd ↦ h (LinearIndependent.of_comp (LinearMap.pi fun i ↦ hasseDeriv (D i))
    ((mulVec_injective_iff.mp (mulVec_injective_of_det_mem_nonZeroDivisors
      (M := Matrix.of fun i j ↦ hasseDeriv (D i) (φ j)) hd)).restrict_scalars' R))

example [NoZeroDivisors R] (D : ι → σ →₀ ℕ) {φ : ι → MvPolynomial σ R}
    (h : ¬ LinearIndependent R φ) : wr D φ = 0 := by
  nontriviality R
  simpa [mem_nonZeroDivisors_iff_ne_zero] using wr_not_regular D h

theorem wr_eq_zero_of_regular_relation (D : ι → σ →₀ ℕ) {φ : ι → MvPolynomial σ R}
    {c : ι → R} (h : ∑ i, c i • φ i = 0) {i : ι} (hi : c i ∈ nonZeroDivisors R) :
    wr D φ = 0 := by
  have hC : C (c i) ∈ nonZeroDivisors (MvPolynomial σ R) := by
    rw [mem_nonZeroDivisors_iff_left]
    intro p hp
    ext k
    simpa [mul_left_mem_nonZeroDivisors_eq_zero_iff hi] using
      congrArg (fun q : MvPolynomial σ R ↦ q.coeff k) hp
  refine det_eq_zero_of_mulVec_eq_zero_of_mem_nonZeroDivisors
    (M := Matrix.of fun i j ↦ hasseDeriv (D i) (φ j)) (v := C ∘ c) ?_ (i := i) hC
  ext j : 1
  have hh := congrArg (hasseDeriv (D j)) h
  simp only [map_sum, map_smul, map_zero] at hh
  simpa [Matrix.mulVec, dotProduct, mul_comm, smul_eq_C_mul] using hh

end ForMathlibReview

namespace ForMathlibReview

open MvPolynomial
variable {σ R : Type*} [CommSemiring R]

theorem subst_as_sum (w : σ → ℕ) (P : MvPolynomial σ R) :
    subst w P = ∑ d ∈ P.support, Polynomial.monomial (Finsupp.weight w d) (P.coeff d) := by
  conv_lhs => rw [P.as_sum]
  simp_rw [map_sum, subst_monomial, Polynomial.C_mul_X_pow_eq_monomial]

theorem coeff_subst_fiber (w : σ → ℕ) (P : MvPolynomial σ R) (n : ℕ) :
    (subst w P).coeff n = ∑ d ∈ P.support with Finsupp.weight w d = n, P.coeff d := by
  rw [subst_as_sum, Polynomial.finsetSum_coeff, Finset.sum_filter]
  simp [Polynomial.coeff_monomial, eq_comm]

/-- The diagonal substitution used in the coefficient bounds. -/
example (P : MvPolynomial σ R) :
    aeval (fun _ ↦ Polynomial.X) P =
      ∑ d ∈ P.support, Polynomial.monomial d.degree (P.coeff d) := by
  simpa [subst, Finsupp.degree_eq_weight_one] using subst_as_sum (fun _ ↦ 1) P

end ForMathlibReview

namespace Finsupp

private theorem injOn_weight_nat_pow {k : ℕ} (hk : 1 < k) :
    Set.InjOn (weight (fun j : ℕ ↦ k ^ j) : (ℕ →₀ ℕ) →+ ℕ) {d | ∀ j, d j < k} := by
  intro a ha b hb he
  let n := (a.support ∪ b.support).sup id + 1
  have hs : a.support ∪ b.support ⊆ Finset.range n :=
    fun _ hi ↦ Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi))
  have hsum (d : ℕ →₀ ℕ) (hd : d.support ⊆ Finset.range n) :
      Nat.ofDigits k (List.ofFn fun i : Fin n ↦ d i) = weight (fun j ↦ k ^ j) d := by
    rw [weight_apply, sum_of_support_subset _ hd _ (by simp), ← Fin.sum_univ_eq_sum_range]
    simp only [Nat.ofDigits_eq_sum_mapIdx, List.mapIdx_eq_ofFn, Fin.sum_ofFn,
      List.get_eq_getElem, List.getElem_ofFn, List.length_ofFn, Fin.val_cast, smul_eq_mul]
  obtain ⟨has, hbs⟩ := Finset.union_subset_iff.mp hs
  have h := List.ofFn_injective (Nat.ofDigits_inj_of_len_eq hk (by simp)
    (List.forall_mem_ofFn_iff.2 fun i ↦ ha i)
    (List.forall_mem_ofFn_iff.2 fun i ↦ hb i)
    ((hsum a has).trans (he.trans (hsum b hbs).symm)))
  ext i
  by_cases hi : i < n
  · exact congrFun h ⟨i, hi⟩
  · rw [notMem_support_iff.mp fun ha ↦ hi (Finset.mem_range.mp (has ha)),
        notMem_support_iff.mp fun hb ↦ hi (Finset.mem_range.mp (hbs hb))]

/-- Distinct natural positions suffice. Bases zero and one are allowed. -/
theorem injOn_weight_pow_review {σ : Type*} {e : σ → ℕ} (he : Function.Injective e) {k : ℕ} :
    Set.InjOn (weight (fun i ↦ k ^ e i) : (σ →₀ ℕ) →+ ℕ) {d | ∀ j, d j < k} := by
  intro a ha b hb h
  rcases le_or_gt k 1 with hk | hk
  · ext i
    have hai := ha i
    have hbi := hb i
    omega
  have hd (d : σ →₀ ℕ) (hd : ∀ i, d i < k) (j : ℕ) : d.mapDomain e j < k := by
    by_cases hj : j ∈ Set.range e
    · obtain ⟨i, rfl⟩ := hj
      rw [mapDomain_apply_of_injective he]
      exact hd i
    · rw [mapDomain_of_notMem_range _ _ hj]
      exact Nat.zero_lt_of_lt hk
  apply mapDomain_injective he
  refine injOn_weight_nat_pow hk (hd a ha) (hd b hb) ?_
  simpa only [weight_apply, sum_mapDomain_index_inj he] using h

example {σ : Type*} [Fintype σ] {k : ℕ} :
    Set.InjOn (weight (fun j ↦ k ^ (Fintype.equivFin σ j : ℕ)) : (σ →₀ ℕ) →+ ℕ)
      {d | ∀ j, d j < k} :=
  injOn_weight_pow_review (Fin.val_injective.comp (Fintype.equivFin σ).injective)

example {k : ℕ} :
    Set.InjOn (weight (fun j : ℕ ↦ k ^ (2 * j)) : (ℕ →₀ ℕ) →+ ℕ) {d | ∀ j, d j < k} :=
  injOn_weight_pow_review (e := fun j ↦ 2 * j) (by intro i j h; dsimp at h; omega)

end Finsupp

namespace ForMathlibReview

open MvPolynomial
variable {σ R : Type*} [CommSemiring R]

theorem coeff_subst_of_isolated {w : σ → ℕ} {P : MvPolynomial σ R} {d : σ →₀ ℕ}
    (hd : ∀ e ∈ P.support, Finsupp.weight w e = Finsupp.weight w d → e = d) :
    (subst w P).coeff (Finsupp.weight w d) = P.coeff d := by
  rw [coeff_subst_fiber, Finset.sum_eq_single d]
  · intro e he hne
    obtain ⟨he, hew⟩ := Finset.mem_filter.mp he
    exact (hne (hd e he hew)).elim
  · intro h
    exact notMem_support_iff.mp fun he ↦ h (Finset.mem_filter.mpr ⟨he, rfl⟩)

example [Fintype σ] {k : ℕ} {P : MvPolynomial σ R}
    (hP : ∀ j, degreeOf j P < k) {d : σ →₀ ℕ} (hd : ∀ j, d j < k) :
    (kroneckerSubst k P).coeff (Finsupp.weight (kroneckerWeights σ k) d) = P.coeff d :=
  coeff_subst_of_isolated (w := fun j ↦ k ^ (Fintype.equivFin σ j : ℕ)) fun _ he hew ↦
    kroneckerExp_injOn (fun j ↦ (monomial_le_degreeOf j he).trans_lt (hP j)) hd hew

end ForMathlibReview

namespace ForMathlibReview

open MvPolynomial
variable {σ R : Type*} [CommSemiring R]

theorem subst_ne_zero_of_isolated {w : σ → ℕ} {P : MvPolynomial σ R} {d : σ →₀ ℕ}
    (hd : d ∈ P.support) (hw : ∀ e ∈ P.support, Finsupp.weight w e = Finsupp.weight w d → e = d) :
    subst w P ≠ 0 := by
  intro h
  apply mem_support_iff.mp hd
  rw [← coeff_subst_of_isolated hw, h, Polynomial.coeff_zero]

theorem subst_eq_zero_iff {w : σ → ℕ} {P : MvPolynomial σ R}
    (hw : Set.InjOn (Finsupp.weight w) (P.support : Set (σ →₀ ℕ))) : subst w P = 0 ↔ P = 0 := by
  have hP : P ∈ restrictSupport R (P.support : Set (σ →₀ ℕ)) :=
    (mem_restrictSupport_iff R).mpr fun _ hd ↦ hd
  simpa using (subst_injOn hw).eq_iff hP (Submodule.zero_mem _)

example [Fintype σ] {k : ℕ} {P : MvPolynomial σ R}
    (hP : ∀ j, degreeOf j P < k) : kroneckerSubst k P = 0 ↔ P = 0 :=
  subst_eq_zero_iff (w := fun j ↦ k ^ (Fintype.equivFin σ j : ℕ))
    (kroneckerExp_injOn.mono fun _ hd j ↦ (monomial_le_degreeOf j hd).trans_lt (hP j))

end ForMathlibReview

namespace ForMathlibReview

open MvPolynomial
variable {σ R ι : Type*} [CommSemiring R]

theorem linearIndependent_subst_iff {w : σ → ℕ} {s : Set (σ →₀ ℕ)}
    (hw : Set.InjOn (Finsupp.weight w) s) {φ : ι → MvPolynomial σ R}
    (hφ : ∀ i, φ i ∈ restrictSupport R s) :
    (LinearIndependent R fun i ↦ subst w (φ i)) ↔ LinearIndependent R φ := by
  apply (subst w).toLinearMap.linearIndependent_iff_of_injOn (v := φ)
  apply (subst_injOn hw).mono
  change Submodule.span R (Set.range φ) ≤ restrictSupport R s
  exact Submodule.span_le.mpr <| Set.range_subset_iff.mpr hφ

example [Fintype σ] {k : ℕ} {φ : ι → MvPolynomial σ R}
    (hφ : ∀ i j, degreeOf j (φ i) < k) (h : LinearIndependent R φ) :
    LinearIndependent R fun i ↦ kroneckerSubst k (φ i) := by
  apply (linearIndependent_subst_iff (w := fun j ↦ k ^ (Fintype.equivFin σ j : ℕ))
    (s := {d | ∀ j, d j < k}) kroneckerExp_injOn (φ := φ) ?_).mpr h
  exact fun i ↦ (mem_restrictSupport_iff R).mpr fun d hd j ↦
    (monomial_le_degreeOf j hd).trans_lt (hφ i j)

end ForMathlibReview

namespace ForMathlibReview

open MvPolynomial
variable {σ R : Type*} [CommSemiring R]

/-- After a univariate substitution, the Hasse derivative of order `μ` is a linear combination
of evaluations of multivariate Hasse derivatives of order at most `μ`. The coefficients depend
only on the substitution and `μ`, uniformly in the polynomial `P`. -/
theorem chain_aeval_of_finite {γ : σ → Polynomial R} (μ : ℕ)
    (hγ : {i | (γ i).natDegree ≠ 0}.Finite) :
    ∃ (s : Finset (σ →₀ ℕ)) (c : (σ →₀ ℕ) → Polynomial R), (∀ d ∈ s, d.degree ≤ μ) ∧
      ∀ P : MvPolynomial σ R, Polynomial.hasseDeriv μ (aeval γ P) =
        ∑ d ∈ s, c d * aeval γ (hasseDeriv d P) := by
  classical
  -- Remove the constant term without using subtraction.
  let q := fun i ↦ Polynomial.taylor Polynomial.X ((γ i).map Polynomial.C)
  let δ := fun i ↦ Polynomial.X * (q i).divX
  have hδ (i : σ) : δ i + Polynomial.C (γ i) = q i := by
    simpa [δ, q, Polynomial.taylor_coeff_zero, Polynomial.eval_map, Polynomial.eval₂_C_X]
      using Polynomial.X_mul_divX_add (q i)
  let F := fun d : σ →₀ ℕ ↦ d.prod fun i n ↦ δ i ^ n
  have hdvd (d : σ →₀ ℕ) : Polynomial.X ^ d.degree ∣ F d := by
    rw [Finsupp.degree_apply, ← Finset.prod_pow_eq_pow_sum]
    refine Finset.prod_dvd_prod_of_dvd _ _ fun i _ ↦ pow_dvd_pow_of_dvd ?_ _
    exact dvd_mul_right _ _
  let u := hγ.toFinset
  let b : σ →₀ ℕ := Finsupp.onFinset u (fun i ↦ if i ∈ u then μ else 0) (by simp +contextual)
  refine ⟨(Finset.Iic b).filter (fun d ↦ d.degree ≤ μ), fun d ↦ (F d).coeff μ,
    fun _ hd ↦ (Finset.mem_filter.mp hd).2, fun P ↦ ?_⟩
  -- Expand `P(γ(X + T))` around `γ(X)`, then take the coefficient of `T^μ`.
  have hcomp : Polynomial.taylor Polynomial.X ((aeval γ P).map Polynomial.C) =
      aeval δ (aeval (fun i ↦ X i + C (γ i)) P) := by
    induction P using MvPolynomial.induction_on with
    | C a => simp [Polynomial.algebraMap_eq]
    | add p q hp hq => simp [hp, hq]
    | mul_X p i hp => simp [Polynomial.taylor_mul, hp, hδ, Polynomial.algebraMap_eq, q]
  rw [← coeff_taylor_map_C, hcomp]
  set Q := aeval (fun i ↦ X i + C (γ i)) P
  have hQ (d : σ →₀ ℕ) : Q.coeff d = aeval γ (hasseDeriv d P) := coeff_aeval_X_add_C γ d P
  conv_lhs => rw [Q.as_sum, map_sum, Polynomial.finsetSum_coeff]
  simp_rw [aeval_monomial, Polynomial.algebraMap_eq, Polynomial.coeff_C_mul, ← hQ]
  refine Finset.sum_congr_of_eq_on_inter ?_ ?_ (fun d _ _ ↦ mul_comm _ _)
  · intro d _ hd
    by_cases hμ : d.degree ≤ μ
    · have hdb : ¬ d ≤ b := fun h ↦ hd (Finset.mem_filter.mpr ⟨Finset.mem_Iic.mpr h, hμ⟩)
      obtain ⟨i, hi⟩ := not_forall.mp (show ¬ ∀ i, d i ≤ b i from hdb)
      have hiu : i ∉ u := by
        intro h
        exact hi (by simpa [b, h] using (Finsupp.le_degree i d).trans hμ)
      have hdi : d i ≠ 0 := fun h ↦ hi (by rw [h]; exact Nat.zero_le _)
      have h0 : (γ i).natDegree = 0 := by simpa [u] using hiu
      have hδ0 : δ i = 0 := by
        simp only [δ, q]
        rw [Polynomial.eq_C_of_natDegree_eq_zero h0]
        simp
      have hF : F d = 0 := by
        apply Finset.prod_eq_zero (Finsupp.mem_support_iff.mpr hdi)
        simp [hδ0, zero_pow hdi]
      change Q.coeff d * (F d).coeff μ = 0
      rw [hF, Polynomial.coeff_zero, mul_zero]
    · rw [Polynomial.X_pow_dvd_iff.mp (hdvd d) μ (lt_of_not_ge hμ), mul_zero]
  · intro d _ hd
    rw [notMem_support_iff.mp hd, mul_zero]

example [Finite σ] (γ : σ → Polynomial R) (μ : ℕ) :
    ∃ (s : Finset (σ →₀ ℕ)) (c : (σ →₀ ℕ) → Polynomial R), (∀ d ∈ s, d.degree ≤ μ) ∧
      ∀ P : MvPolynomial σ R, Polynomial.hasseDeriv μ (aeval γ P) =
        ∑ d ∈ s, c d * aeval γ (hasseDeriv d P) := by
  exact chain_aeval_of_finite μ (Set.toFinite _)

end ForMathlibReview

namespace ForMathlibReview

open MvPolynomial

theorem exists_weight_of_independent {ι σ R : Type*} [Fintype ι] [CommSemiring R]
    {φ : ι → MvPolynomial σ R} (h : LinearIndependent R φ) :
    ∃ w : σ → ℕ, LinearIndependent R fun i ↦ subst w (φ i) := by
  classical
  let s : Finset σ := Finset.univ.biUnion fun ν ↦ (φ ν).vars
  choose ψ hψ using fun ν ↦ exists_rename_eq_of_vars_subset_range (φ ν) (Subtype.val : s → σ)
    Subtype.val_injective fun x hx ↦ ⟨⟨x, Finset.mem_biUnion.2 ⟨ν, Finset.mem_univ _, hx⟩⟩, rfl⟩
  have hli : LinearIndependent R ψ := by
    refine LinearIndependent.of_comp (rename (R := R) Subtype.val).toLinearMap ?_
    convert h using 1
    exact funext hψ
  let k := (Finset.univ.sup fun ν ↦ (ψ ν).totalDegree) + 1
  have hdeg (ν : ι) (j : s) : degreeOf j (ψ ν) < k :=
    Nat.lt_succ_of_le ((degreeOf_le_totalDegree _ _).trans
      (Finset.le_sup (f := fun ν ↦ (ψ ν).totalDegree) (Finset.mem_univ ν)))
  let w : σ → ℕ := Function.extend (Subtype.val : s → σ)
    (fun j ↦ k ^ (Fintype.equivFin s j : ℕ)) 0
  refine ⟨w, ?_⟩
  have he (i : ι) : subst w (φ i) = kroneckerSubst k (ψ i) := by
    rw [← hψ i, subst, aeval_rename]
    simp only [Function.comp_def, w, Subtype.val_injective.extend_apply, kroneckerSubst, weightedSubst, kroneckerWeights]
  simpa only [he] using linearIndependent_kroneckerSubst hdeg hli

theorem exists_genWronskian_ne_zero_of_aeval {l B : ℕ} {σ R : Type*} [CommRing R] [IsDomain R]
    {φ : Fin l → MvPolynomial σ R} {γ : σ → Polynomial R}
    (hcast : Set.InjOn (Nat.cast : ℕ → R) (Set.Iio B))
    (hd : ∀ i, (aeval γ (φ i)).natDegree < B)
    (h : LinearIndependent R fun i ↦ aeval γ (φ i)) :
    ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0 :=
  transfer γ φ fun heq ↦ (wronskian_eq_zero_iff_of_bound hcast hd).mp heq h

example {l : ℕ} {σ R : Type*} [CommRing R] [IsDomain R] [CharZero R]
    {φ : Fin l → MvPolynomial σ R} (h : LinearIndependent R φ) :
    ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0 := by
  obtain ⟨w, hw⟩ := exists_weight_of_independent h
  let d := fun i ↦ (subst w (φ i)).natDegree
  exact exists_genWronskian_ne_zero_of_aeval (γ := fun i ↦ Polynomial.X ^ w i)
    (B := Finset.univ.sup d + 1) Nat.cast_injective.injOn
    (fun i ↦ Nat.lt_succ_of_le (Finset.le_sup (f := d) (Finset.mem_univ i))) hw

end ForMathlibReview

namespace ForMathlibReview

open MvPolynomial

theorem independent_iff_of_aeval_injOn {l B : ℕ} {σ R : Type*} [CommRing R] [IsDomain R]
    {φ : Fin l → MvPolynomial σ R} {γ : σ → Polynomial R}
    (hcast : Set.InjOn (Nat.cast : ℕ → R) (Set.Iio B))
    (hd : ∀ i, (aeval γ (φ i)).natDegree < B)
    (hi : Set.InjOn (aeval (R := R) γ) (Submodule.span R (Set.range φ))) :
    LinearIndependent R φ ↔
      ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0 := by
  constructor
  · intro h
    exact exists_genWronskian_ne_zero_of_aeval hcast hd (h.map_injOn (aeval (R := R) γ).toLinearMap hi)
  · rintro ⟨D, _, hD⟩
    exact of_not_not fun h ↦ hD (genWronskian_eq_zero_of_not_linearIndependent D h)

example {l B : ℕ} {σ R : Type*} [CommRing R] [IsDomain R]
    {φ : Fin l → MvPolynomial σ R} {w : σ → ℕ} {s : Set (σ →₀ ℕ)}
    (hw : Set.InjOn (Finsupp.weight w) s) (hφ : ∀ i, φ i ∈ restrictSupport R s)
    (hcast : Set.InjOn (Nat.cast : ℕ → R) (Set.Iio B))
    (hd : ∀ i, (subst w (φ i)).natDegree < B) :
    LinearIndependent R φ ↔
      ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0 := by
  apply independent_iff_of_aeval_injOn (γ := fun j ↦ Polynomial.X ^ w j) hcast hd
  apply (subst_injOn hw).mono
  change Submodule.span R (Set.range φ) ≤ restrictSupport R s
  exact Submodule.span_le.mpr <| Set.range_subset_iff.mpr hφ

end ForMathlibReview
