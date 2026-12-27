# `MvPolynomial.hasseDeriv_zero_apply`

[Inventory H13](../../../PROJECT_OVERVIEW.md#h13) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:153](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L153) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

The Hasse derivative of order zero leaves each polynomial unchanged. The polynomial has coefficients in any commutative semiring.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (P : MvPolynomial σ R), (MvPolynomial.hasseDeriv 0) P = P
```

Compares coefficients using `coeff_hasseDeriv` and reduces the scalar to one by `hasseCoeff_zero_left`.

## Preliminary checks · Phase 2

2 body lines. The one-line definition test does not apply.

**SMALL** · Pointwise normalization.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivative" "order zero" multivariate polynomials identity` | No separate polynomial normalization result needed beyond translation at order zero. |
| General | `"Hasse–Schmidt derivation" zeroth component identity commutative ring` | [Definition 1.1.1](https://idus.us.es/server/api/core/bitstreams/24b8adfd-de4a-476b-8704-2c4743678f54/content#page=15) treats sequences of higher derivations. |
| Aliases | `"zeroth Hasse derivative" polynomial identity` | [Kalinov–Kruglyak p. 1334](https://nyjm.albany.edu/j/2021/27-51v.pdf#page=7) gives the one-variable monomial formula. |
| nLab | `site:ncatlab.org "Hasse derivative" "zeroth" polynomial` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivative" "zeroth" polynomial` | No results. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivative" "zeroth" polynomial` | Web query empty. Full-text `order ¯0` in [Machida (2025), §4.1.1](https://arxiv.org/pdf/2507.05592#page=13) explicitly gives the original polynomial. |
| Local | `clean.tex` | `Hasse`, `i_j`, `k_j` at 122–154 specialize to the identity. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Polynomial normalization involves no schemes or categorical data. |

Sources agree on the identity action. Abstract higher derivations take normalization as part of the structure. This concrete operator must establish it.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Arbitrary variables, including finite tuples. |
| `R`, `[CommSemiring R]` | Coefficient type and structure required by the operator. |
| `P` | Arbitrary input required for the pointwise equality. |

**MAXIMALLY GENERAL** for this operator. No assumption to drop.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Already typeclass-based. |
| 2 Filters | Finite. |
| 3 Universal property | Equality by extensionality. |
| 4 Substructures | No closure. |
| 5 Scalars | Already semirings. |
| 6 Categories | No categorical hypotheses. |
| 7 Index | Zero is the required order. |
| 8 Witness | Zero bare `hasseDeriv` occurrences, one `coeff_hasseDeriv` line. Abstract coefficient extensionality is `MvPolynomial.ext`. |
| 9 Guard | The linear-map version recovers this one by evaluation. |

The map equality already present in the file covers both pointwise and unapplied occurrences.

| Strategy | Assessment |
|---|---|
| Topology | No neighborhoods. |
| Algebra | Extensionality suffices. |
| Analysis | No limits. |
| Categories | No construction. |
| Helpers | Polynomial reconstruction exists. |

**MATHLIB-IDIOMATIC**. Risk N/A for a theorem.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `the multivariate Hasse derivative of order zero applied to any polynomial is the same polynomial` | `Polynomial.hasseDeriv_zero'`, `Polynomial.hasseDeriv_zero`, `LaurentSeries.hasseDeriv_zero`, `Polynomial.hasseDeriv_one'` |
| Lean Finder v4.28 | `zeroth Hasse derivative linear map equals identity over a semiring` | `LaurentSeries.hasseDeriv_zero`, `Polynomial.hasseDeriv_zero`, `Polynomial.hasseDeriv_zero'`, `Polynomial.hasseDeriv_one` |
| Loogle | `Polynomial.hasseDeriv, _ = LinearMap.id` | `Polynomial.hasseDeriv_zero` |
| LeanSearch | `the multivariate Hasse derivative of order zero applied to any polynomial is the same polynomial` | `Polynomial.hasseDeriv_zero'`, `Polynomial.hasseDeriv_zero`, `LaurentSeries.hasseDeriv_zero`, `Polynomial.hasseDeriv` |
| LeanSearch | `zeroth Hasse derivative linear map equals identity over a semiring` | `Polynomial.hasseDeriv_zero'`, `Polynomial.hasseDeriv_zero`, `LaurentSeries.hasseDeriv_zero`, `SchwartzMap.iteratedPDeriv_zero` |
| Local source (symbol index unavailable) | `hasseDeriv_zero` | `LaurentSeries.hasseDeriv_zero`, `Polynomial.hasseDeriv_zero`, `Polynomial.hasseDeriv_zero'` |
| Pinned tree `rg` | `MvPolynomial\.hasseDeriv_zero\|(?:lemma\|theorem) (?:hasseDeriv_zero\|sum_monomial_eq\|sum_monomial_eq_self\|sum_monomial_eq_id)\b` | Univariate analogues in `Algebra/Polynomial/HasseDeriv.lean` 82–87. Additional grep found `MvPolynomial.support_sum_monomial_coeff` in `Algebra/MvPolynomial/Basic.lean` 963. |



Loogle `Polynomial.hasseDeriv 0 _ = _` finds `Polynomial.hasseDeriv_zero'`, whose variable and order are univariate. No multivariate Hasse hit.

**RESTATE-BEFORE-SHIP** · RHS `P` is normal. Prefer the existing local `hasseDeriv 0 = LinearMap.id` as sole public form. Applied expressions then reduce by `LinearMap.id_apply`. No superfluous arguments in the pointwise statement.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.hasseDeriv_zero`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep of both libraries for `hasseDeriv_zero_apply`, `hasseDeriv 0`, `hasseDeriv (0 :` and `support_sum_monomial_coeff` found no independent derivation.

## Verdict · NO-composable-from-mathlib

**COMPOSABLE** by trivial simplification after definitional expansion. The Phase 3 normalization at Phase 4 generality follows from `Finsupp.prod_zero_index` (`Mathlib/Algebra/BigOperators/Finsupp/Basic.lean:87`) and `MvPolynomial.support_sum_monomial_coeff` (`Mathlib/Algebra/MvPolynomial/Basic.lean:963`) with standard zero and unit simplification. The expanded target passed with only mathlib imports in `H13Math.lean`.

```lean
change (∑ k ∈ P.support, monomial (k - (0 : σ →₀ ℕ))
    ((((0 : σ →₀ ℕ).prod fun j ↦ (k j).choose) : ℕ) * P.coeff k)) = P
simp [support_sum_monomial_coeff]
```

The univariate API has both forms. Here only `hasseDeriv_zero` uses the pointwise theorem, with zero external callers. Delete the standalone lemma. Replace line 160 by `LinearMap.ext fun P ↦ show hasseDeriv 0 P = P by` and move lines 154–155 inside. The equivalent scratch proof passed with the map simp rule disabled to prevent circularity. Keep the pointwise proof local to the map identity.
