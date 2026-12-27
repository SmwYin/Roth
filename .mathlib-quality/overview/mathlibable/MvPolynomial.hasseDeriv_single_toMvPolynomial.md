# `MvPolynomial.hasseDeriv_single_toMvPolynomial`

[Inventory H31](../../../PROJECT_OVERVIEW.md#h31) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:312](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L312) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

Embedding a univariate polynomial at a chosen variable commutes with taking the Hasse derivative in that variable. The coefficients form a commutative semiring. Any variable and any natural derivative order may be chosen.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (j : σ) (n : ℕ) (f : Polynomial R), (MvPolynomial.hasseDeriv (Finsupp.single j n)) ((Polynomial.toMvPolynomial j) f) = (Polynomial.toMvPolynomial j) ((Polynomial.hasseDeriv n) f)
```

Uses `Polynomial.induction_on'` to reduce to monomials. After `X_pow_eq_monomial`, the scalar reduces by `hasseCoeff_single_left` and the shifted exponent by `Finsupp.single_tsub`.

## Preliminary checks · Phase 2

5 body lines. The one-line definition test does not apply.

**BIG** · A main compatibility result at line 32.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivative" "with respect to" univariate multivariate polynomial single variable` | [ECCC 2025/084, p. 34](https://eccc.weizmann.ac.il/report/2025/084/download/#page=34) translates one coordinate of a bivariate polynomial. |
| General | `multivariate polynomial "Hasse derivatives" "univariate" variables monomial coefficient commutative ring` | [FOCS 2022, §B](https://ieee-focs.org/FOCS-2022-Papers/pdfs/FOCS2022-4Bu7jGV9xIcveUWYj3oWoi/551900a221/551900a221.pdf#page=8) uses the multivariate coefficient definition over commutative rings. |
| Aliases | `"Hasse partial derivatives" "univariate" one coordinate polynomial` | [Appendix D.1](https://opencryptology.org/2025/2008/versions/20260428T172000Z.pdf#page=52) identifies natural-number orders in one variable. |
| nLab | `site:ncatlab.org "Hasse derivatives" univariate multivariate polynomial variable coordinate` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" univariate multivariate polynomial variable coordinate` | A [chain rule question](https://math.stackexchange.com/questions/4527839/the-chain-rule-in-multivariate-partial-hasse-derivatives) treats more general substitutions. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" univariate multivariate polynomial variable coordinate` | The filtered results were older. Supplementary [2025 Definition 2.1](https://arxiv.org/pdf/2505.14472#page=3) gives the field-valued multivariate expansion. |
| Local | `clean.tex` | `univariate`, `single variable`, `one-variable` at 152–155, 396–414 and 621–623 motivate compatibility under inclusion. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Polynomial inclusion and differentiation require no scheme or categorical machinery. |

In a polynomial involving only `X j`, translation contributes powers only of the corresponding increment. The coefficient of its nth power gives exactly the univariate Hasse derivative. The binomial calculation works over semirings.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Ambient variable type, possibly infinite. |
| `R`, `[CommSemiring R]` | Needed by the multivariate target and inclusion. |
| `j` | Fixes the embedding and differentiation coordinate. |
| `n` | Arbitrary order, including zero. |
| `f` | Unrestricted univariate polynomial. |

**MAXIMALLY GENERAL** for the compatibility identity. No weakening identified.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard instance. |
| 2 Filters | No limits. |
| 3 Universal property | `Polynomial.toMvPolynomial` already uses `aeval`. |
| 4 Substructures | The input type packages dependence on one variable. |
| 5 Scalars | No field or characteristic assumption. |
| 6 Categories | A pointwise intertwining law suffices. |
| 7 Index | Arbitrary ambient type. |
| 8 Witness | One explicit `Polynomial.toMvPolynomial` body line and zero bare derivative names. The monomial computation depends on the image of X and the single-coordinate binomial rule. |
| 9 Guard | For a different variable k, the derivative of order one in k of the embedded 1 is zero over ℕ. Applying order zero in j would return 1. |

An arbitrary-order formula would need a separate zero branch. Coefficient changes can be composed with the map lemmas.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Polynomial induction reduces both operators to matching monomial formulas. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | `Finsupp.single_tsub`, `Polynomial.hasseDeriv_monomial` and the proposed multivariate monomial lemma. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Hasse derivative of a univariate polynomial embedded at variable j as a multivariate polynomial agrees with the Hasse derivative at the order supported at j` | `Polynomial.Bivariate.pderiv_zero_equivMvPolynomial`, `Polynomial.Bivariate.pderiv_one_equivMvPolynomial`, `Polynomial.Bivariate.Polynomial.Bivariate.pderiv_zero_equivMvPolynomial`, `Polynomial.hasseDeriv` |
| Lean Finder v4.28 | `partial derivative in one variable is compatible with including the univariate polynomial ring in several variables` | `Polynomial.Bivariate.pderiv_one_equivMvPolynomial`, `Polynomial.Bivariate.pderiv_zero_equivMvPolynomial`, `Polynomial.Bivariate.Polynomial.Bivariate.pderiv_zero_equivMvPolynomial`, `Polynomial.Bivariate.Polynomial.Bivariate.pderiv_one_equivMvPolynomial` |
| Loogle | `Polynomial.hasseDeriv, Polynomial.toMvPolynomial, _ = _` | No result |
| LeanSearch | `Hasse derivative of a univariate polynomial embedded at variable j as a multivariate polynomial agrees with the Hasse derivative at the order supported at j` | `Polynomial.toMvPolynomial`, `Polynomial.hasseDeriv`, `MvPolynomial.pderiv`, `Polynomial.hasseDeriv_apply` |
| LeanSearch | `partial derivative in one variable is compatible with including the univariate polynomial ring in several variables` | `MvPolynomial.pderiv`, `MvPolynomial.pderiv_X_self`, `MvPolynomial.mkDerivation_X`, `MvPolynomial.mkDerivation` |
| Local source (symbol index unavailable) | `hasseDeriv_single_toMvPolynomial` | No result |
| Pinned tree `rg` | `hasseDeriv.*toMvPolynomial\|toMvPolynomial.*hasseDeriv\|hasseDeriv.*uniqueAlgEquiv\|toMvPolynomial.*derivative\|pderiv.*toMvPolynomial\|toMvPolynomial_eq_rename_comp\|(?:lemma\|theorem) hasseDeriv_monomial\b` | `Algebra/MvPolynomial/Equiv.lean:891` factors the embedding through renaming. `Algebra/Polynomial/HasseDeriv.lean:104` is univariate. |



The first-order hits at `Algebra/Polynomial/Bivariate.lean:344,356` concern ordinary differentiation with two variables.

**SHIP-AS-STATED** · Normal form and syntax OK. Putting `Polynomial.toMvPolynomial` outside the derivative makes the univariate input available to existing simplification lemmas. The same `j` occurs on both sides and no arguments are redundant.

## Call sites · Phase 6

No same-file callers.

1 reference across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Separation.lean:110](../../../Roth/Separation.lean#L110) | `Roth.hasseDeriv_rename_mul_toMvPolynomial` · `hasseDeriv_single_toMvPolynomial, mul_comm,` |

Grep in both libraries for `hasseDeriv` with `toMvPolynomial` or `uniqueAlgEquiv` found no independent proof. `Roth/Index.lean:226` uses a different equivalence.

**NOT-COMPOSABLE**. `Polynomial.toMvPolynomial_eq_rename_comp` needs the proposed derivative laws for both renaming and the one-variable equivalence. Alternatively `Polynomial.induction_on'` and `Polynomial.hasseDeriv_monomial` still need the multivariate formula.

## Verdict · YES-add-as-is

The Phase 3 translation identity holds at full Phase 4 generality. Phase 5 supplies an embedding and two first-order comparisons. The new rewrite lets the Phase 6 separation proof use `Polynomial.hasseDeriv` directly, avoiding conversion through a singleton type. This justifies a named bridge even with one caller.

Proposed PR **feat(Algebra/MvPolynomial): relate single-coordinate and univariate Hasse derivatives** in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`. Group with `uniqueAlgEquiv_hasseDeriv` and `hasseDeriv_rename`.

- [ ] Run `$mathlib-quality-for-codex:generalise MvPolynomial.hasseDeriv_single_toMvPolynomial`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on the file and theorem.
- [ ] Select a reviewer from recent directory commits.
