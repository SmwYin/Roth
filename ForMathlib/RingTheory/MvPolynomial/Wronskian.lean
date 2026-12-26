/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import ForMathlib.Algebra.MvPolynomial.HasseDeriv
public import ForMathlib.RingTheory.Polynomial.Wronskian
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Taylor
import Mathlib.Data.List.Indexes
import Mathlib.Data.Nat.Digits.Lemmas

/-!
# Generalized Wronskians

For a finite family of multivariate polynomials `φ`, a generalized Wronskian is the determinant
of the matrix whose row `μ` consists of the Hasse derivatives of multi-order `D μ` of `φ`.

Over a domain of characteristic zero a linearly independent family admits a nonzero generalized
Wronskian with `(D μ).degree ≤ μ` (`MvPolynomial.exists_genWronskian_ne_zero`). The proof uses
Kronecker substitution to reduce to one variable, then expands the ordinary Hasse Wronskian by
multilinearity. Conversely, every generalized Wronskian of a dependent family vanishes.

The chain rule `MvPolynomial.exists_hasseDeriv_aeval_eq_sum` used in this reduction follows
from Taylor expansion and holds over any commutative ring.

## References

* K. F. Roth, *Rational approximations to algebraic numbers*, Mathematika 2 (1955), Lemma 1.
-/

@[expose] public section

namespace Matrix

/-- Multilinear expansion of a determinant whose rows are linear combinations. -/
theorem det_sum_rows {R ι n : Type*} [CommRing R] [Fintype n] [DecidableEq n] (s : n → Finset ι)
    (c : n → ι → R) (N : n → ι → n → R) :
    (of fun μ ν ↦ ∑ i ∈ s μ, c μ i * N μ i ν).det =
      ∑ f ∈ Fintype.piFinset s, (∏ μ, c μ (f μ)) * (of fun μ ν ↦ N μ (f μ) ν).det := by
  have h := (detRowAlternating (R := R) (n := n)).toMultilinearMap.map_sum_finset
    (fun μ i ↦ c μ i • N μ i) s
  simp_rw [MultilinearMap.map_smul_univ, smul_eq_mul] at h
  simp only [det, Finset.sum_fn, Pi.smul_def, smul_eq_mul] at h ⊢
  exact h

end Matrix

namespace MvPolynomial

variable {σ : Type*} {l : ℕ} {R : Type*}

/-- The generalized Wronskian of `φ` with Hasse derivatives of multi-orders `D`. -/
noncomputable def genWronskian [CommRing R] (D : Fin l → σ →₀ ℕ)
    (φ : Fin l → MvPolynomial σ R) : MvPolynomial σ R :=
  (Matrix.of fun μ ν ↦ hasseDeriv (D μ) (φ ν)).det

/-- `genWronskian` commutes with change of coefficients along a ring hom. -/
theorem map_genWronskian {S : Type*} [CommRing R] [CommRing S] (f : R →+* S)
    (D : Fin l → σ →₀ ℕ) (φ : Fin l → MvPolynomial σ R) :
    map f (genWronskian D φ) = genWronskian D fun ν ↦ map f (φ ν) := by
  simp [genWronskian, RingHom.map_det, Matrix.map]

/-- `genWronskian` commutes with renaming variables along an injective map, provided the
multi-indices are transported along the same map. -/
theorem rename_genWronskian {τ : Type*} [CommRing R] {f : σ → τ} (hf : Function.Injective f)
    (D : Fin l → σ →₀ ℕ) (φ : Fin l → MvPolynomial σ R) :
    rename f (genWronskian D φ) =
      genWronskian (fun μ ↦ (D μ).mapDomain f) fun ν ↦ rename f (φ ν) := by
  simp [genWronskian, AlgHom.map_det, Matrix.map, hasseDeriv_rename hf]

/-- Every generalized Wronskian of a linearly dependent family vanishes. -/
theorem genWronskian_eq_zero_of_not_linearIndependent [CommRing R] [IsDomain R]
    (D : Fin l → σ →₀ ℕ) {φ : Fin l → MvPolynomial σ R} (h : ¬ LinearIndependent R φ) :
    genWronskian D φ = 0 :=
  Matrix.det_eq_zero_of_not_linearIndependent (A := MvPolynomial σ R)
    (fun μ : Fin l ↦ hasseDeriv (D μ)) h

section Kronecker

variable [Fintype σ] [CommSemiring R]

/-- Kronecker substitution `x_j ↦ t^{k^{e j}}` where `e : σ ≃ Fin (card σ)` is the chosen
enumeration. -/
noncomputable def kroneckerSubst (k : ℕ) : MvPolynomial σ R →ₐ[R] Polynomial R :=
  aeval fun j ↦ Polynomial.X ^ k ^ (Fintype.equivFin σ j : ℕ)

/-- The exponent of the image of the monomial `X^d` under Kronecker substitution is the
weighted degree of `d` with weights `k ^ e j`. -/
noncomputable abbrev kroneckerExp (k : ℕ) : (σ →₀ ℕ) →+ ℕ :=
  Finsupp.weight fun j ↦ k ^ (Fintype.equivFin σ j : ℕ)

theorem kroneckerExp_apply (k : ℕ) (d : σ →₀ ℕ) :
    kroneckerExp k d = ∑ j, d j * k ^ (Fintype.equivFin σ j : ℕ) := by
  simp [Finsupp.weight_apply, Finsupp.sum_fintype]

/-- The Kronecker substitution sends the monomial `a X^d` to `a t^{kroneckerExp k d}`. -/
@[simp]
theorem kroneckerSubst_monomial (k : ℕ) (d : σ →₀ ℕ) (a : R) :
    kroneckerSubst k (monomial d a) = Polynomial.C a * Polynomial.X ^ kroneckerExp k d := by
  simp [kroneckerSubst, kroneckerExp_apply, aeval_monomial, Finsupp.prod_fintype, ← pow_mul,
    mul_comm, ← Finset.prod_pow_eq_pow_sum]

/-- The Kronecker exponent map is injective on exponent vectors whose entries are all `< k`. -/
theorem kroneckerExp_injOn {k : ℕ} :
    Set.InjOn (kroneckerExp (σ := σ) k) {d | ∀ j, d j < k} := by
  intro d hd d' hd' h
  rcases le_or_gt k 1 with hk | hk
  · grind
  set e := Fintype.equivFin σ
  have hsum (d : σ →₀ ℕ) : Nat.ofDigits k (List.ofFn fun i ↦ d (e.symm i)) = kroneckerExp k d := by
    simp only [Nat.ofDigits_eq_sum_mapIdx, List.mapIdx_eq_ofFn, Fin.sum_ofFn, kroneckerExp_apply,
      ← e.symm.sum_comp, e, List.get_eq_getElem, List.getElem_ofFn, List.length_ofFn,
      Equiv.apply_symm_apply, Fin.val_cast, Fin.eta]
  apply DFunLike.coe_injective
  apply e.symm.surjective.injective_comp_right
  refine List.ofFn_injective (Nat.ofDigits_inj_of_len_eq hk (by simp)
    (List.forall_mem_ofFn_iff.2 fun i ↦ hd (e.symm i))
    (List.forall_mem_ofFn_iff.2 fun i ↦ hd' (e.symm i)) ?_)
  simpa [Function.comp_def, hsum] using h

/-- If all partial degrees of `P` are `< k`, the Kronecker substitution preserves the coefficient
of `X^d` for every `d` with entries `< k`. -/
theorem coeff_kroneckerSubst {k : ℕ} {P : MvPolynomial σ R} (hP : ∀ j, degreeOf j P < k)
    {d : σ →₀ ℕ} (hd : ∀ j, d j < k) :
    (kroneckerSubst k P).coeff (kroneckerExp k d) = P.coeff d := by
  conv_lhs => rw [P.as_sum]
  rw [map_sum, Polynomial.finsetSum_coeff]
  simp_rw [kroneckerSubst_monomial, Polynomial.coeff_C_mul_X_pow]
  rw [Finset.sum_eq_single d]
  · simp
  · intro e he hed
    exact ite_eq_right fun h ↦ hed (kroneckerExp_injOn
      (fun j ↦ (monomial_le_degreeOf j he).trans_lt (hP j)) hd h.symm)
  · intro hdP
    simp [notMem_support_iff.1 hdP]

/-- A polynomial with all partial degrees `< k` vanishes iff its Kronecker substitution does. -/
theorem kroneckerSubst_eq_zero_iff {k : ℕ} {P : MvPolynomial σ R}
    (hP : ∀ j, degreeOf j P < k) : kroneckerSubst k P = 0 ↔ P = 0 := by
  refine ⟨fun h ↦ support_eq_empty.1 <| Finset.eq_empty_iff_forall_notMem.2 fun d hd ↦ ?_,
    fun h ↦ by rw [h, map_zero]⟩
  apply mem_support_iff.1 hd
  simpa [h] using (coeff_kroneckerSubst hP fun j ↦ (monomial_le_degreeOf j hd).trans_lt (hP j)).symm

end Kronecker

/-- The Kronecker substitution preserves linear independence of polynomials whose partial degrees
are all `< k`. -/
theorem linearIndependent_kroneckerSubst [Fintype σ] [CommRing R] {ι : Type*}
    {k : ℕ} {φ : ι → MvPolynomial σ R}
    (hφ : ∀ ν j, degreeOf j (φ ν) < k) (h : LinearIndependent R φ) :
    LinearIndependent R fun ν ↦ kroneckerSubst k (φ ν) := by
  rw [linearIndependent_iff'] at h ⊢
  intro s g hg ν hν
  refine h s g ((kroneckerSubst_eq_zero_iff (k := k) fun j ↦ ?_).mp ?_) ν hν
  · refine (degreeOf_sum_le _ _ _).trans_lt <|
      (Finset.sup_lt_iff (Nat.zero_lt_of_lt (hφ ν j))).2 fun i _ ↦ ?_
    simpa [smul_eq_C_mul] using (degreeOf_C_mul_le (φ i) j (g i)).trans_lt (hφ i j)
  · simpa [map_sum, map_smul] using hg

/-- The algebraic chain rule for substituting univariate polynomials into a multivariate one. -/
theorem derivative_aeval [Fintype σ] [CommSemiring R] (γ : σ → Polynomial R)
    (P : MvPolynomial σ R) :
    Polynomial.derivative (aeval γ P) =
      ∑ j, Polynomial.derivative (γ j) * aeval γ (pderiv j P) := by
  classical
  induction P using MvPolynomial.induction_on with
  | C a => simp
  | add p q hp hq => simp [hp, hq, Finset.sum_add_distrib, mul_add]
  | mul_X p j hp =>
    simp [hp, Finset.sum_add_distrib, ← Finset.mul_sum, add_mul, mul_assoc, mul_comm,
      Pi.single_apply, apply_ite (aeval γ)]

variable [CommRing R]

private theorem coeff_taylor_map_C (p : Polynomial R) (μ : ℕ) :
    (Polynomial.taylor Polynomial.X (p.map Polynomial.C)).coeff μ = Polynomial.hasseDeriv μ p := by
  rw [Polynomial.taylor_coeff, Polynomial.hasseDeriv_map, Polynomial.eval_map, Polynomial.eval₂_C_X]

/-- After a univariate substitution, the Hasse derivative of order `μ` is a linear combination
of evaluations of multivariate Hasse derivatives of order at most `μ`. The coefficients depend
only on the substitution and `μ`, uniformly in the polynomial `P`. -/
theorem exists_hasseDeriv_aeval_eq_sum [Finite σ] (γ : σ → Polynomial R) (μ : ℕ) :
    ∃ (s : Finset (σ →₀ ℕ)) (c : (σ →₀ ℕ) → Polynomial R), (∀ d ∈ s, d.degree ≤ μ) ∧
      ∀ P : MvPolynomial σ R, Polynomial.hasseDeriv μ (aeval γ P) =
        ∑ d ∈ s, c d * aeval γ (hasseDeriv d P) := by
  classical
  -- Write `δ i = γ i (X + T) - γ i (X)`. Each increment is divisible by `T`.
  let δ := fun i ↦ Polynomial.taylor Polynomial.X ((γ i).map Polynomial.C) - Polynomial.C (γ i)
  let F := fun d : σ →₀ ℕ ↦ d.prod fun i n ↦ δ i ^ n
  have hdvd (d : σ →₀ ℕ) : Polynomial.X ^ d.degree ∣ F d := by
    rw [Finsupp.degree_apply, ← Finset.prod_pow_eq_pow_sum]
    refine Finset.prod_dvd_prod_of_dvd _ _ fun i _ ↦ pow_dvd_pow_of_dvd ?_ _
    simp [δ, Polynomial.X_dvd_iff, Polynomial.eval_map, Polynomial.eval₂_C_X]
  refine ⟨(Finsupp.finite_of_degree_le μ).toFinset, fun d ↦ (F d).coeff μ,
    fun _ hd ↦ by simpa using hd, fun P ↦ ?_⟩
  -- Expand `P(γ(X + T))` around `γ(X)`, then take the coefficient of `T^μ`.
  have hcomp : Polynomial.taylor Polynomial.X ((aeval γ P).map Polynomial.C) =
      aeval δ (aeval (fun i ↦ X i + C (γ i)) P) := by
    induction P using MvPolynomial.induction_on with
    | C a => simp [Polynomial.algebraMap_eq]
    | add p q hp hq => simp [hp, hq]
    | mul_X p i hp => simp [Polynomial.taylor_mul, hp, δ, Polynomial.algebraMap_eq]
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
theorem exists_hasseDeriv_kroneckerSubst_eq_sum (k μ : ℕ) :
    ∃ (s : Finset (σ →₀ ℕ)) (c : (σ →₀ ℕ) → Polynomial R), (∀ d ∈ s, d.degree ≤ μ) ∧
      ∀ P : MvPolynomial σ R, Polynomial.hasseDeriv μ (kroneckerSubst k P) =
        ∑ d ∈ s, c d * kroneckerSubst k (hasseDeriv d P) :=
  exists_hasseDeriv_aeval_eq_sum (fun j ↦ Polynomial.X ^ k ^ (Fintype.equivFin σ j : ℕ)) μ

private lemma hasseWronskian_kroneckerSubst_eq_sum (k : ℕ) (φ : Fin l → MvPolynomial σ R)
    (s : Fin l → Finset (σ →₀ ℕ)) (c : Fin l → (σ →₀ ℕ) → Polynomial R)
    (hc : ∀ μ ν : Fin l, Polynomial.hasseDeriv μ (kroneckerSubst k (φ ν)) =
      ∑ d ∈ s μ, c μ d * kroneckerSubst k (hasseDeriv d (φ ν))) :
    Polynomial.hasseWronskian (fun ν ↦ kroneckerSubst k (φ ν)) =
      ∑ f ∈ Fintype.piFinset s, (∏ μ, c μ (f μ)) * kroneckerSubst k (genWronskian f φ) := by
  simpa [Polynomial.hasseWronskian, hc, genWronskian, AlgHom.map_det, Matrix.map] using
    Matrix.det_sum_rows s c (fun μ d ν ↦ kroneckerSubst k (hasseDeriv d (φ ν)))

end Fintype

variable [IsDomain R] [CharZero R]

private lemma exists_genWronskian_ne_zero_of_finite [Finite σ]
    {φ : Fin l → MvPolynomial σ R} (h : LinearIndependent R φ) :
    ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0 := by
  let := Fintype.ofFinite σ
  -- Choose a base exceeding every partial degree of every polynomial in the family.
  let k := (Finset.univ.sup fun ν ↦ (φ ν).totalDegree) + 1
  have hdeg (ν : Fin l) (j : σ) : degreeOf j (φ ν) < k :=
    Nat.lt_succ_of_le ((degreeOf_le_totalDegree _ _).trans
      (Finset.le_sup (f := fun ν ↦ (φ ν).totalDegree) (Finset.mem_univ ν)))
  choose s c hs hc using fun μ : Fin l ↦ exists_hasseDeriv_kroneckerSubst_eq_sum σ R k μ
  by_contra! hcon
  -- Expanding by rows would force the nonzero univariate Wronskian to vanish.
  apply Polynomial.hasseWronskian_ne_zero_of_linearIndependent
    (linearIndependent_kroneckerSubst hdeg h)
  rw [hasseWronskian_kroneckerSubst_eq_sum k φ s c (fun μ ν ↦ hc μ (φ ν))]
  refine Finset.sum_eq_zero fun f hf ↦ ?_
  rw [hcon f fun μ ↦ hs μ _ (Fintype.mem_piFinset.1 hf μ), map_zero, mul_zero]

/-- A linearly independent family of polynomials over a domain of characteristic zero admits
a nonzero generalized Wronskian whose row `μ` uses a Hasse derivative of order at most `μ`. -/
theorem exists_genWronskian_ne_zero {φ : Fin l → MvPolynomial σ R}
    (h : LinearIndependent R φ) :
    ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0 := by
  classical
  -- Restrict to the finitely many variables occurring in the family.
  let s : Finset σ := Finset.univ.biUnion fun ν ↦ (φ ν).vars
  choose ψ hψ using fun ν ↦ exists_rename_eq_of_vars_subset_range (φ ν) (Subtype.val : s → σ)
    Subtype.val_injective fun x hx ↦ ⟨⟨x, Finset.mem_biUnion.2 ⟨ν, Finset.mem_univ _, hx⟩⟩, rfl⟩
  have hli : LinearIndependent R ψ := by
    refine LinearIndependent.of_comp (rename (R := R) Subtype.val).toLinearMap ?_
    convert h using 1
    exact funext hψ
  obtain ⟨D, hD, hne⟩ := exists_genWronskian_ne_zero_of_finite hli
  refine ⟨fun μ ↦ (D μ).mapDomain Subtype.val, fun μ ↦ by simpa using hD μ, fun h0 ↦ hne ?_⟩
  apply rename_injective (R := R) _ (Subtype.val_injective (p := (· ∈ s)))
  rw [rename_genWronskian Subtype.val_injective, map_zero, ← h0]
  simp [hψ]

/-- The generalized Wronskian criterion for linear independence in characteristic zero. -/
theorem linearIndependent_iff_exists_genWronskian_ne_zero {φ : Fin l → MvPolynomial σ R} :
    LinearIndependent R φ ↔
      ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0 := by
  refine ⟨exists_genWronskian_ne_zero, ?_⟩
  rintro ⟨D, -, hD⟩
  exact of_not_not fun h ↦ hD (genWronskian_eq_zero_of_not_linearIndependent D h)

end MvPolynomial
