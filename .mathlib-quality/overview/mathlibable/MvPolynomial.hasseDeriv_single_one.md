# `MvPolynomial.hasseDeriv_single_one`

[Inventory H21](../../../PROJECT_OVERVIEW.md#h21) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:222](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L222) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

The Hasse derivative of order one in a single variable agrees with ordinary partial differentiation in that variable. A variable is chosen and the polynomial has coefficients in a commutative semiring.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (j : σ) (P : MvPolynomial σ R), (MvPolynomial.hasseDeriv (Finsupp.single j 1)) P = (MvPolynomial.pderiv j) P
```

Compares `coeff_hasseDeriv` with `coeff_pderiv`. By `hasseCoeff_single_left` the scalar is the shifted exponent of the chosen variable.

## Preliminary checks · Phase 2

2 body lines. The one-line definition test does not apply.

**SMALL** · First-order compatibility.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivative" "partial derivative" multi-index first order coincide` | [ECCC 2021/172 p. 16](https://eccc.weizmann.ac.il/report/2021/172/download/#page=16) compares Hasse and standard partial derivatives. |
| General | `"Hasse derivatives" factorial "ordinary derivatives" multivariate polynomials arbitrary characteristic` | [Cherry–Toropu p. 362](https://www.impan.pl/shop/publication/transaction/download/product/83782#page=12) gives the higher-order normalization. |
| Aliases | `"first Hasse derivative" "formal derivative" polynomial` | [Sinhababu p. 30](https://www.cse.iitk.ac.in/users/nitin/theses/sinhababu-2019.pdf#page=48) uses the first-order product rule. |
| nLab | `site:ncatlab.org "Hasse derivative" "first order" ordinary derivative` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivative" "first order" ordinary derivative` | [Chain-rule question](https://math.stackexchange.com/questions/4527839/the-chain-rule-in-multivariate-partial-hasse-derivatives) concerns general substitution. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivative" "first order" ordinary derivative` | Web search empty. [Definition 2.1 and following discussion (2025)](https://arxiv.org/pdf/2505.14472#page=3) confirm agreement for entries zero or one in any characteristic. |
| Local | `clean.tex` | `partial`, `Hasse`, `i_j` at 122–142 and 305–316 give the order-one case and its recurrence. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Formal polynomial differentiation without schemes or categorical data. |

The factorial factor equals one at first order. Several distinct first partials give a related mixed identity, requiring a composite operator.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Arbitrary variable set, no finiteness. |
| `R`, `[CommSemiring R]` | Coefficient type and structure required by both operators. |
| `j` | Selects the partial and the corresponding unit vector. |
| `P` | Arbitrary polynomial input. |

**MAXIMALLY GENERAL** for one partial. No assumptions to drop.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Already typeclass-based. |
| 2 Filters | Formal differentiation. |
| 3 Universal property | Coefficient evaluation suffices. |
| 4 Substructures | No closure. |
| 5 Scalars | Already commutative semirings. |
| 6 Categories | No higher structure. |
| 7 Index | Order one defines the comparison. |
| 8 Witness | Zero bare operator occurrences, one line with both coefficient formulas. Abstract operators satisfying those formulas are uniquely determined. |
| 9 Guard | Higher repeated orders require factorial scaling. |

No further modernization.

| Strategy | Assessment |
|---|---|
| Topology | No neighborhoods. |
| Algebra | Compare coefficients directly. |
| Analysis | No limits. |
| Categories | No construction. |
| Helpers | Use the proposed coefficient and singleton formulas together with `MvPolynomial.coeff_pderiv`. |

**MATHLIB-IDIOMATIC**. Risk N/A for a theorem.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `the first Hasse derivative in one variable of a multivariate polynomial equals the partial derivative` | `Polynomial.hasseDeriv_one'`, `MvPolynomial.pderiv_def`, `Polynomial.hasseDeriv_one`, `Polynomial.Bivariate.Polynomial.Bivariate.pderiv_one_equivMvPolynomial` |
| Lean Finder v4.28 | `order one Hasse derivative agrees with ordinary derivative as a linear map` | `Polynomial.hasseDeriv_one'`, `Polynomial.hasseDeriv_one`, `LaurentSeries.derivative_apply`, `Polynomial.mkDerivation_one_eq_derivative` |
| Loogle | `Polynomial.hasseDeriv, Polynomial.derivative, _ = _` | `Polynomial.hasseDeriv_one`, `Polynomial.hasseDeriv_one'`, `Polynomial.factorial_smul_hasseDeriv` |
| LeanSearch | `the first Hasse derivative in one variable of a multivariate polynomial equals the partial derivative` | `Polynomial.hasseDeriv_one`, `Polynomial.hasseDeriv_one'`, `MvPolynomial.pderiv`, `Polynomial.Bivariate.pderiv_one_equivMvPolynomial` |
| LeanSearch | `order one Hasse derivative agrees with ordinary derivative as a linear map` | `Polynomial.hasseDeriv_one'`, `Polynomial.hasseDeriv_one`, `LaurentSeries.derivative_apply`, `fderiv_apply_one_eq_deriv` |
| Local source (symbol index unavailable) | `hasseDeriv_one` | `Polynomial.hasseDeriv_one`, `Polynomial.hasseDeriv_one'` |
| Pinned tree `rg` | `hasseDeriv_single_one\|(?:lemma\|theorem) (?:hasseDeriv_one\|coeff_pderiv\|pderiv_monomial\|hasseDeriv_eq_derivative)\b` | `Algebra/Polynomial/HasseDeriv.lean` 95–100 gives the univariate equality. `Algebra/MvPolynomial/PDeriv.lean` 69 and 121 compute partial derivatives. |



Additional Loogle `MvPolynomial.pderiv, Finsupp.single, _ = _` found `MvPolynomial.coeff_pderiv` and `MvPolynomial.pderiv_monomial`. No connection to the multivariate Hasse operator.

**SHIP-AS-STATED** · Normal form and syntax OK. Use the established `pderiv` on the right. Pointwise equality avoids converting a bundled derivation to a linear map and rewrites directly in the caller. No superfluous arguments.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.pderiv_hasseDeriv`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep of both libraries for `hasseDeriv_single_one`, singleton order one, `coeff_pderiv` and Hasse equalities with `pderiv` found no independent derivation.

**NOT-COMPOSABLE**. `Polynomial.hasseDeriv_one'` has one variable. `MvPolynomial.coeff_pderiv` and `Nat.choose_one_right` still need the multivariate Hasse coefficient and singleton rules, both outside pinned mathlib.

## Verdict · YES-add-as-is

The characteristic-independent identity in Phase 3 holds over the Phase 4 semiring domain. Phases 5–6 show that the short coefficient comparison establishes a missing connection. It makes `MvPolynomial.pderiv_mul` and `MvPolynomial.pderiv_rename` available at unit order. The reverse rewrite at line 230 reduces a mixed derivative to Hasse composition.

Proposed PR **feat(Algebra/MvPolynomial): identify first Hasse derivatives with partial derivatives** in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`. Group with `coeff_hasseDeriv`, `hasseCoeff_single_left` and `pderiv_hasseDeriv`.

- [ ] Run `$mathlib-quality-for-codex:generalise MvPolynomial.hasseDeriv_single_one`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on the file and theorem.
- [ ] Select a reviewer from recent directory commits.
