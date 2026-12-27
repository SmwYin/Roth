# `MvPolynomial.hasseDeriv_mul_X`

[Inventory H11](../../../PROJECT_OVERVIEW.md#h11) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:115](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L115) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

Differentiating a product with one variable gives the differentiated polynomial times that variable plus a lower-order derivative when the order there is positive. The polynomial is over a commutative semiring and the order may vanish at the chosen variable.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (d : σ →₀ ℕ) (P : MvPolynomial σ R) (i : σ), (MvPolynomial.hasseDeriv d) (P * MvPolynomial.X i) = (MvPolynomial.hasseDeriv d) P * MvPolynomial.X i + if d i = 0 then 0 else (MvPolynomial.hasseDeriv (d - Finsupp.single i 1)) P
```

Reduces by additivity to monomials, where `hasseCoeff_add_single` separates the two contributions. The proof uses `hasseCoeff_eq_zero_iff` when truncating exponents could change the first term, and `Finsupp.sub_add_single_one_cancel` for the second.

## Preliminary checks · Phase 2

18 body lines. The one-line definition test does not apply.

**SMALL** · Product rule for one polynomial generator.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivative" "multiplication by" variable polynomial Leibniz` | [ECCC 2026/032 p. 11](https://eccc.weizmann.ac.il/report/2026/032/download/#page=11) gives translation coefficients, from which the two terms follow. |
| General | `"Hasse derivatives" "product rule" multivariate polynomials multi-index` | [Claim 2.5](https://www.math.tau.ac.il/~amnon/Students/roie.salame.pdf#page=10) gives the multivariate product rule. |
| Aliases | `"higher derivations" "Leibniz rule" multivariate polynomial ring` | [Gatto–Rowen §1.5](https://iris.polito.it/retrieve/82ae227e-cfe0-4a43-8dda-3d6b7de1057a/2020_Grassmann%20semialgebras%20and%20the%20Cayley-Hamilton%20theorem.pdf#page=7) defines higher derivations by convolution on semialgebras. |
| nLab | `site:ncatlab.org "Hasse derivatives" "product rule" multivariate` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" "product rule" multivariate` | [Chain-rule question](https://math.stackexchange.com/questions/4527839/the-chain-rule-in-multivariate-partial-hasse-derivatives) concerns substitution. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" "product rule" multivariate` | Web query empty. Full-text `Hasse derivatives "product rule" multivariate polynomials Leibniz formula` found [Proposition 2.2 (2025)](https://arxiv.org/pdf/2505.14472#page=3). |
| Local | `clean.tex` | `Leibniz`, `product rule`, `Hasse` give the monomial convention at 122–154 and Taylor expansion at 505. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | A polynomial induction step without schemes or categorical data. |

The standard rule sums over decompositions of the order. For a variable only orders zero and the corresponding unit vector contribute. The latter occurs precisely when the chosen order entry is positive.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and need |
|---|---|
| `σ` | Arbitrary variable set extends finite tuples. |
| `R`, `[CommSemiring R]` | Coefficients and the structure required by the polynomial and linear derivative API. No field or subtraction. |
| `d` | Multi-index, controls the correction. |
| `P` | Arbitrary polynomial factor. |
| `i` | Selects variable and lowered order. |

**MAXIMALLY GENERAL** for this generator rule. Zero weakenings. Arbitrary second factors require a separate convolution theorem.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Already bundled by typeclass. |
| 2 Filters | Finite. |
| 3 Universal property | Computation on generators. |
| 4 Substructures | No closure. |
| 5 Scalars | Already commutative semirings. |
| 6 Categories | No morphism hierarchy. |
| 7 Index | Natural multiplicities intrinsic. |
| 8 Witness | Three `X` lines (124, 126, 128), none after the main rewrite. The residual exponent identity uses precisely `single i 1`. |
| 9 Guard | Arbitrary factors have higher terms. Removing the guard at order zero would add an extra `P`. |

No further modernization.

| Strategy | Assessment |
|---|---|
| Topology | No neighborhoods. |
| Algebra | Monomial induction matches the defining linear map. |
| Analysis | No limits. |
| Categories | No universal construction. |
| Helpers | The proposed coefficient vanishing and Pascal rules supply both boundary calculations. |

**MATHLIB-IDIOMATIC**. Risk N/A for a theorem.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Hasse derivative of a multivariate polynomial multiplied by a variable` | `MvPolynomial.X_mul_pderiv_monomial`, `Polynomial.hasseDeriv_mul`, `Polynomial.iterate_derivative_mul_X`, `Polynomial.iterate_derivative_derivative_mul_X` |
| Lean Finder v4.28 | `Hasse derivative Leibniz product formula over a commutative semiring` | `Polynomial.hasseDeriv_mul`, `Polynomial.hasseDeriv_comp`, `Polynomial.iterate_derivative_mul`, `LaurentSeries.hasseDeriv_comp` |
| Loogle | `Polynomial.hasseDeriv, _ = _ + _` | No result |
| LeanSearch | `Hasse derivative of a multivariate polynomial multiplied by a variable` | `Polynomial.iterate_derivative_mul_X`, `MvPolynomial.degreeOf_mul_X_self`, `MvPolynomial.X_mul_pderiv_monomial`, `MvPolynomial.pderiv_mul` |
| LeanSearch | `Hasse derivative Leibniz product formula over a commutative semiring` | `Polynomial.derivative'`, `MvPolynomial.pderiv_mul`, `Polynomial.hasseDeriv_mul`, `Polynomial.derivative_mul` |
| Local source (symbol index unavailable) | `hasseDeriv_mul` | `Polynomial.hasseDeriv_mul` |
| Pinned tree `rg` | `MvPolynomial\.hasseDeriv_mul_X\|hasseDeriv_mul_X\|(?:lemma\|theorem) (hasseDeriv_mul\|pderiv_mul\|coeff_mul_X\|hasseDeriv_X)\b` | No multivariate Hasse rule. `Algebra/MvPolynomial/PDeriv.lean` 110 is first order. `Algebra/Polynomial/HasseDeriv.lean` 211 is univariate. |



Additional Loogle `Polynomial.hasseDeriv, _ = Finset.sum _ _` confirms `Polynomial.hasseDeriv_mul`. `Polynomial.iterate_derivative_mul_X` has an extra factor of the order.

**SHIP-AS-STATED** · Normal form and syntax OK. Keep multiplication on the right to match `MvPolynomial.induction_on`, with the expanded sum on the right of the equality. A positivity hypothesis or reversed multiplication requires extra cases or commutation. No superfluous arguments.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.coeff_aeval_X_add_C`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep in both libraries for `hasseDeriv_mul_X`, both product orders, `hasseCoeff_add_single` and `sub_add_single_one_cancel` found no independent derivation. The sole caller rewrites at line 277.

**NOT-COMPOSABLE**. `Polynomial.hasseDeriv_mul` cannot take a multivariate input. `MvPolynomial.pderiv_mul` cannot supply arbitrary orders. `MvPolynomial.coeff_mul_X'` computes a coefficient shift but still needs the Hasse coefficient relation, Pascal identity and truncation cases.

## Verdict · YES-add-as-is

The Phase 3 specialization is useful independently of convolution at the generality of Phase 4. Phases 5–6 identify the missing generator rule. It fits `MvPolynomial.induction_on` and `MvPolynomial.coeff_mul_X'` in the translation proof. Using the project's general product rule here would create a cycle because its proof uses translation at lines 284–287.

Proposed PR **feat(Algebra/MvPolynomial): add the Hasse product rule for a variable** in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`. Group with `hasseCoeff_eq_zero_iff`, `hasseCoeff_add_single` and `coeff_aeval_X_add_C` in dependency order.

- [ ] Run `$mathlib-quality-for-codex:generalise MvPolynomial.hasseDeriv_mul_X`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on the file and theorem.
- [ ] Select a reviewer from recent directory commits.
