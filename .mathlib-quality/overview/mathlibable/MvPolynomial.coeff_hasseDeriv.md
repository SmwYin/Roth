# `MvPolynomial.coeff_hasseDeriv`

[Inventory H12](../../../PROJECT_OVERVIEW.md#h12) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:139](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L139) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

The coefficient at `e` after differentiation is the original coefficient at `e + d` multiplied by the binomial factor for that exponent. The polynomial has coefficients in a commutative semiring and both multi-indices are arbitrary.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (d e : σ →₀ ℕ) (P : MvPolynomial σ R), ((MvPolynomial.hasseDeriv d) P).coeff e = ↑(MvPolynomial.hasseCoeff d (e + d)) * P.coeff (e + d)
```

Reduces by additivity to `hasseDeriv_monomial`. For `d ≤ k`, `tsub_eq_iff_eq_add_of_le` detects the desired exponent, and otherwise `hasseCoeff_eq_zero_iff` kills the term.

## Preliminary checks · Phase 2

10 body lines. The one-line definition test does not apply.

**BIG** · Main computational theorem listed in the module.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivative" "products of binomial coefficients" multi-index coefficient polynomial` | [IEEE paper p. 2374](https://perso.ens-lyon.fr/gilles.villard/BIBLIOGRAPHIE/PDF/ieee-2015.pdf#page=5) gives the polynomial formula over a commutative ring. Set the input exponent to `e + d`. |
| General | `"Hasse derivative" multi-index "power series" binomial coefficient several variables` | [Cherry–Toropu p. 362](https://www.impan.pl/shop/en/publication/transaction/download/product/83782#page=12) uses the same shift for formal power series. |
| Aliases | `"divided derivatives" polynomial "multi-index" coefficient shift binomial` | Normalized derivatives in auxiliary functions, no further generality. |
| nLab | `site:ncatlab.org "Hasse derivatives" monomial coefficient multivariate` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" monomial coefficient multivariate` | [Finite-field question](https://math.stackexchange.com/questions/2608977/rank-of-a-polynomial-function-over-finite-fields) uses the shifted monomial sum. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" monomial coefficient multivariate` | Web results led to older preprints. A full-text check of `the product of binomial coefficients` in [Machida (2025), §4.1.1](https://arxiv.org/pdf/2507.05592#page=13) confirms the monomial factors. |
| Local | `clean.tex` | `Hasse`, `e_j+d_j` at 147–154 give this precise coefficient identity. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Formal coefficient extraction needs no schemes or categorical data. |

The standard formula has one potential source exponent per output. Power series use the same rule but require a separate derivative on infinite coefficient families.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Arbitrary variables extend finite tuples. |
| `R`, `[CommSemiring R]` | Coefficients, natural cast and polynomial linear map. No field or additive inverses required. |
| `d` | Order fixes the shift and factor. |
| `e` | Output exponent, unrestricted. |
| `P` | Input polynomial, unrestricted. |

**MAXIMALLY GENERAL** for the polynomial operator, no weakenings. Extending to series is a separate construction.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Already typeclass-based. |
| 2 Filters | Finite support. |
| 3 Universal property | Computational formula. |
| 4 Substructures | No closure. |
| 5 Scalars | Already semirings. |
| 6 Categories | No morphisms. |
| 7 Index | Natural powers intrinsic. |
| 8 Witness | Zero bare `hasseDeriv` or `hasseCoeff` occurrences, one monomial rewrite and one vanishing lemma. Both depend on the specified operator. An abstract map would require supplying those same laws. |
| 9 Guard | Ordinary iteration introduces factorials and loses the formula in positive characteristic. |

No modernization needed.

| Strategy | Assessment |
|---|---|
| Topology | No neighborhoods. |
| Algebra | Monomial induction matches `MvPolynomial.coeff_pderiv`. |
| Analysis | No limits. |
| Categories | No construction. |
| Helpers | Use proposed monomial and vanishing lemmas. Existing truncated subtraction handles the admissible case. |

**MATHLIB-IDIOMATIC**. Risk N/A for a theorem.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `coefficient of a multivariate Hasse derivative equals the shifted coefficient times a product of binomial coefficients` | `Polynomial.hasseDeriv_coeff`, `LaurentSeries.hasseDeriv_coeff`, `Polynomial.hasseDeriv_monomial`, `Polynomial.hasseDeriv_apply` |
| Lean Finder v4.28 | `coefficient formula for the higher Hasse derivative of a polynomial over a semiring` | `Polynomial.hasseDeriv_coeff`, `Polynomial.hasseDeriv_apply`, `Polynomial.coeff_iterate_derivative`, `Polynomial.hasseDeriv_monomial` |
| Loogle | `Polynomial.hasseDeriv, Polynomial.coeff, _ = _ * _` | Unavailable. See search notes. |
| LeanSearch | `coefficient of a multivariate Hasse derivative equals the shifted coefficient times a product of binomial coefficients` | `LaurentSeries.hasseDeriv_coeff`, `Polynomial.hasseDeriv_coeff`, `LaurentSeries.hasseDeriv`, `Polynomial.taylor_coeff` |
| LeanSearch | `coefficient formula for the higher Hasse derivative of a polynomial over a semiring` | `Polynomial.hasseDeriv_coeff`, `Polynomial.iterate_derivative_eq_factorial_smul_sum`, `Polynomial.coeff_iterate_derivative`, `Polynomial.hasseDeriv_apply` |
| Local source (symbol index unavailable) | `coeff_hasseDeriv` | No result |
| Pinned tree `rg` | `MvPolynomial\.coeff_hasseDeriv\|(?:lemma\|theorem) (?:coeff_hasseDeriv\|hasseDeriv_coeff\|coeff_pderiv\|coeff_hasse_deriv)\b` | `Polynomial.hasseDeriv_coeff` in `Algebra/Polynomial/HasseDeriv.lean` 67 has scalar indices. `MvPolynomial.coeff_pderiv` in `Algebra/MvPolynomial/PDeriv.lean` 121 is first order. |



Loogle rejected identifiers `Polynomial.coeff` and `MvPolynomial.coeff`. Typed retries `Polynomial.hasseDeriv, _ = _ * _` and `MvPolynomial.pderiv, _ = _ * _` returned the two partial matches above after one rate limit. Local `hasseDeriv_coeff` and `coeff_pderiv` also found Laurent series and first-order power series analogues.

**SHIP-AS-STATED** · Normal form and syntax OK. Use one shifted coefficient with the cast on the left, matching the univariate Hasse formula. Using `k - d` instead would need an order hypothesis because subtraction truncates. No superfluous arguments.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.hasseDeriv_zero_apply`, `MvPolynomial.hasseDeriv_map`, `MvPolynomial.hasseDeriv_hasseDeriv`, `MvPolynomial.hasseDeriv_single_one`, `MvPolynomial.degreeOf_hasseDeriv_le`, `MvPolynomial.hasseDeriv_eq_zero_of_degreeOf_lt`, `MvPolynomial.uniqueAlgEquiv_hasseDeriv`.

1 reference across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/CoeffNorm.lean:142](../../../Roth/CoeffNorm.lean#L142) | `Roth.abs_coeff_hasseDeriv_le` · `rw [coeff_hasseDeriv, Int.cast_mul, Int.cast_natCast, abs_mul, Nat.abs_cast]` |

Grep in both libraries for `coeff_hasseDeriv`, shifted `hasseCoeff` products and coefficients of derivatives found no separate derivation. The Wronskian calculation uses univariate polynomials.

**NOT-COMPOSABLE**. `Polynomial.hasseDeriv_coeff` handles one variable. Iterating `MvPolynomial.coeff_pderiv` produces factorial multiples that cannot generally be canceled. Direct `MvPolynomial.coeff_monomial` plus `tsub_eq_iff_eq_add_of_le` still needs additivity and the inadmissible-index case.

## Verdict · YES-add-as-is

The Phase 3 coefficient law holds over the Phase 4 semiring domain. The two analogues in Phases 5–6 leave the arbitrary-order multivariate case open. This rewrite lets `MvPolynomial.coeff_map` and `MvPolynomial.mem_support_iff` act directly on input coefficients. Seven same-file users and the external absolute-value bound illustrate its scope.

Proposed PR **feat(Algebra/MvPolynomial): compute coefficients of Hasse derivatives** in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`. Include with the derivative, `hasseDeriv_monomial` and `hasseCoeff_eq_zero_iff`.

- [ ] Run `$mathlib-quality-for-codex:generalise MvPolynomial.coeff_hasseDeriv`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on the file and theorem.
- [ ] Select a reviewer from recent directory commits.
