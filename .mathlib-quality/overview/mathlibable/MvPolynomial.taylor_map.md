# `MvPolynomial.taylor_map`

[Inventory T12](../../../PROJECT_OVERVIEW.md#t12) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/Taylor.lean:76](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L76) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Translation is an algebra map on multivariate polynomials. Hasse derivatives compute its coefficients.

## Statement · Phase 1

Changing coefficients commutes with translation when the translation vector is mapped along the same homomorphism. A homomorphism between commutative semirings, with any set of variables.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {S : Type u_3} [CommSemiring S] (f : R →+* S) (α : σ → R) (P : MvPolynomial σ R), (MvPolynomial.taylor (⇑f ∘ α)) ((MvPolynomial.map f) P) = (MvPolynomial.map f) ((MvPolynomial.taylor α) P)
```

Pass the coefficient map through substitution with `map_eval₂` and identify the images of the shifted variables.

## Preliminary checks · Phase 2

1 body line. The one-line definition test does not apply.

**SMALL**. The sole tactic expands translation and commutes substitution with a coefficient map.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Taylor shift" multivariate polynomial ring homomorphism "coefficient" changing coefficients` | [Problem 4.1](https://lib.ysu.am/disciplines_bk/4cb64a686f03cdb43b7e1dbea486be56.pdf#page=53) treats computation of univariate Taylor shifts. |
| General | `polynomial variables translation commutes with mapping coefficients arbitrary ring homomorphism shift map_shift_ringHom` | Follow-up `site:cslib.io "theorem MvPolynomial.map_shift_ringHom" shift ring homomorphism` found [Cslib Frontier](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Data/MvPolynomial/Shift.html). Same semirings and variables, reversed equality. Its separate `map_shift` allows points in algebras. |
| Aliases | `naturality of translation substitution homomorphism polynomial ring change of scalars multivariate` | [Clemson, substitution](https://www.math.clemson.edu/~macaule/classes/f18_math8510/slides/f18_math8510_lecture-rings-03_h.pdf#page=13) gives uniqueness from coefficients and variables. Apply this to both composites. |
| nLab | `site:ncatlab.org "Taylor shift" multivariate ring homomorphism polynomial coefficient mapping` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Taylor shift" multivariate ring homomorphism polynomial coefficient mapping` | Hypergeometric shifts and computation of polynomial shifts, no matching base change statement. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Taylor shift" multivariate ring homomorphism polynomial coefficient mapping` | No hits after the date filter. |
| Local | `clean.tex` | `coefficient maps`, `Taylor`, `P_α` at 154–155, 501–506 and 547–548 motivate changing scalars and shifting at real points separately. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Polynomial substitution in commutative semirings needs neither scheme theory nor categorical machinery. |

The ring-homomorphism law has independent precedent. Allowing algebra-valued centers changes the codomain of the translation operator itself.

## Generality and essentiality · Phases 4 and 5.5c

| Input | Role and necessity |
|---|---|
| `σ` | Arbitrary variables, shared by the centers and both polynomials. |
| `R, S` | Both commutative semiring instances supply the corresponding `MvPolynomial` operations. |
| `f` | A unital semiring homomorphism transports coefficients and centers. No injectivity needed. |
| `α, P` | Independent point and polynomial. A variable polynomial detects every coordinate of the point. |

**MAXIMALLY GENERAL** for this translation operator. No unused hypothesis or mechanical weakening.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard semiring instances. |
| 2 Filters | No limits. |
| 3 Universal property | Substitution already uses the free algebra property via `aeval`. |
| 4 Substructures | No restricted domain. |
| 5 Scalars | Arbitrary coefficient map, no tower needed. |
| 6 Categories | No useful extra structure. |
| 7 Index | Unrestricted variables. |
| 8 Witness | One textual use of `taylor` in the body, zero after unfolding. The translation law specializes `map_eval₂`. |
| 9 Guard | The target center is forced. Set `P = X i` and compare constant terms to recover `f (α i)`. |
No beneficial modernization in this signature.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Transport the substitution through `map f` and simplify each shifted variable. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | `aeval_def`, `map_eval₂` and `Function.comp_def` suffice after unfolding. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `changing coefficients of a multivariate polynomial commutes with Taylor translation when mapping the shift vector by the same homomorphism` | `Polynomial.map_taylor`, `Polynomial.coe_taylorEquiv`, `Polynomial.toAlgHom_taylorEquiv`, `Polynomial.taylorAlgHom_apply` |
| Lean Finder v4.28 | `mapping coefficients commutes with polynomial substitution under ring homomorphisms` | `Polynomial.coeff_map_eq_comp`, `MvPolynomial.coeff_map`, `Polynomial.map_expand`, `Polynomial.coeff_map` |
| Loogle | `Polynomial.taylor, Polynomial.map, _ = _` | `Polynomial.map_taylor` |
| LeanSearch | `changing coefficients of a multivariate polynomial commutes with Taylor translation when mapping the shift vector by the same homomorphism` | `MvPowerSeries.mapAlgHom`, `MvPolynomial.mapAlgHom`, `MvPowerSeries.map`, `Polynomial.map_taylor` |
| LeanSearch | `mapping coefficients commutes with polynomial substitution under ring homomorphisms` | `MvPolynomial.map_bind₁`, `MvPolynomial.map_eval₂`, `MvPolynomial.eval₂Hom_map_hom`, `MvPolynomial.hom_bind₁` |
| Local source (symbol index unavailable) | `taylor_map` | No result |
| Pinned tree `rg` | `taylor_map\b\|map_taylor\b\|map_shift_ringHom\|MvPolynomial\.shift\b\|(?:theorem\|lemma) (?:map_eval₂\|eval₂_map\|map_aeval_eq_aeval_map\|map_bind₁)\b` | `Polynomial.map_taylor` in Algebra/Polynomial/Taylor.lean:120 is univariate. Algebra/MvPolynomial/Eval.lean:365,441 gives `map_eval₂` and `eval₂_map`. No named multivariate translation law. |



Loogle `MvPolynomial.map, MvPolynomial.eval₂, _ = _` confirmed both substitution lemmas. `MvPolynomial.map, MvPolynomial.aeval, _ = _` also returned `MvPolynomial.map_aeval_eq_aeval_map` and its `_map` variant. Exact source grep found neither multivariate name at the pin. Cslib Frontier is external.

**REFACTOR**. Prefer `map f (taylor α P) = taylor (f ∘ α) (map f P)` as `map_taylor`. The left side matches any mapped translation without requiring a syntactically composed center. This agrees with univariate `@[simp]`. Avoid registering both directions. No superfluous arguments.

## Call sites · Phase 6

No same-file callers.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep for both names, mapped translations and `map_eval₂` in Roth and ForMathlib found no rederivation. Taylor.lean:61 uses the variable center `X`, outside the image of the constant embedding.

**COMPOSABLE after unfolding, trivial simp composition under Phase 6b**. In `T12Math.lean`, importing only `Mathlib.Algebra.MvPolynomial.Eval`, both tests passed with `lake env lean`. Expanding only `taylor` leaves `simp [aeval_def, map_eval₂, Function.comp_def]`. Expanding `aeval` as well leaves `simp [map_eval₂, Function.comp_def]`. Direct `(map_eval₂ …).symm` and a `simpa using` attempt hit the heartbeat limit. Rewriting then simplifying the shifted variables passed in `T12Exact.lean`.

## Verdict · BORDERLINE-needs-human

The exact independent precedent and univariate pattern support a named rewrite at full semiring generality. Pinned mathlib solves the expanded goal by simplification. With zero callers, defer a standalone addition.

1. Should the Taylor API ship `map_taylor` in the univariate direction for consistency despite the short simplification?

If yes, include it with the Taylor operator in `Mathlib/Algebra/MvPolynomial/Taylor.lean`. Otherwise omit the helper and inline the simplification if needed. Re-run `$mathlib-quality-for-codex:mathlibable MvPolynomial.taylor_map` after deciding.
