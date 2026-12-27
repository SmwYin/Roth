# `MvPolynomial.mem_support_taylor`

[Inventory T07](../../../PROJECT_OVERVIEW.md#t07) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/Taylor.lean:55](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L55) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Translation is an algebra map on multivariate polynomials. Hasse derivatives compute its coefficients.

## Statement · Phase 1

An exponent d occurs in the translated polynomial exactly when the corresponding Hasse derivative is nonzero at α. An arbitrary set of variables and a commutative semiring of coefficients.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {α : σ → R} {d : σ →₀ ℕ} {P : MvPolynomial σ R}, d ∈ ((MvPolynomial.taylor α) P).support ↔ (MvPolynomial.eval α) ((MvPolynomial.hasseDeriv d) P) ≠ 0
```

Use `mem_support_iff` to test the coefficient for nonvanishing and `coeff_taylor` to identify it.

## Preliminary checks · Phase 2

1 body line. The one-line definition test does not apply.

**SMALL** · The support corollary of the coefficient identity.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivatives" "support" nonzero translated polynomial coefficients Taylor multi-index` | [Cslib Frontier](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Combinatorics/Kakeya/MultiplicityMethod.html) formalizes the underlying shift-coefficient formula over semirings. |
| General | `multivariate Hasse derivatives nonzero evaluation at a point coefficient support multiplicity polynomial` | [Salame, §2.2](https://www.math.tau.ac.il/~amnon/Students/roie.salame.pdf#page=10) uses multivariate translation coefficients over a field. |
| Aliases | `"nonzero Taylor coefficients" multivariate polynomial Hasse derivatives multiplicity` | The nonzero Taylor coefficient query gave analytic series examples. |
| nLab | `site:ncatlab.org "Hasse derivatives" nonzero Taylor coefficients polynomial support` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" nonzero Taylor coefficients polynomial support` | The [Laurent–Denis discussion](https://mathoverflow.net/questions/510672/hasse-derivative-and-laurent-denis-lemma) concerns a separate application. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" nonzero Taylor coefficients polynomial support` | Filtered hits were older. [2025 Definition 2.1](https://arxiv.org/pdf/2505.14472#page=3) gives the multivariate coefficient formula. |
| Local | `clean.tex` | `Taylor`, `nonzero coefficients` at 501–506 and 529–555 identify the admissible orders for the minimum defining the index. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | This is a finite support computation without schemes or categorical inputs. |

By the standard translation identity, the nonzero coefficients are exactly the nonvanishing evaluated derivatives. No hypothesis on the point or polynomial is needed.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Arbitrary variables. |
| `R`, `[CommSemiring R]` | Coefficients and evaluation values at the bound of the translation API. |
| `α` | Center on both sides. |
| `d` | Exponent tested for membership and derivative order. |
| `P` | Input, possibly zero. |

**MAXIMALLY GENERAL** for the support of this translation endomorphism. No weakening identified.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard coefficient instance. |
| 2 Filters | Finite support. |
| 3 Universal property | No universal mapping question. |
| 4 Substructures | Support is already a finite set. |
| 5 Scalars | Semiring, without nontriviality. |
| 6 Categories | No categorical objects. |
| 7 Index | No finite variable type required. |
| 8 Witness | No bare `taylor` or `hasseDeriv` in the proof, one `coeff_taylor` application. The general support test is already `mem_support_iff`. |
| 9 Guard | Nonzero as a polynomial is insufficient. At center zero the order-zero derivative of X evaluates to zero over ℕ even though X is nonzero. |

No beneficial modernization.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Apply the support test, then rewrite the coefficient. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | `MvPolynomial.mem_support_iff` and proposed `MvPolynomial.coeff_taylor`. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `membership in support of translated multivariate polynomial iff the corresponding Hasse derivative at the point is nonzero` | `Polynomial.mem_support_derivative`, `Polynomial.of_mem_support_derivative`, `MvPolynomial.coeff_toPolynomialAdjoinImageCompl_ne_zero`, `Polynomial.mem_support_iff` |
| Lean Finder v4.28 | `nonzero Taylor coefficients identify nonvanishing higher derivatives` | `natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero`, `HasFTaylorSeriesUpTo.hasFDerivAt`, `hasFTaylorSeriesUpTo_succ_nat_iff_right`, `hasFTaylorSeriesUpTo_top_iff'` |
| Loogle | `MvPolynomial.support, _ ↔ _ ≠ 0` | `MvPolynomial.support_nonempty`, `MvPolynomial.mem_support_iff`, `MonomialOrder.degree_mem_support_iff` |
| LeanSearch | `membership in support of translated multivariate polynomial iff the corresponding Hasse derivative at the point is nonzero` | `MvPolynomial.mem_support_iff`, `Polynomial.mem_support_iff`, `MvPolynomial.support`, `MvPolynomial.support_nonempty` |
| LeanSearch | `nonzero Taylor coefficients identify nonvanishing higher derivatives` | `HasFPowerSeriesAt.iterate_dslope_fslope_ne_zero`, `HasFPowerSeriesAt.locally_ne_zero`, `PowerSeries.exists_coeff_ne_zero_iff_ne_zero`, `MvPowerSeries.ne_zero_iff_exists_coeff_ne_zero_and_degree` |
| Local source (symbol index unavailable) | `mem_support_taylor` | No result |
| Pinned tree `rg` | `mem_support_taylor\|support.*taylor\b\|taylor.*support\b\|taylor_coeff\b\|(?:lemma\|theorem) (?:mem_support_iff\|mem_support_map\|mem_support_rename)\b` | `Algebra/MvPolynomial/Basic.lean:513` gives the coefficient test. `Algebra/Polynomial/Taylor.lean:68` gives a univariate coefficient formula. |



Loogle `Polynomial.taylor, Polynomial.support, _ ↔ _` found nothing. The semantic hit `Polynomial.mem_support_derivative` at `Algebra/Polynomial/Derivative.lean:400` concerns support after ordinary differentiation.

**SHIP-AS-STATED** · Normal form and syntax OK. Membership on the left follows `mem_support_iff`. All parameters are inferred, and the two projections apply directly to hypotheses.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.degreeOf_taylor_le`.

4 references across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Index.lean:73](../../../Roth/Index.lean#L73) | `Roth.index_le_weight` · `(Set.mem_image_of_mem _ (Finset.mem_coe.2 (mem_support_taylor.2 h)))` |
| [Roth/Index.lean:82](../../../Roth/Index.lean#L82) | `Roth.exists_weight_eq_index` · `exact ⟨d, mem_support_taylor.1 hd, hdw⟩` |
| [Roth/Index.lean:91](../../../Roth/Index.lean#L91) | `Roth.le_index_iff` · `exact h d (mem_support_taylor.1 hd)` |
| [Roth/Index.lean:213](../../../Roth/Index.lean#L213) | `Roth.index_le_card` · `(monomial_le_degreeOf j (mem_support_taylor.2 hd0)).trans` |

Grep for Taylor support and combined coefficient rewrites in both libraries found no independent proof. The same-file reverse-coefficient calculation at line 129 handles nonmembership.

**NOT-COMPOSABLE** from pinned mathlib. `MvPolynomial.mem_support_iff` leaves a translated coefficient and lacks the proposed T06. Using `Polynomial.mem_support_iff` with `Polynomial.taylor_coeff` only works in one variable.

## Verdict · YES-add-as-is

The Phase 3 nonvanishing criterion holds at full Phase 4 semiring generality. The Phase 5 support test makes the proof immediate once T06 lands. The Phase 6 evidence justifies naming the equivalence in that PR. The forward implication supplies witnesses and lower bounds, while the reverse implication feeds `Finset.mem_coe` and `MvPolynomial.monomial_le_degreeOf` directly.

Proposed PR **feat(Algebra/MvPolynomial): characterize the support of multivariate Taylor expansions** in `Mathlib/Algebra/MvPolynomial/Taylor.lean`. Group with `coeff_taylor` and `degreeOf_taylor_le`.

- [ ] Run `$mathlib-quality-for-codex:generalise MvPolynomial.mem_support_taylor`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on the file and theorem.
- [ ] Select a reviewer from recent directory commits.
