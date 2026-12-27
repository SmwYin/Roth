# `MvPolynomial.hasseCoeff_single_left`

[Inventory H07](../../../PROJECT_OVERVIEW.md#h07) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Simplifications](../evidence/ForMathlib/Checks.lean#L275-L281)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:82](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L82) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

Concentrating the order at `j` gives the ordinary binomial coefficient choosing `n` from `k j`. The variable and the natural order are arbitrary, including order zero.

```lean
∀ {σ : Type u_1} (j : σ) (n : ℕ) (k : σ →₀ ℕ), MvPolynomial.hasseCoeff (Finsupp.single j n) k = (k j).choose n
```

Reduces the product in `hasseCoeff` to the single coordinate `j`, with the empty product agreeing with `Nat.choose_zero_right` when `n` is zero.

## Preliminary checks · Phase 2

1 body line. The one-line definition test does not apply.

**SMALL** · Single-coordinate specialization.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivative" "binomial coefficient" partial derivative one variable multi-index` | [Nie–Wang, Example 4.2.2](https://math.mit.edu/documents/spur/2013NieWang.pdf#page=13) gives the scalar coefficient. |
| General | `"Hasse derivative" "products of binomial coefficients" multi-index` | [IEEE paper p. 2374](https://perso.ens-lyon.fr/gilles.villard/BIBLIOGRAPHIE/PDF/ieee-2015.pdf#page=5) gives the product. Other coordinates contribute one. |
| Aliases | `"partial Hasse derivatives" monomials binomial variables` | [Sinhababu p. 9](https://www.cse.iitk.ac.in/users/nitin/theses/sinhababu-2019.pdf#page=27) treats partial orders through translation. |
| nLab | `site:ncatlab.org "Hasse derivatives" "multi-index" binomial coefficient` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" "multi-index" binomial coefficient` | [Finite-field question](https://math.stackexchange.com/questions/2608977/rank-of-a-polynomial-function-over-finite-fields) uses the multi-index formula. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" "multi-index" binomial coefficient` | Search returned an older preprint. Cross-check of [Machida (2025), §4.1.1](https://arxiv.org/pdf/2507.05592#page=13) confirms product factors. |
| Local | `clean.tex` | `i_j`, `k_j`, `single variable` at 127–142 give the product specialization. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | The scalar factor calculation uses neither schemes nor categorical structure. |

The standard monomial formula reduces to ordinary choose for a single derivative direction, including order zero.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and need |
|---|---|
| `σ` | Arbitrary variables, extending the finite case. |
| `j` | Selects both the single and the exponent coordinate. |
| `n` | Arbitrary natural order. |
| `k` | Exponent vector required by the coefficient. |

**MAXIMALLY GENERAL** for this definition, no assumptions to weaken.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | No premises. |
| 2 Filters | Finite. |
| 3 Universal property | Scalar value. |
| 4 Substructures | No closure. |
| 5 Scalars | Ring-independent. |
| 6 Categories | No morphisms. |
| 7 Index | Variables arbitrary, multiplicities natural. |
| 8 Concrete witness | One `hasseCoeff` occurrence, zero after expansion. `Finsupp.prod_single_index` already abstracts the factor function. |
| 9 Guard | At zero order the side condition is exactly `Nat.choose_zero_right`. |

Existing abstract API suffices.

| Strategy | Assessment |
|---|---|
| Topology | No neighborhoods. |
| Algebra | No inclusions. |
| Analysis | No limits. |
| Categories | No construction. |
| Helpers | Both needed simp lemmas exist. |

**MATHLIB-IDIOMATIC**. Risk N/A for a theorem.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `multi-index Hasse coefficient at a single coordinate is a binomial coefficient` | `HahnSeries.coeff_toOrderTopSubOnePos_pow`, `Nat.binomial_one`, `mahler_natCast_eq`, `mahler_apply` |
| Lean Finder v4.28 | `product over a finitely supported single function equals that factor if the zero factor equals one` | `Finsupp.prod_single_index`, `DFinsupp.prod_single_index`, `Finsupp.prod_eq_single`, `Finsupp.prod_ite_eq` |
| Loogle | `Finsupp.single, Finsupp.prod, _ = _` | `Finsupp.prod_single_index` |
| LeanSearch | `multi-index Hasse coefficient at a single coordinate is a binomial coefficient` | `Finsupp.multinomial_update`, `LaurentSeries.hasseDeriv_coeff`, `LaurentSeries.hasseDeriv_single`, `LaurentSeries.hasseDeriv_single_add` |
| LeanSearch | `product over a finitely supported single function equals that factor if the zero factor equals one` | `Finsupp.onFinset_prod`, `Finsupp.prod_eq_single`, `Finsupp.prod_ite_eq'`, `Finsupp.prod_single_index` |
| Local source (symbol index unavailable) | `prod_single_index` | `DFinsupp.prod_single_index`, `Finsupp.prod_single_index` |
| Pinned tree `rg` | `hasseCoeff_single_left\|Finsupp\.choose_single\|(?:lemma\|theorem) (prod_single_index\|choose_zero_right)\b` | No exact name. Found `Finsupp.prod_single_index` and `Nat.choose_zero_right` at the locations below. |



**SHIP-AS-STATED** if retained. Normal form OK. Prefer ordinary choose on the right to a support product. Syntax OK. Matching `Finsupp.single` directly needs no auxiliary equality or positivity hypothesis. No superfluous arguments.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.hasseDeriv_single_one`, `MvPolynomial.pderiv_hasseDeriv`, `MvPolynomial.hasseDeriv_single_toMvPolynomial`, `MvPolynomial.uniqueAlgEquiv_hasseDeriv`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep in both libraries for `hasseCoeff (Finsupp.single`, `hasseCoeff_single_left`, `prod_single_index` and `choose_zero_right` found no independent rederivation.

## Verdict · NO-composable-from-mathlib

**COMPOSABLE**. The Phase 3 scalar specialization follows from the Phase 4 abstract product. Phase 5 located `Finsupp.prod_single_index` in `Mathlib/Algebra/BigOperators/Finsupp/Basic.lean:68` and `Nat.choose_zero_right` in `Mathlib/Data/Nat/Choose/Basic.lean:56`. Mathlib-only sketch after unfolding the coefficient follows.

```lean
example {σ : Type*} (j : σ) (n : ℕ) (k : σ →₀ ℕ) :
    (Finsupp.single j n).prod (fun i ↦ (k i).choose) = (k j).choose n :=
  Finsupp.prod_single_index (h := fun i ↦ (k i).choose) (Nat.choose_zero_right _)
```

No external callers. Remove the standalone wrapper and add `hasseCoeff` to the existing `simp` lists in `hasseDeriv_single_one` (225), `pderiv_hasseDeriv` (231), `hasseDeriv_single_toMvPolynomial` (318) and `uniqueAlgEquiv_hasseDeriv` (329). If shipping a named coefficient, the four implicit uses support keeping this as a bundled `@[simp]` rule alongside it in `Algebra/MvPolynomial/HasseDeriv.lean`.
