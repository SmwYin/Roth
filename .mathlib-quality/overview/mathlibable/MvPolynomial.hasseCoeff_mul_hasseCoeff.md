# `MvPolynomial.hasseCoeff_mul_hasseCoeff`

[Inventory H18](../../../PROJECT_OVERVIEW.md#h18) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Product identity](../evidence/ForMathlib/Checks.lean#L398-L413)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:187](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L187) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

Two successive choices with orders `e` and `d` give the same count as choosing their sum and then splitting it into the two orders. The residual exponent and both orders have finitely many nonzero natural entries.

```lean
∀ {σ : Type u_1} (f d e : σ →₀ ℕ), MvPolynomial.hasseCoeff d (f + d) * MvPolynomial.hasseCoeff e (f + d + e) = MvPolynomial.hasseCoeff d (d + e) * MvPolynomial.hasseCoeff (d + e) (f + (d + e))
```

Extends all four products to the union of the two supports by `Finsupp.prod_of_support_subset`. Combines paired factors and applies `Nat.choose_mul` and `Nat.choose_symm_add` in each coordinate.

## Preliminary checks · Phase 2

13 body lines. The one-line definition test does not apply.

**SMALL** · Binomial identity supporting composition.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivatives" "composition" binomial coefficients multi-index` | [Nie–Wang p. 16](https://math.mit.edu/documents/spur/2013NieWang.pdf#page=16) gives the higher-derivative composition law. |
| General | `"multi-index" "binomial coefficients" "identity" products factorial inclusion` | Multinomial identities, no direct support-product match. |
| Aliases | `"trinomial revision" binomial coefficients subset identity` | [Trinomial revision, table 174](https://angms.science/doc/COMP1215/COMP1215_Combinatorics.pdf#page=36) allows an independent upper index. |
| nLab | `site:ncatlab.org "Hasse derivatives" composition binomial coefficients` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" composition binomial coefficients` | [Chain-rule question](https://math.stackexchange.com/questions/4527839/the-chain-rule-in-multivariate-partial-hasse-derivatives) concerns substitution. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" composition binomial coefficients` | Search returned earlier preprints. [Machida (2025), §4.1.1](https://arxiv.org/pdf/2507.05592#page=13) confirms the product convention. |
| Local | `clean.tex` | `composition`, `Hasse`, `i_j` at 122–142 and 579–583 give the monomial factors and composition scalar. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Counting nested choices requires neither scheme nor categorical data. |

Applying trinomial revision coordinatewise gives the identity for any top vector. The [standard product convention](https://perso.ens-lyon.fr/gilles.villard/BIBLIOGRAPHIE/PDF/ieee-2015.pdf#page=5) makes both sides zero when the combined selection is impossible.

## Generality and essentiality · Phases 4 and 5.5c

| Argument | Role and necessity |
|---|---|
| `σ` | Arbitrary coordinates extend finite tuples. |
| `f` | Residual exponent imposes `d + e ≤ k` through the choice `k = f + d + e`. Replace this parameter with unrestricted `k`. |
| `d`, `e` | Both orders determine the two distinct selections. |

**STRICTLY NARROWER THAN STANDARD** · One restriction encoded in the upper index, no explicit hypotheses. The full scratch module `H18.lean` passed `lake env lean` without diagnostics, including the updated caller.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | No premises. |
| 2 Filters | Finite products. |
| 3 Universal property | Numerical identity. |
| 4 Substructures | No closure. |
| 5 Scalars | Already ring-independent. |
| 6 Categories | No morphisms. |
| 7 Index | Variables arbitrary, orders natural. |
| 8 Witness | One `hasseCoeff` line, zero after unfolding. A common support reduces the proof to `Nat.choose_mul`, whose unrestricted top supplies the restatement. |
| 9 Guard | If `e ≰ k`, the second factor vanishes despite truncation. Taking `k = f + d + e` recovers the original by cancellation and associativity. |

No further modernization.

| Strategy | Assessment |
|---|---|
| Topology | No neighborhoods. |
| Algebra | One common support avoids factorial division. |
| Analysis | No limits. |
| Categories | No construction. |
| Helpers | Existing support extension and scalar identity suffice. |

**MATHLIB-IDIOMATIC**. Risk N/A for a theorem.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `multiplication of multi-index binomial factors for successive Hasse derivatives` | `Polynomial.hasseDeriv_comp`, `LaurentSeries.hasseDeriv_comp`, `LaurentSeries.hasseDeriv_comp_coeff`, `Polynomial.hasseDeriv_mul` |
| Lean Finder v4.28 | `product of nested choose coefficients equals choose then choose from remainder` | `Nat.choose_mul`, `Nat.choose_mul_right`, `Nat.choose_mul_add`, `Nat.choose_succ_right_eq` |
| Loogle | `Nat.choose, _ * _ = _ * _` | `Nat.two_mul_choose_two`, `Nat.choose_mul`, `Nat.choose_succ_right_eq`, `Nat.choose_mul_succ_eq` |
| LeanSearch | `multiplication of multi-index binomial factors for successive Hasse derivatives` | `Polynomial.hasseDeriv`, `Polynomial.hasseDeriv_mul`, `Polynomial.hasseDeriv_apply`, `LaurentSeries.hasseDeriv` |
| LeanSearch | `product of nested choose coefficients equals choose then choose from remainder` | `Nat.choose_mul`, `Ring.choose_smul_choose`, `Nat.choose`, `Nat.choose_eq_choose_pred_add` |
| Local source (symbol index unavailable) | `choose_mul` | `Nat.choose_mul`, `Nat.choose_mul_add`, `Nat.choose_mul_right`, `Nat.choose_mul_succ_eq` |
| Pinned tree `rg` | `hasseCoeff_mul_hasseCoeff\|Finsupp\.choose_mul\|(?:lemma\|theorem) (?:choose_mul\|choose_symm_add\|prod_of_support_subset\|prod_mul_distrib)\b` | `Data/Nat/Choose/Basic.lean` 159 and 203 give scalar revision and symmetry. `Algebra/BigOperators/Finsupp/Basic.lean` 57 extends each product to a common support. |



Loogle `Finsupp.prod, Nat.choose, _ * _ = _ * _` found no multivariate identity. The univariate `Polynomial.hasseDeriv_comp` concerns operators.

**RESTATE-BEFORE-SHIP** · Normal form OK, combined choice on the right. Prefer independent `k` to a forced three-term sum so arbitrary monomial inputs require no admissibility split. No dead arguments.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.hasseDeriv_hasseDeriv`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep in both libraries for `hasseCoeff_mul_hasseCoeff`, `choose_mul`, products of two `hasseCoeff` terms and `prod_of_support_subset` found no independent derivation.

**NOT-COMPOSABLE**. `Nat.choose_mul` and `Nat.choose_symm_add` solve each coordinate only. `Finset.prod_mul_distrib` needs matching index sets, requiring four `Finsupp.prod_of_support_subset` steps and pointwise congruence.

## Verdict · YES-but-generalise-first · CHEAP

**LITERATURE-WEAKENING** · The unrestricted scalar law of Phase 3 lifts to all top vectors. Phase 4 verified the change. Phases 5–6 identify the missing support-product version. Proposed signature in `MvPolynomial` follows.

```lean
theorem hasseCoeff_mul_hasseCoeff {σ : Type*} (k d e : σ →₀ ℕ) :
    hasseCoeff d (k - e) * hasseCoeff e k =
      hasseCoeff d (d + e) * hasseCoeff (d + e) k
```

Run `$mathlib-quality-for-codex:generalise MvPolynomial.hasseCoeff_mul_hasseCoeff` before shipping with the coefficient API. Keep the support proof, remove `← add_assoc` at line 200 and set `n := k i` in `Nat.choose_mul`. At line 211 finish the rewrite list after the casts and use the tested specialization.

```lean
have h := hasseCoeff_mul_hasseCoeff (f + d + e) d e
rw [add_tsub_cancel_right] at h
rw [h, add_assoc]
```
