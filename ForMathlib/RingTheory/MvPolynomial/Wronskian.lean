/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import ForMathlib.Algebra.MvPolynomial.HasseChainRule
public import ForMathlib.Algebra.MvPolynomial.Kronecker
public import ForMathlib.Algebra.MvPolynomial.PDeriv
public import ForMathlib.RingTheory.Polynomial.Wronskian

/-!
# Generalized Wronskians

For a finite family of multivariate polynomials `φ`, a generalized Wronskian is the determinant
of the matrix whose row `μ` consists of the Hasse derivatives of multi-order `D μ` of `φ`.

Over a domain of characteristic zero a linearly independent family admits a nonzero generalized
Wronskian with `(D μ).degree ≤ μ` (`MvPolynomial.exists_genWronskian_ne_zero`). A substitution
by powers separates the exponents in the union of the supports. The Hasse chain rule and
multilinearity then transfer nonvanishing from the univariate Wronskian.

In positive characteristic, the same argument applies if a substitution is injective on the
span and the degrees of the images are below the characteristic. The reverse implication
needs no degree bound.

## References

* K. F. Roth, *Rational approximations to algebraic numbers*, Mathematika 2 (1955), Lemma 1.
-/

@[expose] public section

namespace MvPolynomial

variable {σ R : Type*} [CommRing R] {l : ℕ}

section

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The generalized Wronskian of `φ` with Hasse derivatives of multi-orders `D`. -/
noncomputable def genWronskian (D : ι → σ →₀ ℕ) (φ : ι → MvPolynomial σ R) : MvPolynomial σ R :=
  (Matrix.of fun μ ν ↦ hasseDeriv (D μ) (φ ν)).det

/-- The alternating map associated with a given family of derivative orders. -/
noncomputable def genWronskianAlternating (R : Type*) [CommRing R] (D : ι → σ →₀ ℕ) :
    MvPolynomial σ R [⋀^ι]→ₗ[R] MvPolynomial σ R :=
  Matrix.detAlternating fun i ↦ hasseDeriv (R := R) (D i)

theorem genWronskianAlternating_apply (D : ι → σ →₀ ℕ) (φ : ι → MvPolynomial σ R) :
    genWronskianAlternating R D φ = genWronskian D φ :=
  Matrix.detAlternating_apply (fun i ↦ hasseDeriv (R := R) (D i)) φ

/-- Change coefficients even when derivative orders depend on both indices. -/
theorem map_det_hasseDeriv {S : Type*} [CommRing S] (f : R →+* S)
    (D : ι → ι → σ →₀ ℕ) (P : ι → ι → MvPolynomial σ R) :
    map f (Matrix.of fun i j ↦ hasseDeriv (D i j) (P i j)).det =
      (Matrix.of fun i j ↦ hasseDeriv (D i j) (map f (P i j))).det := by
  simp [RingHom.map_det, Matrix.map]

/-- `genWronskian` commutes with change of coefficients. -/
theorem map_genWronskian {S : Type*} [CommRing S] (f : R →+* S)
    (D : ι → σ →₀ ℕ) (φ : ι → MvPolynomial σ R) :
    map f (genWronskian D φ) = genWronskian D fun ν ↦ map f (φ ν) :=
  map_det_hasseDeriv f (fun i _ ↦ D i) (fun _ j ↦ φ j)

/-- `genWronskian` commutes with renaming variables along an injective map, provided the
multi-indices are transported along the same map. -/
theorem rename_genWronskian {τ : Type*} {f : σ → τ} (hf : Function.Injective f)
    (D : ι → σ →₀ ℕ) (φ : ι → MvPolynomial σ R) :
    rename f (genWronskian D φ) =
      genWronskian (fun μ ↦ (D μ).mapDomain f) fun ν ↦ rename f (φ ν) := by
  simp [genWronskian, AlgHom.map_det, Matrix.map, hasseDeriv_rename hf]

/-- A dependent family cannot have a regular generalized Wronskian. -/
theorem genWronskian_notMem_nonZeroDivisors (D : ι → σ →₀ ℕ) {φ : ι → MvPolynomial σ R}
    (h : ¬ LinearIndependent R φ) : genWronskian D φ ∉ nonZeroDivisors (MvPolynomial σ R) :=
  Matrix.det_notMem_nonZeroDivisors_of_not_linearIndependent
    (A := MvPolynomial σ R) (fun i ↦ hasseDeriv (D i)) h

/-- A relation with a regular coefficient forces every generalized Wronskian to vanish. -/
theorem genWronskian_eq_zero_of_regular_relation (D : ι → σ →₀ ℕ) {φ : ι → MvPolynomial σ R}
    {c : ι → R} (h : ∑ i, c i • φ i = 0) {i : ι} (hi : c i ∈ nonZeroDivisors R) :
    genWronskian D φ = 0 :=
  Matrix.det_eq_zero_of_linear_relation (A := MvPolynomial σ R) (fun j ↦ hasseDeriv (D j)) h
    (algebraMap_mem_nonZeroDivisors_of_isTorsionFree hi)

/-- Every generalized Wronskian of a linearly dependent family vanishes over a domain. -/
theorem genWronskian_eq_zero_of_not_linearIndependent [NoZeroDivisors R]
    (D : ι → σ →₀ ℕ) {φ : ι → MvPolynomial σ R} (h : ¬ LinearIndependent R φ) :
    genWronskian D φ = 0 := by
  nontriviality R
  simpa [mem_nonZeroDivisors_iff_ne_zero] using genWronskian_notMem_nonZeroDivisors D h

end

private theorem hasseWronskian_aeval_eq_sum (γ : σ → Polynomial R) (φ : Fin l → MvPolynomial σ R)
    (s : Fin l → Finset (σ →₀ ℕ)) (c : Fin l → (σ →₀ ℕ) → Polynomial R)
    (hc : ∀ μ ν : Fin l, Polynomial.hasseDeriv μ (aeval γ (φ ν)) =
      ∑ d ∈ s μ, c μ d * aeval γ (hasseDeriv d (φ ν))) :
    Polynomial.hasseWronskian (fun ν ↦ aeval γ (φ ν)) =
      ∑ f ∈ Fintype.piFinset s, (∏ μ, c μ (f μ)) * aeval γ (genWronskian f φ) := by
  -- Expand the determinant by rows using the multilinearity of the determinant.
  simpa only [Polynomial.hasseWronskian, hc, genWronskian, AlgHom.map_det,
    Finset.sum_fn, MultilinearMap.map_smul_univ] using!
    Matrix.detRowAlternating.toMultilinearMap.map_sum_finset
      (fun μ d ↦ c μ d • fun ν ↦ aeval γ (hasseDeriv d (φ ν))) s

/-- A substitution with nonzero univariate Hasse Wronskian detects a nonzero generalized
Wronskian over any commutative ring. Only the variables occurring in the family matter. -/
theorem exists_genWronskian_ne_zero_of_hasseWronskian_aeval_ne_zero
    {γ : σ → Polynomial R} {φ : Fin l → MvPolynomial σ R}
    (hne : Polynomial.hasseWronskian (fun i ↦ aeval γ (φ i)) ≠ 0) :
    ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0 := by
  classical
  -- Restrict the substitution to the finitely many variables occurring in the family.
  let u := Finset.univ.biUnion fun i ↦ (φ i).vars
  let δ : σ → Polynomial R := fun i ↦ if i ∈ u then γ i else 0
  have hfin : {i | (δ i).natDegree ≠ 0}.Finite := by
    refine u.finite_toSet.subset fun i hi ↦ ?_
    change i ∈ u
    by_contra hu
    exact hi (by simp [δ, hu])
  have he (i : Fin l) : aeval δ (φ i) = aeval γ (φ i) := by
    apply eval₂Hom_congr' (f₁ := algebraMap R (Polynomial R)) (g₁ := δ) (g₂ := γ) rfl _ rfl
    intro j hj _
    simp [δ, show j ∈ u from Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ _, hj⟩]
  choose s c hs hc using fun μ : Fin l ↦
    exists_hasseDeriv_aeval_eq_sum_of_finite_nonconstant δ μ hfin
  by_contra! hcon
  apply hne
  simp_rw [← he]
  rw [hasseWronskian_aeval_eq_sum δ φ s c (fun μ ν ↦ hc μ (φ ν))]
  refine Finset.sum_eq_zero fun f hf ↦ ?_
  rw [hcon f fun μ ↦ hs μ _ (Fintype.mem_piFinset.1 hf μ), map_zero, mul_zero]

variable [IsDomain R]

/-- It suffices to find independent images of suitably bounded degrees. -/
theorem exists_genWronskian_ne_zero_of_aeval {B : ℕ} {φ : Fin l → MvPolynomial σ R}
    {γ : σ → Polynomial R} (hcast : Set.InjOn (Nat.cast : ℕ → R) (Set.Iio B))
    (hd : ∀ i, (aeval γ (φ i)).natDegree < B)
    (h : LinearIndependent R fun i ↦ aeval γ (φ i)) :
    ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0 :=
  exists_genWronskian_ne_zero_of_hasseWronskian_aeval_ne_zero
    (Polynomial.hasseWronskian_ne_zero_of_linearIndependent_of_natDegree_lt hcast hd h)

private theorem linearIndependent_of_genWronskian_ne_zero {φ : Fin l → MvPolynomial σ R}
    (h : ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0) :
    LinearIndependent R φ := by
  obtain ⟨D, -, hD⟩ := h
  exact of_not_not fun hn ↦ hD (genWronskian_eq_zero_of_not_linearIndependent D hn)

/-- A substitution injective on the span gives the criterion if the cast is injective below
a strict bound on the substituted degrees. -/
theorem linearIndependent_iff_exists_genWronskian_ne_zero_of_aeval_injOn {B : ℕ}
    {φ : Fin l → MvPolynomial σ R} {γ : σ → Polynomial R}
    (hcast : Set.InjOn (Nat.cast : ℕ → R) (Set.Iio B))
    (hd : ∀ i, (aeval γ (φ i)).natDegree < B)
    (hi : Set.InjOn (aeval (R := R) γ) (Submodule.span R (Set.range φ))) :
    LinearIndependent R φ ↔
      ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0 :=
  ⟨fun h ↦ exists_genWronskian_ne_zero_of_aeval hcast hd (h.map_injOn (aeval γ).toLinearMap hi),
    linearIndependent_of_genWronskian_ne_zero⟩

/-- The criterion for weights separating the common support set. In characteristic `p`,
take `B = p` and `CharP.natCast_injOn_Iio R p`. -/
theorem linearIndependent_iff_exists_genWronskian_ne_zero_of_weight {B : ℕ}
    {φ : Fin l → MvPolynomial σ R} {w : σ → ℕ} {s : Set (σ →₀ ℕ)}
    (hw : Set.InjOn (Finsupp.weight w) s) (hφ : ∀ i, φ i ∈ restrictSupport R s)
    (hcast : Set.InjOn (Nat.cast : ℕ → R) (Set.Iio B))
    (hd : ∀ i, (weightedSubst w (φ i)).natDegree < B) :
    LinearIndependent R φ ↔
      ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0 :=
  ⟨fun h ↦ exists_genWronskian_ne_zero_of_aeval (γ := fun j ↦ Polynomial.X ^ w j)
    hcast hd ((linearIndependent_weightedSubst_iff hw hφ).mpr h),
    linearIndependent_of_genWronskian_ne_zero⟩

variable [CharZero R]

/-- A linearly independent family of polynomials over a domain of characteristic zero admits
a nonzero generalized Wronskian whose row `μ` uses a Hasse derivative of order at most `μ`. -/
theorem exists_genWronskian_ne_zero {φ : Fin l → MvPolynomial σ R}
    (h : LinearIndependent R φ) :
    ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0 := by
  obtain ⟨w, hw⟩ := exists_linearIndependent_weightedSubst h
  exact exists_genWronskian_ne_zero_of_hasseWronskian_aeval_ne_zero
    (γ := fun j ↦ Polynomial.X ^ w j) (Polynomial.hasseWronskian_ne_zero_of_linearIndependent hw)

/-- The generalized Wronskian criterion for linear independence in characteristic zero. -/
theorem linearIndependent_iff_exists_genWronskian_ne_zero {φ : Fin l → MvPolynomial σ R} :
    LinearIndependent R φ ↔
      ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0 :=
  ⟨exists_genWronskian_ne_zero, linearIndependent_of_genWronskian_ne_zero⟩

end MvPolynomial
