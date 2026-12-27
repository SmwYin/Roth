# `MvPolynomial.taylor_eq_zero_iff`

[Inventory T17](../../../PROJECT_OVERVIEW.md#t17) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Algebra-valued centers](../evidence/ForMathlib/Checks.lean#L549-L583) · [Support preservation and exact criterion](../evidence/ForMathlib/Checks.lean#L622-L659) · [Three semiring proofs](../evidence/ForMathlib/Checks.lean#L134-L156)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/Taylor.lean:102](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L102) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Translation is an algebra map on multivariate polynomials. Hasse derivatives compute its coefficients.

## Statement · Phase 1

A translated polynomial is zero exactly when the original polynomial is zero. An arbitrary set of variables and a commutative ring of coefficients.

```lean
∀ {σ : Type u_1} {A : Type u_2} [CommRing A] (α : σ → A) (P : MvPolynomial σ A), (MvPolynomial.taylor α) P = 0 ↔ P = 0
```

Use `taylor_injective` to reflect equality with the image of zero, which is zero by `map_zero`.

## Preliminary checks · Phase 2

1 body line. The one-line definition test does not apply.

**SMALL**. The current implication from injectivity is one line.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `polynomial translation preserves nonzeroness multivariate Hasse derivatives nonzero polynomial shift semiring` | [Salame, §2.2](https://www.math.tau.ac.il/~amnon/Students/roie.salame.pdf#page=10) gives the translated coefficient formula over fields. |
| General | `translated polynomial zero iff original zero algebra-valued point MvPolynomial shift injective coefficient map polynomial ring` | Follow-up `site:cslib.io "theorem MvPolynomial.shift_injective" shift` found [Cslib Frontier](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Data/MvPolynomial/Shift.html), proving full injectivity over commutative rings with injective coefficient map. |
| Aliases | `shift of a nonzero multivariate polynomial remains nonzero maximal monomial coefficient preserved translation semiring` | Leading monomial results over fields, no general semiring criterion. |
| nLab | `site:ncatlab.org nonzero polynomial multivariate shift Taylor Hasse derivatives nonzero coefficient` | Taylor and Hasse–Schmidt background, no zero criterion. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) nonzero polynomial multivariate shift Taylor Hasse derivatives nonzero coefficient` | Pointwise vanishing and choices of shift, no matching formal polynomial identity. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 nonzero polynomial multivariate shift Taylor Hasse derivatives nonzero coefficient` | The filter included older IDs and [a recent paper on point registration](https://arxiv.org/pdf/2602.16753#page=10), no relevant semiring result. |
| Local | `clean.tex` | `nonzero`, `Taylor`, `P_α` at 530, 543–549, 666 use a nonzero translated coefficient to attain the index. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Finite support and coefficients need no schemes or higher categories. |

The multivariate ring precedent gives a sufficient condition. The semiring standard for this particular conclusion is visible in mathlib’s univariate `Polynomial.taylor_eq_zero`.

## Generality and essentiality · Phases 4 and 5.5c

| Input | Role and necessity |
|---|---|
| `σ, α, P` | Arbitrary variables, center and polynomial. No nonzero assumption. |
| `[CommRing A]` | Weaken to `[CommSemiring A]`. Maximal coefficients need no subtraction. |
| Coefficient extension | If the center lies in an algebra, zero reflection of its coefficient map suffices. Testing constant polynomials forces that condition. |

**STRICTLY NARROWER THAN STANDARD**. [Checks.lean:134–156](../evidence/ForMathlib/Checks.lean#L134) proves the weakening. Any nonempty support has a maximal exponent. Only this exponent contributes to its translated coefficient, with factor one. The translated support therefore stays nonempty.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Retain standard semiring instances. |
| 2 Filters | No limits. |
| 3 Universal property | Use substitution through `aeval`. |
| 4 Substructures | Support is already finite. |
| 5 Scalars | Remove additive inverses and allow algebra-valued centers. |
| 6 Categories | No categorification needed. |
| 7 Index | Arbitrary variables. |
| 8 Witness | Zero direct `taylor` occurrences in the proof, one `taylor_injective` reference. The abstraction is `map_eq_zero_iff` for injective maps. |
| 9 Guard | Full injectivity can fail. Over the Boolean semiring, translation by one sends both `X` and `X + 1` to `X + 1`. Zero reflection still holds. |
The genuinely broader statement concerns zero alone.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Use maximal support and preservation of its coefficient instead of applying a negative translation. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Share `coeff_taylor_max` with degree preservation. Use `coeff_map` for a coefficient extension. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `A multivariate polynomial translated by a constant vector vanishes as a polynomial if and only if it was zero over any commutative semiring` | `Polynomial.comp_X_add_C_eq_zero_iff`, `MvPolynomial.coe_eq_zero_iff`, `MvPolynomial.C_eq_zero`, `MvPolynomial.expand_eq_zero` |
| Lean Finder v4.28 | `Substitution by each variable plus a constant preserves nonzero multivariate polynomials after applying an injective map to the coefficients` | `MvPolynomial.expand_ne_zero`, `MvPolynomial.expand_injective`, `Polynomial.comp_X_add_C_ne_zero_iff`, `MvPolynomial.rename_injective` |
| Loogle | `Polynomial.taylor, _ = 0 ↔ _ = 0` | `Polynomial.taylor_eq_zero` |
| LeanSearch | `A multivariate polynomial translated by a constant vector vanishes as a polynomial if and only if it was zero over any commutative semiring` | `Polynomial.comp_X_add_C_eq_zero_iff`, `MvPolynomial.mem_vanishingIdeal_iff`, `WittVector.verschiebungPoly_zero`, `MvPolynomial.C_eq_zero` |
| LeanSearch | `Substitution by each variable plus a constant preserves nonzero multivariate polynomials after applying an injective map to the coefficients` | `Polynomial.map_ne_zero_iff`, `Poly.map`, `MvPowerSeries.map_subst`, `MvPolynomial.bind₁_C_right` |
| Local source (symbol index warming) | `taylor_eq_zero` | `Polynomial.taylor_eq_zero` |
| Pinned tree `rg` | `taylor_eq_zero\|shift_eq_zero_iff\|shift_injective\|(?:theorem\|lemma) (?:map_injective_iff\|degreeOf_eq_zero_iff\|coeff_map\|support_map_of_injective)\b` | Polynomial/Taylor.lean:35,104 gives the univariate semiring result. MvPolynomial/Eval.lean:384,396 supplies `coeff_map` and `map_injective`. No multivariate translation criterion. |



Loogle `MvPolynomial.aeval, _ = 0 ↔ _ = 0` returned the `aeval_algebraMap_eq_zero_iff` family comparing two evaluations, Tower.lean:59–66. `MvPolynomial.map, _ = 0 ↔ _ = 0` had no result. The local index was warming.

**RESTATE-BEFORE-SHIP**. Keep the current `@[simp]` direction and argument order. Weaken the coefficient class. No unused arguments.

## Call sites · Phase 6

No same-file callers.

5 references across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Index.lean:77](../../../Roth/Index.lean#L77) | `Roth.exists_weight_eq_index` · Elaborated dependency at declaration starting here |
| [Roth/Index.lean:86](../../../Roth/Index.lean#L86) | `Roth.le_index_iff` · Elaborated dependency at declaration starting here |
| [Roth/Index.lean:136](../../../Roth/Index.lean#L136) | `Roth.index_eq_weightedOrder_div` · Elaborated dependency at declaration starting here |
| [Roth/Index.lean:157](../../../Roth/Index.lean#L157) | `Roth.index_mul` · Elaborated dependency at declaration starting here |
| [Roth/Index.lean:170](../../../Roth/Index.lean#L170) | `Roth.index_prod` · Elaborated dependency at declaration starting here |

Grep found no inline rederivation. Roth/Index.lean:229 invokes the univariate analogue. The five implicit uses turn nonvanishing into nonempty support or finite weighted order.

**NOT-COMPOSABLE**. `map_eq_zero_iff _` requires injectivity, absent in general and supplied in the ring proof by project code. `support_eq_empty` and `Finset.exists_le_maximal` leave preservation of the chosen coefficient unproved. Univariate leading coefficients do not solve this.

## Verdict · YES-but-generalise-first

**LITERATURE-WEAKENING · MODERATE**. Mirror the univariate semiring result, using coordinatewise maximal support in place of a single leading exponent.

```lean
@[simp] theorem taylor_eq_zero_iff {R : Type*} [CommSemiring R]
    (α : σ → R) (P : MvPolynomial σ R) : taylor α P = 0 ↔ P = 0 := by
  refine ⟨fun h ↦ support_eq_empty.mp (Finset.eq_empty_iff_forall_notMem.mpr fun d hd ↦ ?_),
    fun h ↦ by rw [h, map_zero]⟩
  obtain ⟨m, _, hm⟩ := P.support.exists_le_maximal hd
  exact mem_support_iff.mp hm.1 (by simp [← coeff_taylor_max hm α, h])
```

[Checks.lean:549–583](../evidence/ForMathlib/Checks.lean#L549) factors an algebra-valued shift through coefficient change and checks injective casts. The local `T17.lean` trial passed `lake env lean` with the weaker `∀ r : R, algebraMap R A r = 0 ↔ r = 0`. After `rw [shift_eq_taylor_map, taylor_eq_zero_iff]`, use `simp [MvPolynomial.ext_iff, coeff_map, h]`. For instance, the natural map to the Boolean semiring reflects zero while identifying one and two.

Run `$mathlib-quality-for-codex:generalise MvPolynomial.taylor_eq_zero_iff` before submitting.

The [compiled converse and zero-reflection test](../evidence/ForMathlib/Checks.lean#L622-L649) use only the zero fiber of the coefficient map.
