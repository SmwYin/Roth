# `MvPolynomial.eq_sum_Iic_hasseDeriv`

[Inventory T20](../../../PROJECT_OVERVIEW.md#t20) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Expansion over semirings and all three original statements](../evidence/ForMathlib/Checks.lean#L661-L715)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/Taylor.lean:122](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L122) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Translation is an algebra map on multivariate polynomials. Hasse derivatives compute its coefficients.

## Statement · Phase 1

Taylor expansion can sum over all nonnegative multi-indices bounded coordinatewise by r, even with infinitely many variables. A commutative ring, decidable equality on the variable set, and a finitely supported vector r bounding every partial degree of P.

```lean
∀ {σ : Type u_1} {A : Type u_2} [CommRing A] [DecidableEq σ] (α : σ → A) (r : σ →₀ ℕ) (P : MvPolynomial σ A), (∀ (j : σ), MvPolynomial.degreeOf j P ≤ r j) → P = ∑ d ≤ r, MvPolynomial.C ((MvPolynomial.eval α) ((MvPolynomial.hasseDeriv d) P)) * d.prod fun j n ↦ (MvPolynomial.X j - MvPolynomial.C (α j)) ^ n
```

Bound the translated support with `monomial_le_degreeOf` and `degreeOf_taylor`. Extend `eq_sum_support_taylor` by `Finset.sum_subset` because every additional coefficient vanishes.

## Preliminary checks · Phase 2

4 body lines. The one-line definition test does not apply.

**BIG**. The module introduction singles out this bounded version of Taylor’s formula.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `multivariate polynomial Taylor expansion Hasse derivatives partial degrees bounded multi index sum finite box` | [Salame, §2.2](https://www.math.tau.ac.il/~amnon/Students/roie.salame.pdf#page=10) defines Hasse derivatives using the translated coefficients. |
| General | `Hasse derivative expansion f(x+y) arbitrary polynomial support finite sum vanishing coefficients semiring` | [Dhar and Dvir, Def. 6.1](https://theoretics.episciences.org/13338/pdf#page=22) give the additive expansion over arbitrary fields. Zero coefficients allow any finite superset of the support. |
| Aliases | `multivariate polynomial Taylor shift expansion sum over multi-indices degree in each variable Hasse derivative interpolation` | Total-degree truncations, no exact coordinatewise formula located. |
| nLab | `site:ncatlab.org Hasse derivatives polynomial multivariate Taylor expansion multi indices degree bound individual degrees` | Hasse–Schmidt derivatives and Taylor approximation, no finite-index criterion. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Hasse derivatives polynomial multivariate Taylor expansion multi indices degree bound individual degrees` | Chain rules and Taylor approximations, no relevant summation result. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Hasse derivatives polynomial multivariate Taylor expansion multi indices degree bound individual degrees` | [Novacoski and Spivakovsky](https://arxiv.org/pdf/2203.00576#page=6) treat the univariate case. [Duals of multiplicity codes, Def. 2.1](https://arxiv.org/pdf/2505.14472#page=3) uses the multivariate additive formula. |
| Local | `clean.tex` | `Taylor`, `degree`, `P_α` at 501–528, 547–549 show the exact bounded sum over the reals and the supporting coefficients. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Finite sums of polynomial terms need neither schemes nor higher categories. |

The local box matches the original application. An additive expansion distinguishes the algebraic identity from the choice of finite index set.

## Generality and essentiality · Phases 4 and 5.5c

| Input | Role and necessity |
|---|---|
| `σ, α, P` | Arbitrary variables, center and polynomial, including zero. |
| `[CommRing A]` | Needed for differences. Pass to `CommSemiring` by introducing a second shift `β`. |
| `[DecidableEq σ]` | Supplies the Finsupp finite interval instance in Data/Finsupp/Interval.lean:85. Unneeded for an explicit finite set. |
| `r, hP` | Together imply support containment. Replace both by any finite `s` and `(taylor α P).support ⊆ s`. |

**STRICTLY NARROWER THAN STANDARD**. [Checks.lean:665–680](../evidence/ForMathlib/Checks.lean#L665) verifies the semiring and finite-set changes. [Lines 688–706](../evidence/ForMathlib/Checks.lean#L688) prove interval containment with the degree inequality alone and recover the exact original.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard semiring instances. |
| 2 Filters | No limits. |
| 3 Universal property | Substitute a second translation. |
| 4 Substructures | A finite set with support containment is sufficient. |
| 5 Scalars | Negatives only enter the ring specialization. |
| 6 Categories | No categorical machinery. |
| 7 Index | The interval is one choice among arbitrary finite index sets. |
| 8 Witness | One direct `taylor` occurrence in the body. After establishing containment, the remaining lines only need `Finset.sum_subset` and coefficient vanishing. |
| 9 Guard | Use translated support. For `P = X i` shifted by one over ℤ, the original support omits the new constant term. |
**MODERN-IDIOM**. A caller with a sparse index set can use it directly without first finding a rectangular degree bound.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Split support containment from extending a finite sum by zeros. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | `monomial_le_degreeOf` and `degreeOf_taylor_le` suffice in the interval corollary. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Multivariate Taylor expansion on a finite coordinate interval that bounds the individual degrees with Hasse derivatives evaluated at the center` | `taylorWithin`, `taylorWithinEval`, `taylorCoeffWithin`, `hasFTaylorSeriesUpToOn_pi` |
| Lean Finder v4.28 | `Expand a multivariate polynomial after two shifts as a sum over any finite superset of the support of the first shifted polynomial` | `MvPolynomial.expand_mul`, `Polynomial.expand_expand`, `MvPolynomial.expand`, `MvPolynomial.expand_bind₁` |
| Loogle | `MvPolynomial.support, Finset.Iic, _ ⊆ _` | No result |
| LeanSearch | `Multivariate Taylor expansion on a finite coordinate interval that bounds the individual degrees with Hasse derivatives evaluated at the center` | `ftaylorSeriesWithin`, `HasFTaylorSeriesUpTo.mk`, `taylorWithinEval_hasDerivAt_Ioo`, `taylorWithin` |
| LeanSearch | `Expand a multivariate polynomial after two shifts as a sum over any finite superset of the support of the first shifted polynomial` | `MvPolynomial.support`, `HasFiniteFPowerSeriesOnBall.comp_sub`, `FormalMultilinearSeries.cpolynomialAt_changeOrigin_of_finite`, `MvPowerSeries.expand_subst` |
| Local source (symbol index warming) | `sum_taylor` | `Polynomial.sum_taylor_eq` |
| Pinned tree `rg` | `taylor.*(Iic\|sum)\|sum_taylor\|eq_sum.*hasseDeriv\|support_.*subset.*Iic\|theorem (as_sum\|eval₂_eq\|sum_subset\|eval_eq_sum_range)\b` | Polynomial/Taylor.lean:208 is univariate. MvPolynomial/Basic.lean:967 and Eval.lean:72 expand ordinary monomials and substitutions. Neither requested multivariate form appeared. |



Loogle `MvPolynomial.support, MvPolynomial.eval₂, _ = _` found `MvPolynomial.eval₂_eq` and its finite variant. `Finsupp.support, Finsupp.sum, Finset.sum, _ = _` found `Finsupp.sum_of_support_subset`. The local index was warming.

**RESTATE-BEFORE-SHIP**. Retain the explicit expansion direction and `Finsupp.prod`. Keep the original assumptions only on the interval corollary.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.eval_eq_sum_Iic_hasseDeriv`.

1 reference across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Taylor.lean:25](../../../Roth/Taylor.lean#L25) | `MvPolynomial.eq_sum_box_hasseDeriv` · `simpa [Roth.box] using eq_sum_Iic_hasseDeriv α (Finsupp.equivFunOnFinite.symm r) P hP` |

Grep for both Taylor sums, `Finset.Iic r` and `sum_subset hs` found no inline reconstruction. Taylor.lean:136 evaluates the identity and Roth/Taylor.lean:25 specializes to finite variables.

**NOT-COMPOSABLE**. `Finsupp.sum_of_support_subset` handles zero padding but leaves both the Hasse coefficient identity and support inclusion. `eval₂_eq` and `Finset.sum_subset` face the same gaps. The reconstruction theorem used by the source is project infrastructure.

## Verdict · YES-but-generalise-first

**LITERATURE-WEAKENING and MODERN-IDIOM · CHEAP**. Use the additive formula with an arbitrary support superset. This composes with `Finset.sum_subset` and recovers the evaluated semiring formula in [Checks.lean:682–686](../evidence/ForMathlib/Checks.lean#L682).

```lean
theorem taylor_add_sum_of_subset {R : Type*} [CommSemiring R]
    (α β : σ → R) (P : MvPolynomial σ R)
    (s : Finset (σ →₀ ℕ)) (hs : (taylor α P).support ⊆ s) :
    taylor (β + α) P = ∑ d ∈ s, C (eval α (hasseDeriv d P)) *
      d.prod fun j n ↦ (X j + C (β j)) ^ n := by
  refine (taylor_add_sum α β P).trans (Finset.sum_subset hs fun d _ hd ↦ ?_)
  simp [← coeff_taylor, notMem_support_iff.1 hd]
```

Keep both callers unchanged. Recover T20 via `simpa [sub_eq_add_neg] using taylor_add_sum_of_subset α (-α) P _ (support_taylor_subset α r P hP)`. Run `$mathlib-quality-for-codex:generalise MvPolynomial.eq_sum_Iic_hasseDeriv` before submitting.
