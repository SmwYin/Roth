# `MvPolynomial.coeff_taylor`

[Inventory T06](../../../PROJECT_OVERVIEW.md#t06) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Algebra-valued centers](../evidence/ForMathlib/Checks.lean#L549-L583)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/Taylor.lean:51](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L51) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Translation is an algebra map on multivariate polynomials. Hasse derivatives compute its coefficients.

## Statement · Phase 1

The coefficient at d in P(X + α) is the Hasse derivative of order d evaluated at α. An arbitrary set of variables and a commutative semiring of coefficients.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (α : σ → R) (d : σ →₀ ℕ) (P : MvPolynomial σ R), ((MvPolynomial.taylor α) P).coeff d = (MvPolynomial.eval α) ((MvPolynomial.hasseDeriv d) P)
```

Specialize `coeff_aeval_X_add_C` to the coefficient semiring and use `aeval_eq_eval` to identify ordinary evaluation.

## Preliminary checks · Phase 2

1 body line. The one-line definition test does not apply.

**BIG** · The module overview highlights this coefficient identity at lines 14–16.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"multivariate" "Hasse derivative" coefficient Taylor shift evaluation at a point translation polynomial` | [Cslib Frontier](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Combinatorics/Kakeya/MultiplicityMethod.html) independently formalizes this semiring identity as `coeff_shift_eq_eval_mvHasseDeriv`. |
| General | `"Hasse derivatives" "Taylor expansion" multivariate polynomials arbitrary characteristic evaluated` | [Taylor formula, p. 5](https://perso.ens-lyon.fr/gilles.villard/BIBLIOGRAPHIE/PDF/ieee-2015.pdf#page=5) evaluates Hasse derivatives at points over commutative rings. |
| Aliases | `"Taylor coefficients" Hasse derivatives multivariate evaluation multiplicity polynomial` | [Sinhababu, p. 27](https://www.cse.iitk.ac.in/users/nitin/theses/sinhababu-2019.pdf#page=27) explains the generic-point coefficient interpretation. |
| nLab | `site:ncatlab.org "Hasse derivative" Taylor expansion polynomial at a point multivariate` | [nLab](https://ncatlab.org/nlab/show/Hasse-Schmidt%2Bderivative) gives the higher-derivative context. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivative" Taylor expansion polynomial at a point multivariate` | [MSE question](https://math.stackexchange.com/questions/4527839/the-chain-rule-in-multivariate-partial-hasse-derivatives) concerns the substitution chain rule. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivative" Taylor expansion polynomial at a point multivariate` | [Novacoski and Spivakovsky](https://arxiv.org/pdf/2203.00576#page=6) treat one variable. [2025 Definition 2.1](https://arxiv.org/pdf/2505.14472#page=3) gives the multivariate translation identity. |
| Local | `clean.tex` | `Taylor`, `one-variable` at 501–506 and 522–527 give the real expansion at a point. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | The coefficient computation needs no scheme or higher categorical structure. |

The common formula identifies translation coefficients with evaluated Hasse derivatives. Extracting a coefficient uses addition alone for the shift, so additive inverses and factorial division are unnecessary.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Arbitrary variables, including infinite types. |
| `R`, `[CommSemiring R]` | Coefficients and values for the translation endomorphism. |
| `α` | Center of translation and evaluation. |
| `d` | Any finitely supported order. |
| `P` | Input to both operators. |

**MAXIMALLY GENERAL** for the base-valued `taylor` endomorphism. The algebra-valued version is the proposed `coeff_aeval_X_add_C` upstream of this theorem. No further weakening identified.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard instance. |
| 2 Filters | Finite support. |
| 3 Universal property | `aeval` implements substitution. |
| 4 Substructures | No closure conditions. |
| 5 Scalars | Semirings suffice. |
| 6 Categories | Direct map application. |
| 7 Index | No finiteness instance. |
| 8 Witness | One `taylor_apply` unfolding, zero further operator mentions. H27 already provides the abstract statement. |
| 9 Guard | Changing the center to another algebra also changes the codomain and requires a coefficient map. |

No beneficial modernization.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Specialize H27 at the base and simplify evaluation. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | `MvPolynomial.aeval_eq_eval` is definitional at `Algebra/MvPolynomial/Eval.lean:584`. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `the coefficient of a multivariate Taylor shift of a polynomial at a point is the Hasse derivative evaluated at that point` | `Polynomial.taylor_coeff`, `Polynomial.taylor_coeff_one`, `Polynomial.coeff_taylor_natDegree`, `Polynomial.taylor_coeff_zero` |
| Lean Finder v4.28 | `coefficient of translated polynomial equals evaluation of a higher derivative in any characteristic` | `Polynomial.taylor_coeff`, `Polynomial.taylor_coeff_one`, `Polynomial.aeval_iterate_derivative_self`, `Polynomial.aeval_iterate_derivative_of_ge` |
| Loogle | `Polynomial.taylor, Polynomial.hasseDeriv, _ = _` | `Polynomial.taylor_coeff` |
| LeanSearch | `the coefficient of a multivariate Taylor shift of a polynomial at a point is the Hasse derivative evaluated at that point` | `Polynomial.taylor_coeff`, `Polynomial.taylor_coeff_one`, `taylorCoeffWithin`, `LaurentSeries.hasseDeriv` |
| LeanSearch | `coefficient of translated polynomial equals evaluation of a higher derivative in any characteristic` | `Polynomial.taylor_coeff`, `Polynomial.deriv_aeval`, `Polynomial.derivative_eval`, `iteratedFDeriv_comp_sub` |
| Local source (symbol index unavailable) | `coeff_taylor` | `Polynomial.coeff_taylor_natDegree` |
| Pinned tree `rg` | `MvPolynomial\.taylor\b\|coeff_taylor\b\|taylor_coeff\b\|coeff_aeval_X_add_C\|aeval_eq_eval\b\|coeff_shift_eq_eval_mvHasseDeriv\|MvPolynomial\.shift\b` | `Algebra/Polynomial/Taylor.lean:68,87` gives the univariate identity and its leading coefficient case. The focused grep found no multivariate `taylor`, `shift` or corresponding coefficient rule. |



**SHIP-AS-STATED** · Normal form and syntax OK. The right side is ordinary evaluation. `coeff_taylor` follows the local `MvPolynomial.coeff_map` naming convention. Every argument contributes.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.mem_support_taylor`, `MvPolynomial.coeff_taylor_X_map_C`, `MvPolynomial.eq_sum_support_taylor`, `MvPolynomial.eq_sum_Iic_hasseDeriv`.

2 references across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Index.lean:148](../../../Roth/Index.lean#L148) | `Roth.index_eq_weightedOrder_div` · `exact index_le_weight r (by simpa [F, MvPolynomial.coeff_coe, coeff_taylor] using hd)` |
| [Roth/Index.lean:153](../../../Roth/Index.lean#L153) | `Roth.index_eq_weightedOrder_div` · `(by simpa [F, MvPolynomial.coeff_coe, coeff_taylor] using he)) (by simp)` |

Grep in both libraries for translated coefficients and Hasse evaluations found no independent rederivation. The same-file uses at 57, 62, 119 and 129 include a reverse rewrite for vanishing coefficients.

**NOT-COMPOSABLE** from pinned mathlib. `Polynomial.taylor_coeff` cannot handle mixed orders. `MvPolynomial.aeval_monomial` and `MvPolynomial.aeval_eq_eval` still require coefficient extraction from the translated product. The short proof needs the proposed H27 and translation definition.

## Verdict · YES-add-as-is

The standard Phase 3 semiring formula has maximal Phase 4 generality for this map. The Phase 5 univariate precedent and six Phase 6 uses justify this named specialization. Both weighted-order inequalities use it with `MvPolynomial.coeff_coe` to move directly between power series coefficients and Hasse evaluations.

Proposed PR **feat(Algebra/MvPolynomial): identify multivariate Taylor coefficients with evaluated Hasse derivatives** in `Mathlib/Algebra/MvPolynomial/Taylor.lean`. Group with `taylor`, `mem_support_taylor` and `coeff_taylor_X_map_C`, following `coeff_aeval_X_add_C`.

- [ ] Run `$mathlib-quality-for-codex:generalise MvPolynomial.coeff_taylor`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on the file and theorem.
- [ ] Select a reviewer from recent directory commits.
