# `MvPolynomial.hasseDeriv_hasseDeriv_of_disjoint`

[Inventory H20](../../../PROJECT_OVERVIEW.md#h20) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:215](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L215) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

Two derivatives supported on disjoint sets of variables compose to the derivative of the sum of their orders. The two orders have disjoint supports and coefficients form a commutative semiring.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {d e : σ →₀ ℕ}, Disjoint d.support e.support → ∀ (P : MvPolynomial σ R), (MvPolynomial.hasseDeriv d) ((MvPolynomial.hasseDeriv e) P) = (MvPolynomial.hasseDeriv (d + e)) P
```

In `hasseDeriv_hasseDeriv`, disjointness makes each factor on the first support a binomial coefficient choosing all entries. Then `Finset.prod_eq_one` removes the scalar.

## Preliminary checks · Phase 2

3 body lines. The one-line definition test does not apply.

**SMALL** · Composition in separate variables.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivatives" "different variables" commute partial derivatives multi-index` | [von zur Gathen–Matera §6](https://vonzurgathen.online/wp-content/uploads/2019/07/2019GathenMateraDiscreteTubesArxiv1812.07020.pdf#page=16) composes commuting coordinate derivatives. |
| General | `"iterative higher derivation" commuting higher derivations multi-index polynomial ring` | [Nakai](https://ir.library.osaka-u.ac.jp/repo/ouka/all/10781/ojm15_03_15.pdf#page=2) discusses iterative higher derivations. |
| Aliases | `"Hasse derivatives" "disjoint" variables composition binomial factors` | No separate disjoint-order theorem located. |
| nLab | `site:ncatlab.org "Hasse derivatives" multivariate commuting composition` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" multivariate commuting composition` | [Chain-rule question](https://math.stackexchange.com/questions/4527839/the-chain-rule-in-multivariate-partial-hasse-derivatives) concerns substitution. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" multivariate commuting composition` | Older univariate hits. [Machida (2025), §4.1.1](https://arxiv.org/pdf/2507.05592#page=13) confirms the monomial product factors. |
| Local | `clean.tex` | `disjoint`, `composition`, `Hasse` locate the scalar formula at 579–583 and the separated-variable application at 632. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Coordinate separation uses no schemes or categorical data. |

In the [multi-index iteration law, Remark 2.5](https://arxiv.org/pdf/1611.01940#page=5), every coordinate with one order zero contributes one. Disjoint support therefore gives the formula uniformly in the characteristic.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Arbitrary coordinates include finite tuples. |
| `R`, `[CommSemiring R]` | Coefficients and structure of the polynomial operator. |
| `d`, `e` | Two orders control the supports and resulting sum. |
| `h` | Ensures unit multiplier. On ℕ, differentiating `X i ^ 2` twice at order one gives two, versus one at order two. |
| `P` | Arbitrary polynomial input. |

**MAXIMALLY GENERAL** for uniform disjoint-coordinate composition. No assumption removable. In a particular semiring other multipliers may cast to one, already handled by the full composition theorem.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Disjointness is local. |
| 2 Filters | Finite support. |
| 3 Universal property | Pointwise equality. |
| 4 Substructures | Existing support sets suffice. |
| 5 Scalars | Already commutative semirings. |
| 6 Categories | No morphisms. |
| 7 Index | Variable set arbitrary. |
| 8 Witness | Zero bare `hasseDeriv` occurrences, one composition rewrite and one `hasseCoeff` occurrence. Residual arithmetic proves a unit coefficient. |
| 9 Guard | Commutativity alone would allow overlap, which fails by the example above. |

No further modernization.

| Strategy | Assessment |
|---|---|
| Topology | No neighborhoods. |
| Algebra | Specialize composition and evaluate the finite product. |
| Analysis | No limits. |
| Categories | No construction. |
| Helpers | The proposed general composition law suffices. |

**MATHLIB-IDIOMATIC**. Risk N/A for a theorem.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `composition of Hasse derivatives with disjoint supports equals the derivative at the sum` | `Polynomial.hasseDeriv_comp`, `LaurentSeries.hasseDeriv_comp`, `LaurentSeries.hasseDeriv_comp_coeff`, `LaurentSeries.hasseDeriv_single_add` |
| Lean Finder v4.28 | `multi-index product of binomial coefficients equals one for disjoint finite supports` | `Finsupp.multinomial_eq`, `Nat.binomial_one`, `Nat.multinomial_empty`, `Finsupp.multinomial_eq_of_support_subset` |
| Loogle | `Polynomial.hasseDeriv, LinearMap.comp, _ = _ • _` | `Polynomial.hasseDeriv_comp` |
| LeanSearch | `composition of Hasse derivatives with disjoint supports equals the derivative at the sum` | `LaurentSeries.hasseDeriv`, `LaurentSeries.hasseDeriv_comp`, `Polynomial.derivative_sum`, `Polynomial.iterate_derivative_sum` |
| LeanSearch | `multi-index product of binomial coefficients equals one for disjoint finite supports` | `finprod_mem_union''`, `Finsupp.prod_add_index_of_disjoint`, `finprod_mem_union'`, `Finsupp.prod_sumElim` |
| Local source (symbol index unavailable) | `hasseDeriv_hasseDeriv` | No result |
| Pinned tree `rg` | `hasseDeriv_hasseDeriv_of_disjoint\|hasseDeriv_comp_of_disjoint\|(?:lemma\|theorem) (?:hasseDeriv_comp\|prod_add_index_of_disjoint\|choose_self\|choose_eq_one_iff)\b` | `Polynomial.hasseDeriv_comp` in `Algebra/Polynomial/HasseDeriv.lean` 154 only handles scalar orders. `Data/Nat/Choose/Basic.lean` 94 and 356 supply scalar tests. |



Loogle `Finsupp.prod, Disjoint, _ = _ * _` found `Finsupp.prod_add_index_of_disjoint` in `Algebra/BigOperators/Finsupp/Basic.lean` 546. It splits a product indexed by a sum. Here the sum occurs in the upper binomial entry.

**SHIP-AS-STATED** · Normal form and syntax OK. Keep a single derivative on the right. A cast-equals-one hypothesis would force callers with disjoint variable sets to recompute that identity. No superfluous arguments.

## Call sites · Phase 6

No same-file callers.

1 reference across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Separation.lean:106](../../../Roth/Separation.lean#L106) | `Roth.hasseDeriv_rename_mul_toMvPolynomial` · `rw [optionElim_eq_mapDomain_add_single_aux, ← hasseDeriv_hasseDeriv_of_disjoint hdisj,` |

Grep in both libraries for nested derivatives, unit `hasseCoeff` equations and disjoint supports found no independent derivation. `Roth/MainLemma.lean` bounds nested derivatives directly.

**NOT-COMPOSABLE**. Univariate composition lacks independent coordinates. `Finset.prod_eq_one` and `Nat.choose_self` still need the support argument and the new multivariate composition theorem, which is outside pinned mathlib.

## Verdict · YES-add-as-is

Phases 3–4 give the precise uniform specialization. Phases 5–6 show why the short proof depends on new infrastructure. The reverse rewrite at `Roth/Separation.lean` 106 splits an order into the old variables and the new `none` variable. This exposes each factor to the renaming and degree lemmas without scalar cancellation.

Proposed PR **feat(Algebra/MvPolynomial): compose Hasse derivatives in disjoint variables** in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`. Include with `hasseDeriv_hasseDeriv`.

- [ ] Run `$mathlib-quality-for-codex:generalise MvPolynomial.hasseDeriv_hasseDeriv_of_disjoint`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on the file and theorem.
- [ ] Select a reviewer from recent directory commits.
