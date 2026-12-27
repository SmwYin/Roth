# `MvPolynomial.degreeOf_taylor_le`

[Inventory T14](../../../PROJECT_OVERVIEW.md#t14) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Algebra-valued centers](../evidence/ForMathlib/Checks.lean#L549-L583)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/Taylor.lean:84](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L84) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Translation is an algebra map on multivariate polynomials. Hasse derivatives compute its coefficients.

## Statement · Phase 1

Translation cannot increase the degree in any single variable. An arbitrary set of variables and a commutative semiring of coefficients.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (α : σ → R) (j : σ) (P : MvPolynomial σ R), MvPolynomial.degreeOf j ((MvPolynomial.taylor α) P) ≤ MvPolynomial.degreeOf j P
```

An exponent above the original degree forces the Hasse derivative to vanish by `hasseDeriv_eq_zero_of_degreeOf_lt`. This contradicts `mem_support_taylor` for any exponent in the translated support.

## Preliminary checks · Phase 2

2 body lines. The one-line definition test does not apply.

**SMALL**. Both proof lines concern support.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"degreeOf_shift_le" MvPolynomial polynomial translation point algebra variable degree` | Initial search empty. Focused `site:cslib.io "theorem MvPolynomial.degreeOf_shift_le" shift` found [Cslib Frontier](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Data/MvPolynomial/Shift.html), with any commutative coefficient algebra and no injectivity. |
| General | `translation shift multivariate polynomial preserves individual degree each variable polynomial ring maximal monomials` | General polynomial-ring sources, no sharper coordinate bound. |
| Aliases | `Hasse derivatives shift degree bound individual degree multivariate Taylor expansion coefficient ring` | [Putz, prerequisites](https://research.vu.nl/ws/portalfiles/portal/367784086/Thesis_CasperPutz.pdf#page=32) identifies Hasse derivatives with Taylor coefficients. |
| nLab | `site:ncatlab.org multivariate polynomial individual degree remains bounded after Taylor shift Hasse derivatives` | Taylor approximation and Hasse–Schmidt operations, no coordinate estimate. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) multivariate polynomial individual degree remains bounded after Taylor shift Hasse derivatives` | Derivative bounds and chain rules, no matching substitution result. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 multivariate polynomial individual degree remains bounded after Taylor shift Hasse derivatives` | The filter returned older IDs. A targeted search for 2505.14472 gave no hits, but direct inspection of [Duals of multiplicity codes, §2](https://arxiv.org/pdf/2505.14472#page=3) confirms the translated coefficient identity over fields. |
| Local | `clean.tex` | `degree`, `Taylor`, `P_α` at 501–506, 547–548 and 666 give coordinate truncation, translated coefficients and the index application. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Finite polynomial support requires no schemes or categorical framework. |

The external Lean precedent bounds the same coordinate degree when the center belongs to a coefficient algebra.

## Generality and essentiality · Phases 4 and 5.5c

| Input | Role and necessity |
|---|---|
| `σ, j` | Arbitrary variables and the coordinate being measured. |
| `R, P` | Commutative semiring and unrestricted input, including zero. |
| `α` | Replace `σ → R` by `σ → A` for `[CommSemiring A] [Algebra R A]`. Coefficients can be evaluated in any such algebra. |

**STRICTLY NARROWER THAN STANDARD**. One verified change of target. The trial in `T14.lean` passed `lake env lean` without warnings, importing only the project Hasse derivative file. It proves the general bound independently of T14 and specializes at `A = R`. LSP diagnostics rejected the scratch path. Standalone LSP lacked the project import and automatic approval review blocked a redundant cross-check involving local source.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard polynomial instances. |
| 2 Filters | No limits. |
| 3 Universal property | `aeval` permits arbitrary algebra-valued coordinates. |
| 4 Substructures | Support bounds suffice. |
| 5 Scalars | Separate the coefficient algebra from the source. |
| 6 Categories | No categories needed. |
| 7 Index | No finite index restriction. |
| 8 Witness | One `mem_support_taylor` use, zero after switching to the general coefficient identity. |
| 9 Guard | Equality can fail under base change. Reducing `2X` modulo two at zero drops degree from one to zero. |
The broader statement uses the existing substitution API directly.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Bound each supported exponent by vanishing above the source degree. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | `degreeOf_le_iff` and `mem_support_iff` reduce the result to a coefficient computation. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Shifting the variables of a multivariate polynomial by constants does not increase the degree in any one variable` | `MvPolynomial.degreeOf_coeff_finSuccEquiv`, `MvPolynomial.degrees_rename`, `MvPolynomial.totalDegree_rename_le`, `MvPolynomial.degreeOf_le_totalDegree` |
| Lean Finder v4.28 | `The degree in one variable of a multivariate polynomial is bounded after substitution by polynomials with degree zero in other variables` | `MvPolynomial.aeval_natDegree_le`, `MvPolynomial.degreeOf_eq_natDegree`, `MvPolynomial.degreeOf_le_totalDegree`, `MvPolynomial.degreeOf_coeff_finSuccEquiv` |
| Loogle | `MvPolynomial.degreeOf, MvPolynomial.aeval, _ ≤ _` | No result |
| LeanSearch | `Shifting the variables of a multivariate polynomial by constants does not increase the degree in any one variable` | `MvPolynomial.degreeOf`, `Polynomial.algEquivAevalXAddC`, `MvPolynomial.monomial_le_degreeOf`, `MvPolynomial.degreeOf_le_totalDegree` |
| LeanSearch | `The degree in one variable of a multivariate polynomial is bounded after substitution by polynomials with degree zero in other variables` | `MvPolynomial.aeval_natDegree_le`, `MvPolynomial.degreeOf`, `MvPolynomial.degreeOf_mul_X_self`, `MvPolynomial.degreeOf_le_totalDegree` |
| Local source (symbol index unavailable) | `degreeOf_taylor` | No result |
| Pinned tree `rg` | `degreeOf_(taylor\|shift\|aeval\|eval₂\|bind₁\|subst\|comp\|map)\|natDegree_taylor\|(?:theorem\|lemma) (?:degreeOf_le_iff\|support_map_subset)\b` | Degrees.lean:235 supplies `degreeOf_le_iff`, Eval.lean:460 gives `support_map_subset`. Polynomial/Taylor.lean:93 is univariate. Neither multivariate form occurs. |



Loogle `Polynomial.taylor, Polynomial.natDegree, _ = _` found `Polynomial.natDegree_taylor`. `MvPolynomial.degreeOf, MvPolynomial.map, _ ≤ _` gave no hits. External Cslib is outside pinned mathlib.

**RESTATE-BEFORE-SHIP**. Keep the coordinate inequality and its orientation. Express the general substitution via `aeval`, retaining `taylor` in its specialization. No superfluous arguments.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.degreeOf_taylor`.

1 reference across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Index.lean:214](../../../Roth/Index.lean#L214) | `Roth.index_le_card` · `((degreeOf_taylor_le α j P).trans (hd j))` |

Grep for both name orders and degree of `taylor` or `aeval` found no rederivation. Two distinct users, including the proof of equality.

**NOT-COMPOSABLE**. First, `degreeOf_le_iff` and `mem_support_iff` still require translated coefficient vanishing. The Hasse lemmas are project work. Second, `aeval_natDegree_le` bounds univariate output by total degree. `degreeOf_eq_natDegree` and `Polynomial.natDegree_taylor` would require a new compatibility proof for translation in the other coordinates.

## Verdict · YES-but-generalise-first

**LITERATURE-WEAKENING · CHEAP**. Match Cslib’s generality without changing the definition of translation. Add this checked result alongside the coefficient theorem.

```lean
theorem degreeOf_aeval_X_add_C_le {A : Type*} [CommSemiring A] [Algebra R A]
    (α : σ → A) (j : σ) (P : MvPolynomial σ R) :
    degreeOf j (aeval (fun i ↦ X i + C (α i)) P) ≤ degreeOf j P := by
  refine degreeOf_le_iff.2 fun e he ↦ not_lt.1 fun h ↦ ?_
  exact mem_support_iff.1 he (by
    rw [coeff_aeval_X_add_C, hasseDeriv_eq_zero_of_degreeOf_lt h, map_zero])
```

Keep T14 via `degreeOf_aeval_X_add_C_le α j P`. [Checks.lean:134–150](../evidence/ForMathlib/Checks.lean#L134) uses T14 and maximal coefficients to obtain equality over the same semiring. [Lines 549–576](../evidence/ForMathlib/Checks.lean#L549) then recover the algebra bound and equality for injective coefficient maps. Prove the general bound directly first to avoid circularity.

Run `$mathlib-quality-for-codex:generalise MvPolynomial.degreeOf_taylor_le` before submitting the Taylor API.
