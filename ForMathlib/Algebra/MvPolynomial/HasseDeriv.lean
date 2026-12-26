/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/
module

public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.Algebra.Polynomial.HasseDeriv
public import Mathlib.Data.Finsupp.Weight
import Mathlib.Data.Nat.Choose.Bounds

/-!
# Multivariate Hasse derivatives

For a multi-index `d : σ →₀ ℕ` the *Hasse derivative* `Δ_d` is the `R`-linear map acting on
monomials by `Δ_d (X ^ k) = (∏ j, (k j).choose (d j)) • X ^ (k - d)`. It vanishes unless
`d ≤ k`, because the binomial coefficients vanish.  Over a `ℚ`-algebra it agrees with
`(∏ j, (d j)!)⁻¹ • ∏ j, ∂_j ^ (d j)`.

## Main definitions

* `MvPolynomial.hasseCoeff d k`: the binomial factor `∏ j, (k j).choose (d j)`.
* `MvPolynomial.hasseDeriv d`: the multivariate Hasse derivative `Δ_d`.

## Main results

* `MvPolynomial.coeff_hasseDeriv`: `[X^e] Δ_d P = hasseCoeff d (e + d) * [X^(e + d)] P`.
* `MvPolynomial.hasseDeriv_hasseDeriv`: the composition rule
  `Δ_d Δ_e = hasseCoeff d (d + e) • Δ_{d + e}`.
* `MvPolynomial.pderiv_hasseDeriv`: `∂_j Δ_d = (d j + 1) • Δ_{d + e_j}`.
* `MvPolynomial.hasseDeriv_single_toMvPolynomial`, `MvPolynomial.uniqueAlgEquiv_hasseDeriv`:
  compatibility with the univariate `Polynomial.hasseDeriv`.
* `MvPolynomial.coeff_aeval_X_add_C` identifies the coefficients after translation in an
  arbitrary commutative algebra. At the generic point this gives the Leibniz rule
  `MvPolynomial.hasseDeriv_mul`.
* `MvPolynomial.factorial_smul_hasseDeriv_single` relates Hasse derivatives to iterated
  partial derivatives without dividing by factorials.
-/

@[expose] public section

namespace MvPolynomial

variable {σ R : Type*} [CommSemiring R]

/-- The binomial factor `∏ j, (k j).choose (d j)` (a product over the support of `d`). -/
def hasseCoeff (d k : σ →₀ ℕ) : ℕ := d.prod fun j ↦ (k j).choose

/-- The multivariate Hasse derivative `Δ_d`: the `R`-linear map sending `monomial k a` to
`monomial (k - d) (hasseCoeff d k * a)` (see `hasseDeriv_monomial`). The coefficient
`hasseCoeff d k` vanishes unless `d ≤ k`, so the truncated subtraction `k - d` is harmless. -/
noncomputable def hasseDeriv (d : σ →₀ ℕ) : MvPolynomial σ R →ₗ[R] MvPolynomial σ R :=
  Finsupp.lsum R (fun k : σ →₀ ℕ ↦
      (monomial (k - d)).comp (LinearMap.lsmul R R (hasseCoeff d k : R))) ∘ₗ
    (AddMonoidAlgebra.coeffLinearEquiv R).toLinearMap

/-- `Δ_d (a X^k) = hasseCoeff d k * a X^(k - d)`. -/
@[simp]
theorem hasseDeriv_monomial (d k : σ →₀ ℕ) (a : R) :
    hasseDeriv d (monomial k a) = monomial (k - d) ((hasseCoeff d k : R) * a) := by
  simp [hasseDeriv]

/-- Expansion of `Δ_d P` as a sum over the support of `P`. -/
theorem hasseDeriv_apply (d : σ →₀ ℕ) (P : MvPolynomial σ R) :
    hasseDeriv d P = ∑ k ∈ P.support, monomial (k - d) ((hasseCoeff d k : R) * P.coeff k) :=
  rfl

/-- The binomial factor `hasseCoeff d k` vanishes exactly when `d ≰ k`. -/
theorem hasseCoeff_eq_zero_iff (d k : σ →₀ ℕ) : hasseCoeff d k = 0 ↔ ¬d ≤ k := by
  simp [hasseCoeff, Finsupp.prod, Finset.prod_eq_zero_iff, Nat.choose_eq_zero_iff, Finsupp.le_iff,
    not_forall]

/-- The binomial factor of the zeroth derivative is `1` (the empty product). -/
@[simp]
theorem hasseCoeff_zero_left (k : σ →₀ ℕ) : hasseCoeff 0 k = 1 := by
  simp [hasseCoeff]

/-- The binomial factor of the derivative `n e_j` is the single binomial coefficient
`(k j).choose n`. -/
@[simp]
theorem hasseCoeff_single_left (j : σ) (n : ℕ) (k : σ →₀ ℕ) :
    hasseCoeff (Finsupp.single j n) k = (k j).choose n := by
  simp [hasseCoeff]

/-- Over a finite index type, the binomial factor is the product over all variables. -/
theorem hasseCoeff_eq_prod [Fintype σ] (d k : σ →₀ ℕ) : hasseCoeff d k = ∏ j, (k j).choose (d j) :=
  d.prod_fintype _ fun _ ↦ Nat.choose_zero_right _

/-- Splitting the binomial factor along one coordinate `i` in which `k'` vanishes. -/
theorem hasseCoeff_single_add {i : σ} {n : ℕ} {k' : σ →₀ ℕ} (hi : k' i = 0) (d : σ →₀ ℕ) :
    hasseCoeff d (Finsupp.single i n + k') = n.choose (d i) * hasseCoeff (d.erase i) k' := by
  classical
  rw [hasseCoeff, ← Finsupp.mul_prod_erase' d i _ (by simp), hasseCoeff]
  congr 1
  · simp [hi]
  · refine Finsupp.prod_congr fun j hj ↦ ?_
    rw [Finsupp.support_erase] at hj
    simp [Finsupp.single_eq_of_ne (Finset.ne_of_mem_erase hj)]

/-- Pascal's rule for the binomial factor in one coordinate. -/
theorem hasseCoeff_add_single (d k : σ →₀ ℕ) (i : σ) :
    hasseCoeff d (k + Finsupp.single i 1) =
      hasseCoeff d k + if d i = 0 then 0 else hasseCoeff (d - Finsupp.single i 1) k := by
  have he : (d - Finsupp.single i 1).erase i = d.erase i := by
    ext j
    by_cases h : j = i <;> simp [h]
  rw [← Finsupp.single_add_erase i k, add_right_comm, ← Finsupp.single_add]
  simp only [hasseCoeff_single_add Finsupp.erase_same, he]
  cases hd : d i with
  | zero => simp [hd]
  | succ n => simp [hd, Nat.choose_succ_succ', ← add_mul, add_comm ((k i).choose n)]

/-- The product rule for multiplication by one variable. -/
theorem hasseDeriv_mul_X (d : σ →₀ ℕ) (P : MvPolynomial σ R) (i : σ) :
    hasseDeriv d (P * X i) = hasseDeriv d P * X i +
      if d i = 0 then 0 else hasseDeriv (d - Finsupp.single i 1) P := by
  induction P using MvPolynomial.induction_on' with
  | add p q hp hq =>
    rw [add_mul, map_add, hp, hq, map_add, add_mul, add_add_add_comm]
    split <;> simp
  | monomial k a =>
    have h : monomial (k + Finsupp.single i 1 - d) ((hasseCoeff d k : R) * a) =
        hasseDeriv d (monomial k a) * X i := by
      by_cases hdk : d ≤ k
      · simp [X, monomial_mul_monomial, tsub_add_eq_add_tsub hdk]
      · simp [(hasseCoeff_eq_zero_iff d k).2 hdk]
    rw [← h, X, monomial_mul_monomial, mul_one, hasseDeriv_monomial, hasseCoeff_add_single,
      Nat.cast_add, add_mul, map_add]
    split_ifs with hi
    · simp
    · have he : k + Finsupp.single i 1 - d = k - (d - Finsupp.single i 1) :=
        tsub_eq_tsub_of_add_eq_add (by
          rw [add_right_comm, add_assoc, Finsupp.sub_add_single_one_cancel hi])
      rw [he, hasseDeriv_monomial]

/-- The coefficient identity `[X^e] Δ_d P = hasseCoeff d (e + d) * [X^(e + d)] P`, the main
computational interface to `hasseDeriv`. -/
theorem coeff_hasseDeriv (d e : σ →₀ ℕ) (P : MvPolynomial σ R) :
    (hasseDeriv d P).coeff e = (hasseCoeff d (e + d) : R) * P.coeff (e + d) := by
  classical
  induction P using MvPolynomial.induction_on' with
  | monomial k a =>
    rw [hasseDeriv_monomial, coeff_monomial, coeff_monomial]
    by_cases hk : k = e + d
    · simp [hk]
    by_cases hdk : d ≤ k
    · simp [hk, tsub_eq_iff_eq_add_of_le hdk]
    · simp [hk, (hasseCoeff_eq_zero_iff d k).2 hdk]
  | add p q hp hq => simp [hp, hq, mul_add]

/-- `Δ_0` is the identity, pointwise version of `hasseDeriv_zero`. -/
theorem hasseDeriv_zero_apply (P : MvPolynomial σ R) : hasseDeriv 0 P = P := by
  ext e
  simp [coeff_hasseDeriv]

/-- `Δ_0` is the identity, since all binomial coefficients `(k j).choose 0` equal `1`. -/
@[simp]
theorem hasseDeriv_zero : hasseDeriv (0 : σ →₀ ℕ) = (LinearMap.id : MvPolynomial σ R →ₗ[R] _) :=
  LinearMap.ext hasseDeriv_zero_apply

/-- A Hasse derivative of nonzero order kills constants. -/
theorem hasseDeriv_C {d : σ →₀ ℕ} (hd : d ≠ 0) (a : R) : hasseDeriv d (C a) = 0 := by
  rw [C_apply, hasseDeriv_monomial, (hasseCoeff_eq_zero_iff d 0).2 (by simpa using hd)]
  simp

/-- `hasseDeriv` commutes with change of coefficients along a ring homomorphism. -/
@[simp]
theorem hasseDeriv_map {S : Type*} [CommSemiring S] (f : R →+* S) (d : σ →₀ ℕ)
    (P : MvPolynomial σ R) : hasseDeriv d (map f P) = map f (hasseDeriv d P) := by
  ext e
  simp [coeff_hasseDeriv, coeff_map]

/-- `hasseDeriv` commutes with renaming variables along an injective map, provided the
multi-index is transported along the same map. -/
theorem hasseDeriv_rename {τ : Type*} {f : σ → τ} (hf : Function.Injective f) (d : σ →₀ ℕ)
    (P : MvPolynomial σ R) :
    hasseDeriv (d.mapDomain f) (rename f P) = rename f (hasseDeriv d P) := by
  induction P using MvPolynomial.induction_on' with
  | monomial k a =>
    simp [rename_monomial, hasseCoeff, Finsupp.prod_mapDomain_index_inj hf,
      Finsupp.mapDomain_apply_of_injective hf, ← Finsupp.mapDomain_tsub hf]
  | add p q hp hq => simp [hp, hq]

/-- The multivariate form of `Nat.choose_mul`: the binomial factors of `Δ_d ∘ Δ_e` and of
`Δ_{d + e}` agree up to the constant `hasseCoeff d (d + e)`. -/
theorem hasseCoeff_mul_hasseCoeff (f d e : σ →₀ ℕ) :
    hasseCoeff d (f + d) * hasseCoeff e (f + d + e) =
      hasseCoeff d (d + e) * hasseCoeff (d + e) (f + (d + e)) := by
  classical
  simp only [hasseCoeff]
  have hd : d.support ⊆ d.support ∪ e.support := Finset.subset_union_left
  rw [Finsupp.prod_of_support_subset _ hd _ fun _ _ ↦ Nat.choose_zero_right _,
    Finsupp.prod_of_support_subset _ Finset.subset_union_right _
      fun _ _ ↦ Nat.choose_zero_right _,
    Finsupp.prod_of_support_subset _ hd _ fun _ _ ↦ Nat.choose_zero_right _,
    Finsupp.prod_of_support_subset _ Finsupp.support_add _ fun _ _ ↦ Nat.choose_zero_right _,
    ← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
  exact Finset.prod_congr rfl fun i _ ↦ by
    simpa [← add_assoc, mul_comm, ← Nat.choose_symm_add (a := d i) (b := e i)] using
      (Nat.choose_mul (n := f i + d i + e i) (k := d i + e i) (s := e i)
        (Nat.le_add_left (e i) (d i))).symm

/-- The composition rule `Δ_d Δ_e P = hasseCoeff d (d + e) • Δ_{d + e} P`, where
`hasseCoeff d (d + e) = ∏ j, (d j + e j).choose (d j)`. See
`hasseDeriv_hasseDeriv_of_disjoint` for the case where the factor is `1`. -/
theorem hasseDeriv_hasseDeriv (d e : σ →₀ ℕ) (P : MvPolynomial σ R) :
    hasseDeriv d (hasseDeriv e P) = (hasseCoeff d (d + e) : R) • hasseDeriv (d + e) P := by
  ext f
  rw [coeff_smul, coeff_hasseDeriv, coeff_hasseDeriv, coeff_hasseDeriv, smul_eq_mul, ← mul_assoc,
    ← mul_assoc, ← Nat.cast_mul, ← Nat.cast_mul, hasseCoeff_mul_hasseCoeff, add_assoc]

/-- The composition rule `Δ_d Δ_e = Δ_{d + e}` when `d` and `e` have disjoint supports, so that
the binomial factor in `hasseDeriv_hasseDeriv` is `1`. -/
theorem hasseDeriv_hasseDeriv_of_disjoint {d e : σ →₀ ℕ} (h : Disjoint d.support e.support)
    (P : MvPolynomial σ R) : hasseDeriv d (hasseDeriv e P) = hasseDeriv (d + e) P := by
  rw [hasseDeriv_hasseDeriv, show hasseCoeff d (d + e) = 1 from
    Finset.prod_eq_one fun i hi ↦ by
      simp [Finsupp.notMem_support_iff.1 (Finset.disjoint_left.1 h hi)], Nat.cast_one, one_smul]

/-- The first Hasse derivative in one coordinate is the partial derivative. -/
theorem hasseDeriv_single_one (j : σ) (P : MvPolynomial σ R) :
    hasseDeriv (Finsupp.single j 1) P = pderiv j P := by
  ext e
  simp [coeff_hasseDeriv, coeff_pderiv, mul_comm]

/-- The partial derivative of `Δ_d P` in coordinate `j` is `(d j + 1) • Δ_{d + e_j} P`. -/
theorem pderiv_hasseDeriv (j : σ) (d : σ →₀ ℕ) (P : MvPolynomial σ R) :
    pderiv j (hasseDeriv d P) = ((d j + 1 : ℕ) : R) • hasseDeriv (d + Finsupp.single j 1) P := by
  rw [← hasseDeriv_single_one, hasseDeriv_hasseDeriv, add_comm (Finsupp.single j 1)]
  simp

/-- Multiplying the Hasse derivative in a single variable by `n!` gives the iterated
partial derivative, over any commutative semiring. -/
theorem factorial_smul_hasseDeriv_single (j : σ) (n : ℕ) (P : MvPolynomial σ R) :
    (n.factorial : R) • hasseDeriv (Finsupp.single j n) P = (⇑(pderiv (R := R) j))^[n] P := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply', ← ih, Derivation.map_smul, pderiv_hasseDeriv, smul_smul,
      Finsupp.single_eq_same, ← Finsupp.single_add, Nat.factorial_succ, Nat.cast_mul, mul_comm]

/-- `Δ_d` lowers the degree in the variable `j` by at least `d j`. -/
theorem degreeOf_hasseDeriv_le (j : σ) (d : σ →₀ ℕ) (P : MvPolynomial σ R) :
    degreeOf j (hasseDeriv d P) ≤ degreeOf j P - d j := by
  refine degreeOf_le_iff.2 fun m hm ↦ ?_
  rw [mem_support_iff, coeff_hasseDeriv] at hm
  have := monomial_le_degreeOf j (mem_support_iff.2 (right_ne_zero_of_mul hm))
  exact Nat.le_sub_of_add_le this

/-- A bound on the degree of `P` in `j` is a bound on the degree of `Δ_d P` in `j`. -/
theorem degreeOf_hasseDeriv_le_of_le {j : σ} {d : σ →₀ ℕ} {P : MvPolynomial σ R} {n : ℕ}
    (h : degreeOf j P ≤ n) : degreeOf j (hasseDeriv d P) ≤ n :=
  (degreeOf_hasseDeriv_le j d P).trans ((Nat.sub_le _ _).trans h)

/-- `Δ_d P = 0` as soon as `d j` exceeds the degree of `P` in some variable `j`. -/
theorem hasseDeriv_eq_zero_of_degreeOf_lt {j : σ} {d : σ →₀ ℕ} {P : MvPolynomial σ R}
    (h : degreeOf j P < d j) : hasseDeriv d P = 0 := by
  ext e
  simp [coeff_hasseDeriv, notMem_support_iff.1
    (notMem_support_of_degreeOf_lt j (s := e + d) (h.trans_le (by simp)))]

/-- The coefficient of `X^d` after translating the variables by `α` is the Hasse derivative
of order `d` evaluated at `α`. The translation can take values in any commutative `R`-algebra. -/
theorem coeff_aeval_X_add_C {S : Type*} [CommSemiring S] [Algebra R S] (α : σ → S)
    (d : σ →₀ ℕ) (P : MvPolynomial σ R) :
    (aeval (fun i ↦ X i + C (α i)) P).coeff d = aeval α (hasseDeriv d P) := by
  classical
  induction P using MvPolynomial.induction_on generalizing d with
  | C a =>
    by_cases hd : d = 0
    · subst d
      simp
    · simp [coeff_C, Ne.symm hd, hasseDeriv_C hd]
  | add p q hp hq => simp [hp, hq]
  | mul_X p i hp =>
    rw [map_mul, aeval_X, mul_add, mul_comm _ (C _), hasseDeriv_mul_X]
    by_cases hi : d i = 0 <;> simp [coeff_mul_X', hi, hp, add_comm, mul_comm (α i)]

/-- The Leibniz rule for multivariate Hasse derivatives. -/
theorem hasseDeriv_mul [DecidableEq σ] (d : σ →₀ ℕ) (f g : MvPolynomial σ R) :
    hasseDeriv d (f * g) =
      ∑ x ∈ Finset.antidiagonal d, hasseDeriv x.1 f * hasseDeriv x.2 g := by
  have h (e : σ →₀ ℕ) (P : MvPolynomial σ R) :
      (aeval (fun i ↦ X i + C (X i : MvPolynomial σ R)) P).coeff e = hasseDeriv e P := by
    rw [coeff_aeval_X_add_C, aeval_X_left_apply]
  simp_rw [← h, map_mul, coeff_mul]

/-- If every positive order Hasse derivative of `f` up to `d` vanishes, `f` factors out. -/
theorem hasseDeriv_mul_of_hasseDeriv_eq_zero {d : σ →₀ ℕ} {f g : MvPolynomial σ R}
    (hf : ∀ a ≤ d, a ≠ 0 → hasseDeriv a f = 0) :
    hasseDeriv d (f * g) = f * hasseDeriv d g := by
  classical
  rw [hasseDeriv_mul, Finset.sum_eq_single_of_mem (0, d) (by simp)]
  · simp
  · rintro ⟨a, b⟩ hab hne
    rw [Finset.mem_antidiagonal] at hab
    have ha : a ≠ 0 := by rintro rfl; simp_all
    simp [hf a (hab ▸ le_self_add) ha]

/-- A factor independent of the variables in the support of `d` passes through `hasseDeriv d`. -/
theorem hasseDeriv_mul_of_degreeOf_eq_zero {d : σ →₀ ℕ} {f g : MvPolynomial σ R}
    (hf : ∀ j ∈ d.support, degreeOf j f = 0) : hasseDeriv d (f * g) = f * hasseDeriv d g :=
  hasseDeriv_mul_of_hasseDeriv_eq_zero fun a had ha ↦ by
    obtain ⟨j, hj⟩ := Finsupp.support_nonempty_iff.2 ha
    exact hasseDeriv_eq_zero_of_degreeOf_lt <| by
      rw [hf j (Finsupp.support_mono had hj)]
      exact Nat.pos_of_ne_zero (Finsupp.mem_support_iff.1 hj)

/-- The operator `Δ_{n e_j}` restricted to polynomials in the single variable `X j` is the
univariate Hasse derivative `Polynomial.hasseDeriv n`. -/
theorem hasseDeriv_single_toMvPolynomial (j : σ) (n : ℕ) (f : Polynomial R) :
    hasseDeriv (Finsupp.single j n) (f.toMvPolynomial j) =
      (Polynomial.hasseDeriv n f).toMvPolynomial j := by
  induction f using Polynomial.induction_on' with
  | add p q hp hq => simp [hp, hq]
  | monomial m a =>
    simp [-map_natCast, Polynomial.toMvPolynomial, X_pow_eq_monomial, C_mul_monomial,
      Finsupp.single_tsub, mul_assoc]

/-- For a single variable, `hasseDeriv` corresponds to `Polynomial.hasseDeriv` under
`MvPolynomial.uniqueAlgEquiv`. -/
theorem uniqueAlgEquiv_hasseDeriv [Unique σ] (d : σ →₀ ℕ) (P : MvPolynomial σ R) :
    uniqueAlgEquiv R σ (hasseDeriv d P) =
      Polynomial.hasseDeriv (d default) (uniqueAlgEquiv R σ P) := by
  ext m
  rw [coeff_uniqueAlgEquiv, coeff_hasseDeriv, Polynomial.hasseDeriv_coeff, coeff_uniqueAlgEquiv]
  conv_lhs => rw [Finsupp.unique_single d]
  simp [Finsupp.single_add]

/-- The binomial factor of a Hasse derivative at `k` is at most `2 ^ |k|`. -/
theorem hasseCoeff_le_two_pow (d k : σ →₀ ℕ) : hasseCoeff d k ≤ 2 ^ k.degree := by
  calc hasseCoeff d k = ∏ j ∈ d.support, (k j).choose (d j) := rfl
    _ ≤ ∏ j ∈ d.support, 2 ^ k j := Finset.prod_le_prod fun j _ ↦ Nat.choose_le_two_pow _ _
    _ = 2 ^ ∑ j ∈ d.support, k j := Finset.prod_pow_eq_pow_sum _ _ _
    _ ≤ 2 ^ k.degree := Nat.pow_le_pow_right two_pos <|
        Finset.sum_le_sum_of_ne_zero fun j _ hj ↦ Finsupp.mem_support_iff.2 hj

end MvPolynomial
